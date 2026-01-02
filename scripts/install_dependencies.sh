#!/bin/bash

LOG_FILE="../logs/install_dependencies.log"

echo "========== Installing system dependencies ==========" | tee -a $LOG_FILE

OS_TYPE=$(uname)

if [[ "$OS_TYPE" == "Darwin" ]]; then
  echo "macOS detected. Skipping yum-based dependency installation." | tee -a $LOG_FILE
  exit 0
fi

if command -v yum &> /dev/null; then
  sudo yum update -y >> $LOG_FILE 2>&1
  sudo yum install -y git curl >> $LOG_FILE 2>&1

  if [ $? -eq 0 ]; then
    echo "Dependencies installed successfully" | tee -a $LOG_FILE
  else
    echo "Dependency installation failed" | tee -a $LOG_FILE
    exit 1
  fi
else
  echo "yum not found. Unsupported OS." | tee -a $LOG_FILE
  exit 1
fi
 

