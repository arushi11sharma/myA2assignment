#!/usr/bin/env bash
set -e

# Download Quarto (no sudo)
curl -L https://quarto.org/download/latest/quarto-linux-amd64.tar.gz -o quarto.tar.gz

# Extract
tar -xzf quarto.tar.gz

# Add Quarto to PATH
export PATH="$PWD/quarto/bin:$PATH"

# Check installation
quarto --version

# Render site
quarto render
