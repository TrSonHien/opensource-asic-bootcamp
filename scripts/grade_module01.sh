#!/usr/bin/env bash
# Read the lab files without modifying them or running the student's script.
set -u
export LC_ALL=C
# Include hidden entries, and treat a pattern with no matches as an empty list.
shopt -s dotglob nullglob

if ! repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd); then
    printf '%s\n' 'Could not locate the repository.' >&2
    exit 1
fi
module="$repo_root/01-linux-git-starter"

is_regular_file() {
    [[ -f "$1" && ! -L "$1" ]]
}

check_folder() {
    local folder=$1
    shift
    if [[ ! -d "$folder" || -L "$folder" ]]; then
        printf '  Missing folder or not a real folder: %s/\n' "${folder##*/}"
        return 1
    fi

    local file bad=0
    local -a entries=("$folder"/*)
    for file in "$@"; do
        if ! is_regular_file "$folder/$file"; then
            printf '  Missing regular file: %s/%s\n' "${folder##*/}" "$file"
            bad=1
        fi
    done
    if (( ${#entries[@]} != $# )); then
        printf '  %s/ should contain exactly %s files.\n' "${folder##*/}" "$#"
        bad=1
    fi
    return "$bad"
}

check_lab01() {
    local workspace="$module/lab01_workspace_cleanup/messy_workspace"
    if [[ ! -d "$workspace" || -L "$workspace" ]]; then
        printf '%s\n' '  Could not find the messy_workspace folder.'
        return 1
    fi

    local bad=0
    local -a entries=("$workspace"/*)
    if (( ${#entries[@]} != 3 )); then
        printf '%s\n' '  messy_workspace should contain only rtl/, tb/, and logs/. Remove any leftovers, including .tmp files.'
        bad=1
    fi
    check_folder "$workspace/rtl" alu.v chip_top.v counter.v mux2.v || bad=1
    check_folder "$workspace/tb" alu_tb.v counter_tb.v mux2_tb.v || bad=1
    check_folder "$workspace/logs" sim.log sta.log synth.log || bad=1
    return "$bad"
}

check_lab02() {
    local lab="$module/lab02_eda_log_hunting"
    local log="$lab/sample_synth_sta.log" submission="$lab/submission.txt"
    local warning_count error_count error_lines wns_line
    if ! is_regular_file "$log" || ! is_regular_file "$submission"; then
        printf '%s\n' '  Both sample_synth_sta.log and submission.txt must be regular files.'
        return 1
    fi

    # Read the expected answers from the sample log. Do not print them when grading.
    if ! warning_count=$(grep -Fc -- WARNING "$log") || [[ $warning_count != 7 ]] ||
       ! error_count=$(grep -Fc -- ERROR "$log") || [[ $error_count != 2 ]] ||
       ! error_lines=$(grep -F -- ERROR "$log") ||
       ! wns_line=$(grep -E '^wns -?[0-9]+([.][0-9]+)?$' -- "$log") || [[ $wns_line == *$'\n'* ]]; then
        printf '%s\n' '  The sample log is unreadable or no longer has the expected warning, error, and timing entries.'
        return 1
    fi

    if ! cmp -s -- "$submission" <(printf 'WARNING count: %s\nERROR lines:\n%s\nWNS line:\n%s\n' \
        "$warning_count" "$error_lines" "$wns_line"); then
        printf '%s\n' '  Check the counts, full lines, order, and labels in submission.txt.'
        return 1
    fi
}

check_lab03() {
    local output="$module/lab03_archive_and_permissions/lab03_output.txt"
    if ! is_regular_file "$output"; then
        printf '%s\n' '  Missing regular file: lab03_output.txt.'
        return 1
    fi
    if ! grep -Fxq -- 'Congratulations! You completed Lab 03.' "$output"; then
        printf '%s\n' '  lab03_output.txt is missing the completion message.'
        return 1
    fi
}

status=0
for number in 01 02 03; do
    printf 'Checking Lab %s...\n' "$number"
    if "check_lab$number"; then
        printf 'Lab %s: PASS\n' "$number"
    else
        printf 'Lab %s: FAIL\n' "$number"
        status=1
    fi
done
exit "$status"
