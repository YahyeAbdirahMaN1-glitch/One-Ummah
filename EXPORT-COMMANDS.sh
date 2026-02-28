#!/bin/bash

# One Ummah - GitHub Export Commands
# Copy and paste these commands one at a time

echo "=================================================="
echo "ONE UMMAH - GITHUB EXPORT"
echo "=================================================="
echo ""

# Step 1: Navigate to project
echo "Step 1: Navigate to project directory"
echo "Command:"
echo "cd /home/computer/one-ummah"
echo ""

# Step 2: Rename README for GitHub
echo "Step 2: Rename README for GitHub"
echo "Command:"
echo "mv README-GITHUB.md README.md"
echo "git add README.md"
echo "git commit -m 'Prepare for GitHub export with comprehensive README'"
echo ""

# Step 3: Add GitHub remote
echo "Step 3: Add GitHub remote (REPLACE YOUR-USERNAME!)"
echo "Command:"
echo "git remote add origin https://github.com/YOUR-USERNAME/one-ummah-ios.git"
echo ""
echo "⚠️  IMPORTANT: Replace YOUR-USERNAME with your GitHub username!"
echo ""

# Step 4: Verify remote
echo "Step 4: Verify remote is added"
echo "Command:"
echo "git remote -v"
echo ""

# Step 5: Push to GitHub
echo "Step 5: Push to GitHub"
echo "Command:"
echo "git push -u origin main"
echo ""
echo "⚠️  When prompted for password, use your Personal Access Token!"
echo "Generate token at: https://github.com/settings/tokens"
echo ""

# Step 6: Verify upload
echo "Step 6: Verify upload on GitHub"
echo "Visit:"
echo "https://github.com/YOUR-USERNAME/one-ummah-ios"
echo ""

echo "=================================================="
echo "EXPORT COMPLETE!"
echo "=================================================="
echo ""
echo "Next steps:"
echo "1. Go to https://codemagic.io and sign up"
echo "2. Connect your GitHub account"
echo "3. Add one-ummah-ios repository"
echo "4. Configure iOS build settings"
echo "5. Trigger build!"
echo ""
echo "Full guide: GITHUB-EXPORT-GUIDE.md"
echo "=================================================="
