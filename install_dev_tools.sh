#!/bin/bash

set -e

echo "===== Checking Homebrew ====="

if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "Homebrew is already installed."
fi

echo ""
echo "===== Installing Docker (Docker Desktop) ====="

if ! command -v docker &> /dev/null; then
    echo "Please install Docker Desktop manually:"
    echo "https://www.docker.com/products/docker-desktop/"
    echo "After installation, start Docker Desktop and rerun this script."
else
    echo "Docker is already installed."
fi

echo ""
echo "===== Installing Python ====="

if command -v python3 &> /dev/null; then
    PY_VER=$(python3 --version)
    echo "Python already installed: $PY_VER"
else
    echo "Installing Python via Homebrew..."
    brew install python
fi

echo ""
echo "===== Upgrading pip ====="
python3 -m pip install --upgrade pip

echo ""
echo "===== Installing Django ====="

if python3 -m django --version &> /dev/null; then
    echo "Django is already installed."
else
    python3 -m pip install django
fi

echo ""
echo "===== DONE ====="

docker --version || echo "Docker not running (start Docker Desktop)"
python3 --version
python3 -m django --version
