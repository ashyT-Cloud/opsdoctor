cd ~/projects/opsdoctor

cat > README.md <<'EOF'
# OpsDoctor

A lightweight Linux system diagnostic CLI built with Bash.

## Overview

OpsDoctor collects essential system information and presents it in a structured, human-readable report.

The project focuses on Linux fundamentals, Bash scripting, infrastructure diagnostics, automated testing, and DevOps engineering practices.

## Features

- Current user identification
- System hostname detection
- Operating system identification
- Kernel version detection
- Current working directory detection
- Configured login shell information
- Formatted system timestamp
- Automated functional testing
- Test result counters and exit status management

## Technology Stack

| Technology | Purpose |
|------------|---------|
| Bash | Scripting and automation |
| Linux | System information and diagnostics |
| GNU Core Utilities | System data collection |
| Git | Version control |
| GitHub | Source code management |

## Prerequisites

- Linux or Windows Subsystem for Linux (WSL)
- Bash shell
- Standard Linux command-line utilities
- Git

## Usage

Execute the following commands from the project root:

```bash
chmod u+x opsdoctor.sh
./opsdoctor.sh
```

## Sample Output

```text
===============================
   OPSDOCTOR - SYSTEM REPORT
===============================
Current User: ash
System Hostname: LAPTOP-MBMRLT6D
System Version: Ubuntu 24.04.1 LTS
Kernel Version: 6.18.33.2-microsoft-standard-WSL2
Working Directory: /home/ash/projects/opsdoctor
Login Shell: /bin/bash
Current Date: 2026-12-22 10:02:36 UTC
===============================
```

## Automated Testing

OpsDoctor includes seven functional tests that validate the expected system report labels.

Run the test suite from the project root:

```bash
chmod u+x tests/test_opsdoctor.sh
./tests/test_opsdoctor.sh
```

### Test Coverage

| Test ID | Validation |
|---------|------------|
| TEST-001 | Current User |
| TEST-002 | System Hostname |
| TEST-003 | System Version |
| TEST-004 | Kernel Version |
| TEST-005 | Working Directory |
| TEST-006 | Login Shell |
| TEST-007 | Current Date |

### Expected Test Results

```text
================================
    OPSDOCTOR - TEST SUITE
================================
TEST-001: PASS
TEST-002: PASS
TEST-003: PASS
TEST-004: PASS
TEST-005: PASS
TEST-006: PASS
TEST-007: PASS
==============================
Passed: 7
Failed: 0
==============================
```

### Exit Codes

| Exit Code | Description |
|-----------|-------------|
| 0 | All tests passed successfully |
| 1 | One or more tests failed |

## Syntax Validation and Debugging

Validate Bash syntax without executing the scripts:

```bash
bash -n opsdoctor.sh
bash -n tests/test_opsdoctor.sh
```

Enable execution tracing for troubleshooting:

```bash
bash -x opsdoctor.sh
```

## Project Structure

```text
opsdoctor/
├── README.md
├── opsdoctor.sh
└── tests/
    └── test_opsdoctor.sh
```

## Engineering Concepts

- Linux system administration
- Bash variables
- Command substitution
- Arithmetic expansion
- Conditional statements
- Environment variables
- File permissions
- Regular expressions
- Positive and negative testing
- Exit code management
- Git version control

## Current Limitations

- Functional tests currently validate report labels rather than every collected value.
- The test suite must be executed from the project root.
- Advanced error handling is not yet implemented.
- Resource utilization monitoring is under development.

## Development Roadmap

- [x] Linux system information collector
- [x] Structured system report
- [x] Bash syntax validation
- [x] Functional test suite
- [x] Positive and negative testing
- [x] Exit status management
- [ ] CPU health monitoring
- [ ] Memory utilization monitoring
- [ ] Disk usage monitoring
- [ ] Network diagnostics
- [ ] Service health checks
- [ ] Configurable alert thresholds
- [ ] Modular Bash functions
- [ ] Structured logging
- [ ] JSON report generation
- [ ] Automated remediation
- [ ] GitHub Actions CI pipeline
- [ ] Release management

## Project Status

Actively under development.

OpsDoctor is being developed incrementally to strengthen practical Linux, programming, automation, troubleshooting, and DevOps engineering skills.

## Author

**Ashish Thakur**

GitHub: https://github.com/ashyT-Cloud

Built as part of a hands-on DevOps engineering journey.
EOF

git add README.md opsdoctor.sh tests/test_opsdoctor.sh

git status
git diff --cached --stat
