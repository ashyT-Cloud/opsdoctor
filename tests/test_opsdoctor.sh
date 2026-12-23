#!/usr/bin/env bash

# OpsDoctor - Functional test suite

passed=0
failed=0

echo "================================"
echo "    OPSDOCTOR - TEST SUITE"
echo "================================"

# TEST-001: Verify current user label

if ./opsdoctor.sh | grep -q "^Current User:"; then
    echo "TEST-001: PASS"
    passed=$((passed + 1))
else
    echo "TEST-001: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^System Hostname:"; then
    echo "TEST-002: PASS"
    passed=$((passed + 1))
else
    echo "TEST-002: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^System Version:"; then
    echo "TEST-003: PASS"
    passed=$((passed + 1))
else
    echo "TEST-003: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^Kernel Version:"; then
    echo "TEST-004: PASS"
    passed=$((passed + 1))
else
    echo "TEST-004: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^Working Directory:"; then
    echo "TEST-005: PASS"
    passed=$((passed + 1))
else
    echo "TEST-005: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^Login Shell:"; then
    echo "TEST-006: PASS"
    passed=$((passed + 1))
else
    echo "TEST-006: FAIL"
    failed=$((failed + 1))
fi

if ./opsdoctor.sh | grep -q "^Current Date:"; then
    echo "TEST-007: PASS"
    passed=$((passed + 1))
else
    echo "TEST-007: FAIL"
    failed=$((failed + 1))
fi


# Display Test Summary

echo "=============================="
echo "Passed: $passed"
echo "Failed: $failed"
echo "=============================="



if [ "$failed" -gt 0 ]; then
    exit 1
else
    exit 0
fi
