#!/bin/bash

LOG_FILE="../logs/install_docker.log"

echo "========== Installing Docker ==========" | tee -a $LOG_FILE

OS_TYPE=$(uname)

if [[ "$OS_TYPE" == "Darwin" ]]; then
  echo "macOS detected. Docker Desktop should be used manually." | tee -a $LOG_FILE
  exit 0
fi

if command -v docker &> /dev/null; then
  echo "Docker already installed" | tee -a $LOG_FILE
else
  sudo yum install -y docker >> $LOG_FILE 2>&1
fi

sudo systemctl start docker >> $LOG_FILE 2>&1
sudo systemctl enable docker >> $LOG_FILE 2>&1
sudo usermod -aG docker ec2-user >> $LOG_FILE 2>&1

echo "Docker installation and setup completed" | tee -a $LOG_FILE



