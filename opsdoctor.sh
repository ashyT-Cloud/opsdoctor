#!/usr/bin/env bash

# OpsDoctor - Linux system diagnostic tool

# Collect system information
current_user=$(whoami)
system_hostname=$(hostname)
system_version=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)
kernel_version=$(uname -r)
working_directory=$(pwd)
login_shell="$SHELL"
current_date=$(date '+%Y-%m-%d %H:%M:%S %Z')

# Display system report
echo "==============================="
echo "   OPSDOCTOR - SYSTEM REPORT"
echo "==============================="

echo "Current User: $current_user"
echo "System Hostname: $system_hostname"
echo "System Version: $system_version"
echo "Kernel Version: $kernel_version"
echo "Working Directory: $working_directory"
echo "Login Shell: $login_shell"
echo "Current Date: $current_date"
echo "==============================="
