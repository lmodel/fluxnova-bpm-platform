#!/usr/bin/env bash
# Act on the exit code of an upstream-watch check, given as CODE:
#
#   0  Every source answered and nothing changed. Close the watch's open issue.
#   2  Nothing changed, but a source did not answer. Warn, and count it as a
#      finding when last week's scheduled run met the same.
#   *  A finding. Open an issue, or comment on the open issue with the same
#      title, so a weekly finding is one issue, not many. Fail the run.
#
# The body is the check's Markdown report from "$RUNNER_TEMP/report.md", or
# a note that the check stopped before writing one, plus a link to the run.
# The whole report also goes to the run's summary page. GitHub refuses an
# issue or comment body over 65,536 characters, so a longer report is cut at
# a line end below that, and the body says where the rest is.
#
# Usage (in a workflow step):
#   CODE=... TITLE=... GH_TOKEN=... .github/scripts/report-issue.sh
set -euo pipefail

: "${CODE:?set CODE to the exit code of the check}"
: "${TITLE:?set TITLE to the issue title}"
report="${RUNNER_TEMP:?}/report.md"
body="${RUNNER_TEMP}/issue-body.md"
run="${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}"
# Bytes, never fewer than characters, so the cut body is under GitHub's limit.
limit=60000
# The step in upstream-watch.yaml that runs when a source did not answer.
marker="Note that a source did not answer"

if [ -s "$report" ] && [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  cat "$report" >> "$GITHUB_STEP_SUMMARY"
fi

# Python also exits 2 when it cannot open the script, and then writes no report.
if [ "$CODE" = 2 ] && [ -s "$report" ]; then
  # Whether a source did not answer in the last scheduled run before this one.
  # Only scheduled runs are a week apart. A failed request here fails the run.
  before=0
  if [ "${GITHUB_EVENT_NAME:-}" = schedule ]; then
    last="$(gh api "repos/$GITHUB_REPOSITORY/actions/workflows/upstream-watch.yaml/runs?event=schedule&status=completed&per_page=1" \
      --jq '.workflow_runs[0].id // empty')"
    if [ -n "$last" ]; then
      before="$(MARKER="$marker" gh api "repos/$GITHUB_REPOSITORY/actions/runs/$last/jobs" \
        --jq '[.jobs[].steps[] | select(.name == env.MARKER and .conclusion == "success")] | length')"
    fi
  fi
  if [ "$before" -eq 0 ]; then
    echo "A source did not answer. The run fails if the next scheduled one meets the same."
    exit 0
  fi
  lead="A source did not answer in this week's run or the last, so the watch cannot say whether it changed."
fi

# gh's --search is fuzzy, so match the exact title before reusing an issue. Only an issue
# this workflow opened is reused, so anyone who opens one with the same title first is ignored.
number="$(gh issue list --repo "$GITHUB_REPOSITORY" --state open --author app/github-actions \
  --search "in:title \"$TITLE\"" --json number,title \
  --jq 'map(select(.title == env.TITLE)) | .[0].number // empty')"

if [ "$CODE" = 0 ]; then
  if [ -n "$number" ]; then
    gh issue close "$number" --repo "$GITHUB_REPOSITORY" --comment "The check passes again. Run: $run"
    echo "Closed issue #$number."
  fi
  exit 0
fi

{
  if [ -n "${lead:-}" ]; then
    echo "$lead"
    echo
  fi
  if [ ! -s "$report" ]; then
    echo "The check stopped before writing a report, for example on a network error."
  elif [ "$(wc -c < "$report")" -le "$limit" ]; then
    cat "$report"
  else
    # The last line is dropped, since the cut may fall inside it.
    head -c "$limit" "$report" | sed '$d'
    echo
    echo "The report is longer than an issue can hold, so it stops here. The whole report is on the run's summary page."
  fi
  echo
  echo "Run: $run"
} > "$body"

if [ -n "$number" ]; then
  gh issue comment "$number" --repo "$GITHUB_REPOSITORY" --body-file "$body"
  echo "Commented on issue #$number."
else
  gh issue create --repo "$GITHUB_REPOSITORY" --title "$TITLE" --body-file "$body"
fi
exit 1
