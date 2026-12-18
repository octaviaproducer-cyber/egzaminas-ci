#!/usr/bin/env bash

SCRIPT="./failai/kaina.sh"

check_price() {
    local minutes="$1"
    local expected="$2"
    local actual
    actual=$("$SCRIPT" "$minutes")

    if [[ "$actual" == "$expected" ]]; then
        echo "OK: $minutes min -> $actual EUR"
    else
        echo "FAIL: $minutes min -> expected $expected EUR, got $actual EUR"
        return 1
    fi
}

check_price 0 0
check_price 30 0
check_price 31 2
check_price 120 2
check_price 121 5

"$SCRIPT" >/dev/null 2>&1
status=$?

if [[ "$status" -eq 2 ]]; then
    echo "OK: missing argument returns 2"
else
    echo "FAIL: expected exit code 2, got $status"
    exit 1
fi

exit 0
