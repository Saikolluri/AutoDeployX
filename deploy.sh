#!/bin/bash

echo "=============================="
echo " Starting AutoDeployX "
echo "=============================="

cd scripts || exit 1

./install_dependencies.sh
./install_docker.sh

echo "Base server setup completed"


