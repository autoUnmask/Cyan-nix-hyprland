#!/usr/bin/env bash

# Exit immediately if any command fails
set -e

# Capture arguments passed from Neovim
FILE_PATH="$1"
DIR_PATH="$2"
CLASS_NAME="$3"

# Navigate to the file's directory
cd "$DIR_PATH"

# Compile and run
javac "$FILE_PATH"
java "$CLASS_NAME"