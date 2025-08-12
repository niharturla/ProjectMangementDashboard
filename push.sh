#!/bin/bash

# Check if a commit message was provided
if [ -z "$1" ]
then
  echo "❌ No commit message provided."
  echo "Usage: ./push.sh \"Your commit message\""
  exit 1
fi

# Stage changes
git add .

# Commit with provided message
git commit -m "$1"

# Pull latest changes to avoid conflicts
git pull origin main --allow-unrelated-histories

# Push to GitHub
git push -u origin main

echo "✅ Changes pushed successfully!"
