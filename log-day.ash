#!/bin/bash
# Usage: ./log-day.sh "Your message here"

# Get today’s date
DATE=$(date +"%Y-%m-%d")

# Append progress to progress.md
echo "## $DATE" >> progress.md
echo "- $1" >> progress.md
echo "" >> progress.md

# Git add, commit, and push
git add .
git commit -m "$DATE: $1"
git push origin main
chmod +x log-day.sh

