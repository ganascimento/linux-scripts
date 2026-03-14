#!/bin/bash

echo "Updating system..."
sudo apt update -y
sudo apt upgrade -y

echo "Installing basic tools..."
sudo apt install -y git curl wget htop ca-certificates gnupg

echo "Configuring Git..."
git config --global user.name "Guilherme Nascimento"
git config --global user.email "guilherme@gmail.com"