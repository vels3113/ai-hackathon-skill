#!/bin/bash
# SessionStart hook: emits hackathon phase + time-to-next-milestone as additionalContext.
# Milestone times are ET (America/New_York, handles EDT automatically).
# Works regardless of user's local TZ — comparison is done in UTC epoch seconds.
#
# Requirements:
#   - bash
#   - GNU date (uses `date --date="TZ=..."`; not BSD/macOS-compatible)
#   - python3 (used to JSON-escape the additionalContext payload)

set -euo pipefail

now_epoch=$(date -u +%s)

to_et_epoch() {
    date --date="TZ=\"America/New_York\" $1" +%s
}

hack_start=$(to_et_epoch "2026-04-25 13:00:00")   # Hacking begins
freeze=$(to_et_epoch    "2026-04-26 05:00:00")    # Feature freeze target (T-4h)
submit=$(to_et_epoch    "2026-04-26 09:00:00")    # Submission deadline
pitch=$(to_et_epoch     "2026-04-26 14:15:00")    # Finalist pitches start

if   [ "$now_epoch" -lt "$hack_start" ]; then phase=PRE;    next=$hack_start; label="hacking begins"
elif [ "$now_epoch" -lt "$freeze" ];     then phase=BUILD;  next=$freeze;     label="feature freeze"
elif [ "$now_epoch" -lt "$submit" ];     then phase=POLISH; next=$submit;     label="submission deadline"
elif [ "$now_epoch" -lt "$pitch" ];      then phase=POST;   next=$pitch;      label="finalist pitches"
else                                          phase=DONE;   next=$now_epoch;  label="hackathon over"
fi

delta_s=$(( next - now_epoch ))
if [ "$delta_s" -lt 0 ]; then delta_s=0; fi
h=$(( delta_s / 3600 ))
m=$(( (delta_s % 3600) / 60 ))

now_et=$(TZ="America/New_York" date '+%Y-%m-%d %H:%M %Z')
now_local=$(date '+%Y-%m-%d %H:%M %Z')

phase_headline() {
    case "$1" in
        PRE)    echo "prep only — skeleton, stack, deploy pipeline; do NOT build the product yet" ;;
        BUILD)  echo "ship features — scope lock then end-to-end core flow before secondaries" ;;
        POLISH) echo "NO new features — fixes, demo-path hardening, submission resources, video recording" ;;
        POST)   echo "code FROZEN — pitch prep only, do not touch the deploy" ;;
        DONE)   echo "hackathon is over" ;;
    esac
}

headline=$(phase_headline "$phase")
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
phase_file="${SCRIPT_DIR}/../references/phase-${phase}.md"

context="HACKATHON CLOCK — now: $now_et ($now_local) | phase: $phase | T-${h}h${m}m to $label. Headline: $headline. Before any scoping, scheduling, or feature-decision advice, Read $phase_file for the active phase rules. Treat phase as ground truth; it overrides any timing or scoping rule elsewhere in the skill."

# Emit JSON for Claude Code SessionStart hook
printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":%s}}\n' \
    "$(printf '%s' "$context" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))')"