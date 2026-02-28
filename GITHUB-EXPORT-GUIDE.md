# 📤 GitHub Export & Codemagic Setup Guide

## Complete guide to exporting One Ummah to GitHub and setting up CI/CD with Codemagic

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Create GitHub Repository](#create-github-repository)
3. [Export Source Code](#export-source-code)
4. [Push to GitHub](#push-to-github)
5. [Connect Codemagic](#connect-codemagic)
6. [iOS Build Configuration](#ios-build-configuration)
7. [Troubleshooting](#troubleshooting)

---

## 1. Prerequisites

### ✅ **What You Need:**

- [ ] **GitHub account** (free tier is fine)
- [ ] **Git installed** locally (check with `git --version`)
- [ ] **Codemagic account** (sign up at https://codemagic.io)
- [ ] **Apple Developer account** ($99/year - for iOS app signing)
- [ ] **One Ummah source code** (this repository)

### ✅ **Recommended Tools:**

- **GitHub Desktop** (optional, makes git easier): https://desktop.github.com
- **VS Code** (optional, for code editing): https://code.visualstudio.com

---

## 2. Create GitHub Repository

### **Option A: Via GitHub Website** (Recommended)

1. **Go to GitHub:**
   - Visit https://github.com
   - Log in to your account

2. **Create New Repository:**
   - Click **"+"** icon (top right) → **"New repository"**
   
3. **Repository Settings:**
   ```
   Repository name: one-ummah-ios
   Description: One Ummah - Islamic Social Media Platform for iOS
   Visibility: ⚫ Private (recommended)
   
   ❌ DO NOT check "Add a README file"
   ❌ DO NOT add .gitignore
   ❌ DO NOT choose a license
   
   (Your code already has these files)
   ```

4. **Click "Create repository"**

5. **Copy the repository URL:**
   
   You'll see a page with setup instructions. Copy the HTTPS URL:
   ```
   https://github.com/YOUR-USERNAME/one-ummah-ios.git
   ```

---

### **Option B: Via GitHub CLI** (Advanced)

If you have GitHub CLI installed:

```bash
gh repo create one-ummah-ios --private --source=. --remote=origin
```

---

## 3. Export Source Code

Your source code is already in `/home/computer/one-ummah/` and is git-ready!

### **What's Included:**

✅ **Source Code:**
- `src/` - All React components, pages, API endpoints
- `public/` - Icons, images, Adhan audio files
- `ios-icons/` - All 13 iOS icon sizes
- `migrations/` - Database migrations
- `schema.prisma` - Database schema

✅ **Configuration Files:**
- `package.json` - Dependencies
- `tsconfig.json` - TypeScript config
- `vite.config.ts` - Vite build config
- `.env.development` - Development environment
- `.env.production` - Production environment
- `.gitignore` - Git ignore rules

✅ **Documentation:**
- `README-GITHUB.md` - GitHub README (comprehensive)
- `APP.md` - Technical documentation
- `WHITE-LABEL-COMPLETE.md` - White-label verification
- All other `.md` files

✅ **Excluded (via .gitignore):**
- ❌ `node_modules/` - Will be installed by Codemagic
- ❌ `*.db` files - Development databases (not needed)
- ❌ `*.log` files - Log files
- ❌ `dist/` - Build output (generated during build)

---

## 4. Push to GitHub

### **Step 1: Connect Local Repository to GitHub**

Open terminal/command prompt and navigate to your project:

```bash
cd /home/computer/one-ummah
```

Add GitHub as remote:

```bash
git remote add origin https://github.com/YOUR-USERNAME/one-ummah-ios.git
```

**Replace `YOUR-USERNAME` with your actual GitHub username!**

---

### **Step 2: Rename README for GitHub**

```bash
# Rename README-GITHUB.md to README.md
mv README-GITHUB.md README.md

# Stage the change
git add README.md

# Commit
git commit -m "Prepare for GitHub export with comprehensive README"
```

---

### **Step 3: Verify Git Status**

```bash
git status
```

Should show:
```
On branch main
nothing to commit, working tree clean
```

---

### **Step 4: Push to GitHub**

```bash
# Push main branch to GitHub
git push -u origin main
```

**Enter GitHub credentials when prompted:**
- Username: Your GitHub username
- Password: Your GitHub **Personal Access Token** (not your password!)

**Don't have a Personal Access Token?**
1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Select scopes: `repo` (full control of private repositories)
4. Copy the token and use it as your password

---

### **Step 5: Verify Upload**

1. **Go to your GitHub repository:**
   ```
   https://github.com/YOUR-USERNAME/one-ummah-ios
   ```

2. **You should see:**
   - ✅ All source files
   - ✅ README.md displaying (with badges and documentation)
   - ✅ Folder structure (`src/`, `public/`, `ios-icons/`, etc.)
   - ✅ Recent commit: "Prepare for GitHub export..."

3. **Check file count:**
   - Should be 100+ files (excluding node_modules)

---

## 5. Connect Codemagic

### **Step 1: Sign Up for Codemagic**

1. **Go to:** https://codemagic.io
2. **Click "Sign up with GitHub"**
3. **Authorize Codemagic** to access your GitHub account
4. **Select repositories:** Choose "Only select repositories" and select `one-ummah-ios`

---

### **Step 2: Add App to Codemagic**

1. **In Codemagic dashboard:**
   - Click **"Add application"**

2. **Select repository:**
   - Choose **GitHub** as source
   - Select **`one-ummah-ios`** repository
   - Click **"Next"**

3. **Select project type:**
   - Choose **"React Native"** or **"Other"**
   - Click **"Finish"**

---

### **Step 3: Initial Configuration**

Codemagic will scan your repository and detect:
- ✅ `package.json` (Node.js/React app)
- ✅ Build scripts
- ✅ Dependencies

---

## 6. iOS Build Configuration

### **Step 1: Workflow Configuration**

In Codemagic, create a workflow file `codemagic.yaml` in your repository root:

```yaml
workflows:
  ios-release:
    name: iOS Release Build
    instance_type: mac_mini_m2
    max_build_duration: 60
    
    environment:
      vars:
        XCODE_WORKSPACE: "OneUmmah.xcworkspace"
        XCODE_SCHEME: "OneUmmah"
        BUNDLE_ID: "com.oneummah.app"
        APP_STORE_ID: YOUR_APP_STORE_ID
      
      node: 18.x
      xcode: 15.0
      cocoapods: default
    
    triggering:
      events:
        - push
        - tag
        - pull_request
      branch_patterns:
        - pattern: 'main'
          include: true
          source: true
    
    scripts:
      - name: Install dependencies
        script: |
          npm install
      
      - name: Build iOS app
        script: |
          npm run build:ios
      
      - name: Build IPA
        script: |
          xcodebuild -workspace "$XCODE_WORKSPACE" \
                     -scheme "$XCODE_SCHEME" \
                     -configuration Release \
                     -archivePath build/OneUmmah.xcarchive \
                     archive
          
          xcodebuild -exportArchive \
                     -archivePath build/OneUmmah.xcarchive \
                     -exportPath build/ \
                     -exportOptionsPlist exportOptions.plist
    
    artifacts:
      - build/*.ipa
      - build/*.dSYM.zip
    
    publishing:
      app_store_connect:
        api_key: $APP_STORE_CONNECT_PRIVATE_KEY
        key_id: $APP_STORE_CONNECT_KEY_IDENTIFIER
        issuer_id: $APP_STORE_CONNECT_ISSUER_ID
        submit_to_testflight: true
```

---

### **Step 2: Code Signing**

**iOS requires code signing certificates and provisioning profiles.**

1. **In Codemagic:**
   - Go to **"Code signing identities"**
   - Click **"Add new code signing identity"**

2. **Upload Certificates:**
   - **Distribution Certificate** (.p12 file)
   - **Provisioning Profile** (.mobileprovision file)

3. **Get Certificates from Apple Developer:**
   - Log into https://developer.apple.com
   - **Certificates, Identifiers & Profiles**
   - Create/download distribution certificate
   - Create/download provisioning profile

**Codemagic has detailed guides for this:**
- https://docs.codemagic.io/yaml-code-signing/signing-ios/

---

### **Step 3: App Store Connect API Key**

For automatic App Store submission:

1. **Go to:** https://appstoreconnect.apple.com
2. **Users and Access** → **Keys** (under Integrations)
3. **Generate new API Key**
4. **Download** the .p8 file
5. **Copy** Key ID and Issuer ID

6. **In Codemagic:**
   - Go to **Environment variables**
   - Add:
     - `APP_STORE_CONNECT_PRIVATE_KEY` (paste .p8 content)
     - `APP_STORE_CONNECT_KEY_IDENTIFIER` (Key ID)
     - `APP_STORE_CONNECT_ISSUER_ID` (Issuer ID)

---

### **Step 4: Configure Bundle ID**

In your iOS project configuration:

```
Bundle Identifier: com.oneummah.app
App Name: One Ummah
Version: 1.0.0
Build: 1
```

Make sure this matches your provisioning profile!

---

### **Step 5: Add Icons to iOS Project**

Copy icons from `/ios-icons/` to your Xcode project:

1. **Open Xcode**
2. **Select project** in navigator
3. **Go to** Assets.xcassets
4. **Drag and drop** all icon files from `/ios-icons/`

Or configure in `codemagic.yaml`:

```yaml
scripts:
  - name: Copy icons
    script: |
      cp -r ios-icons/* ios/OneUmmah/Images.xcassets/AppIcon.appiconset/
```

---

### **Step 6: Trigger Build**

1. **Push to GitHub:**
   ```bash
   git push origin main
   ```

2. **Codemagic automatically:**
   - Detects the push
   - Starts build process
   - Installs dependencies
   - Builds iOS app
   - Creates .ipa file
   - Uploads to TestFlight (if configured)

3. **Monitor build:**
   - Watch build logs in Codemagic dashboard
   - Build takes 10-30 minutes

4. **Download .ipa:**
   - After build completes
   - Download from Artifacts section

---

## 7. Troubleshooting

### **Issue: Git Push Fails**

**Error:** `Authentication failed`

**Solution:**
- Use Personal Access Token instead of password
- Generate at: https://github.com/settings/tokens
- Select `repo` scope

---

### **Issue: Codemagic Can't Find Repository**

**Error:** `No repositories found`

**Solution:**
- Re-authorize Codemagic on GitHub
- Go to: https://github.com/settings/installations
- Click "Codemagic"
- Grant access to `one-ummah-ios` repository

---

### **Issue: Build Fails - Missing Dependencies**

**Error:** `Cannot find module 'xyz'`

**Solution:**
- Ensure `package.json` is committed
- Ensure `package-lock.json` is NOT in `.gitignore`
- Run `npm install` locally first to verify

---

### **Issue: Code Signing Fails**

**Error:** `Code signing error`

**Solution:**
- Verify certificates are uploaded to Codemagic
- Check Bundle ID matches provisioning profile
- Ensure certificates haven't expired
- Follow Codemagic code signing guide

---

### **Issue: Icons Not Showing**

**Error:** `App icon not found`

**Solution:**
- Verify icons are in `/ios-icons/` directory
- Check `Contents.json` exists
- Ensure all 13 sizes are present
- Copy icons to Xcode project manually

---

## 📋 Quick Checklist

### **Before Pushing to GitHub:**

- [x] Source code is in `/home/computer/one-ummah/`
- [x] Git repository initialized
- [x] All changes committed
- [x] `.gitignore` configured correctly
- [x] Documentation files ready
- [x] Icons optimized and ready

### **GitHub Setup:**

- [ ] GitHub account created
- [ ] Personal Access Token generated
- [ ] New repository created (private)
- [ ] Repository URL copied

### **Push to GitHub:**

- [ ] Remote added: `git remote add origin [URL]`
- [ ] README renamed: `mv README-GITHUB.md README.md`
- [ ] Changes committed
- [ ] Pushed to GitHub: `git push -u origin main`
- [ ] Verified on GitHub website

### **Codemagic Setup:**

- [ ] Codemagic account created
- [ ] GitHub authorization granted
- [ ] Repository connected to Codemagic
- [ ] Workflow configured (`codemagic.yaml`)
- [ ] Code signing certificates uploaded
- [ ] App Store Connect API key added
- [ ] Bundle ID configured
- [ ] Icons added to iOS project
- [ ] Build triggered successfully

### **After Build:**

- [ ] Build completed without errors
- [ ] .ipa file downloaded
- [ ] Tested on device/simulator
- [ ] Ready for App Store submission

---

## 🚀 Next Steps

After successful build:

1. **Download .ipa** from Codemagic
2. **Test on device** (via TestFlight or direct install)
3. **Submit to App Store Connect**
4. **Fill in app metadata:**
   - Screenshots (5-8 required)
   - Description
   - Keywords
   - Support URL: https://OneUmmah.ca/support
   - Privacy Policy: https://OneUmmah.ca/privacy
5. **Submit for review**
6. **Wait 1-3 days** for Apple review
7. **Go live!** 🎉

---

## 📚 Resources

### **Git & GitHub:**
- Git Documentation: https://git-scm.com/doc
- GitHub Guides: https://guides.github.com

### **Codemagic:**
- Getting Started: https://docs.codemagic.io/getting-started/
- iOS Code Signing: https://docs.codemagic.io/yaml-code-signing/signing-ios/
- YAML Configuration: https://docs.codemagic.io/yaml/yaml-getting-started/

### **Apple Developer:**
- App Store Connect: https://appstoreconnect.apple.com
- Developer Portal: https://developer.apple.com
- TestFlight: https://developer.apple.com/testflight/

### **One Ummah Documentation:**
- `APP.md` - Technical documentation
- `WHITE-LABEL-COMPLETE.md` - White-label guide
- `UPDATES-FEB-28-2026.md` - Latest updates

---

**Last Updated:** February 28, 2026  
**Status:** Ready for GitHub export and Codemagic build! 🚀
