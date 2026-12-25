#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="${SCRIPT_DIR}/../.env"

if [[ -f "$ENV_FILE" ]]; then
    while IFS= read -r line || [[ -n "$line" ]]; do
        line="${line#"${line%%[![:space:]]*}"}"
        [[ -z "$line" || "$line" == \#* || "$line" != *=* ]] && continue

        key="${line%%=*}"
        value="${line#*=}"
        key="${key//[[:space:]]/}"
        value="${value#"${value%%[![:space:]]*}"}"
        value="${value%"${value##*[![:space:]]}"}"

        if [[ "$value" == \"*\" && "$value" == *\" ]]; then
            value="${value:1:${#value}-2}"
        elif [[ "$value" == \'*\' && "$value" == *\' ]]; then
            value="${value:1:${#value}-2}"
        fi

        case "$key" in
            JIRA_BASE_URL) [[ -n "${JIRA_BASE_URL:-}" ]] || export JIRA_BASE_URL="$value" ;;
            JIRA_EMAIL) [[ -n "${JIRA_EMAIL:-}" ]] || export JIRA_EMAIL="$value" ;;
            JIRA_TOKEN) [[ -n "${JIRA_TOKEN:-}" ]] || export JIRA_TOKEN="$value" ;;
        esac
    done < "$ENV_FILE"
fi

if [[ $# -ne 1 ]]; then
    printf 'Usage: %s <JIRA-KEY>\n' "$0" >&2
    exit 2
fi

issue_key="$1"
if [[ ! "$issue_key" =~ ^[A-Za-z][A-Za-z0-9_]*-[0-9]+$ ]]; then
    printf 'Error: invalid Jira issue key: %s\n' "$issue_key" >&2
    exit 2
fi

if [[ -z "${JIRA_BASE_URL:-}" ]]; then
    printf 'Error: JIRA_BASE_URL is required. Set it in %s or the environment.\n' "$ENV_FILE" >&2
    exit 2
fi
if [[ "$JIRA_BASE_URL" != https://* ]]; then
    printf 'Error: JIRA_BASE_URL must use HTTPS.\n' >&2
    exit 2
fi
if [[ -z "${JIRA_EMAIL:-}" ]]; then
    printf 'Error: JIRA_EMAIL is required. Set it in %s or the environment.\n' "$ENV_FILE" >&2
    exit 2
fi
if [[ -z "${JIRA_TOKEN:-}" ]]; then
    printf 'Error: JIRA_TOKEN is required. Set it in %s or the environment.\n' "$ENV_FILE" >&2
    exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
    printf 'Error: curl is required but was not found.\n' >&2
    exit 127
fi
if ! command -v jq >/dev/null 2>&1; then
    printf 'Error: jq is required but was not found.\n' >&2
    exit 127
fi

base_url="${JIRA_BASE_URL%/}"
curl --request GET \
    --fail \
    --silent \
    --show-error \
    --user "${JIRA_EMAIL}:${JIRA_TOKEN}" \
    --header 'Accept: application/json' \
    --url "${base_url}/rest/api/3/issue/${issue_key}?fields=summary,description,issuetype,priority,components,labels,fixVersions,issuelinks,attachment" \
    | jq '{
        key: .key,
        summary: .fields.summary,
        type: .fields.issuetype.name,
        priority: .fields.priority.name,
        components: [.fields.components[]?.name],
        labels: .fields.labels,
        fixVersions: [.fields.fixVersions[]?.name],
        description: .fields.description,
        links: [.fields.issuelinks[]? | {type: .type.name, key: (.outwardIssue.key // .inwardIssue.key)}],
        attachments: [.fields.attachment[]? | .filename]
    }'
