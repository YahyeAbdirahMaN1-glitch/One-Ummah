# Codemagic Setup Guide for One Ummah

## Prerequisites

- [x] Apple Developer Account ($99/year) - ✅ Already paid
- [x] App icon ready (1024×1024 PNG) - ✅ `/public/icon.png`
- [x] App configured and working - ✅ Done

## Step-by-Step Codemagic Setup

### 1. Create Codemagic Account

1. Go to https://codemagic.io
2. Sign up with GitHub, GitLab, or Bitbucket
3. Free tier includes 500 build minutes/month

### 2. Prepare Your Code Repository

#### Option A: Push to GitHub (Recommended)

```bash
# Initialize git if not already done
cd /home/computer/one-ummah
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit - One Ummah app ready for iOS build"

# Create GitHub repository (via GitHub website)
# Then add remote and push:
git remote add origin https://github.com/YOUR_USERNAME/one-ummah.git
git branch -M main
git push -u origin main
```

#### Option B: Use GitLab or Bitbucket
Same process as GitHub, just use their respective URLs.

### 3. Connect Repository to Codemagic

1. Log into Codemagic
2. Click "Add application"
3. Select your repository provider (GitHub/GitLab/Bitbucket)
4. Authorize Codemagic to access your repositories
5. Select the `one-ummah` repository
6. Click "Finish setup"

### 4. Configure iOS Build

1. **Select App Type**: React Native / Web App
2. **Build Configuration**:
   - Framework: **React** / **Web App**
   - Build tool: **npm**
   - Package manager: **npm**

3. **Build Commands**:
   ```yaml
   scripts:
     - npm install
     - npm run build
   ```

4. **iOS Configuration**:
   - Bundle ID: `com.oneummah.app`
   - Team: Select your Apple Developer team
   - Provisioning profile: Automatic
   - Certificate: Automatic

### 5. Add Capacitor Configuration

If Codemagic doesn't automatically detect Capacitor, add these commands:

```yaml
scripts:
  - npm install
  - npm install @capacitor/core @capacitor/cli @capacitor/ios
  - npx cap init "One Ummah" com.oneummah.app --web-dir=dist
  - npm run build
  - npx cap add ios
  - npx cap copy ios
  - npx cap sync ios
```

### 6. Configure App Icon

Codemagic will automatically use `/public/icon.png` when building.

If asked manually:
- **Icon path**: `/public/icon.png`
- **Or upload**: `/home/computer/one-ummah/public/icon.png`

### 7. Apple Developer Account Setup

1. In Codemagic, go to **Team settings** → **Integrations** → **Apple Developer Portal**
2. Click "Add integration"
3. Enter your Apple Developer credentials:
   - Apple ID: `your-apple-id@email.com`
   - App-specific password (generate from appleid.apple.com)

4. Or use API Key (recommended):
   - Go to App Store Connect → Users and Access → Keys
   - Generate new API key
   - Download and upload to Codemagic

### 8. Configure codemagic.yaml

Create `/home/computer/one-ummah/codemagic.yaml`:

```yaml
workflows:
  ios-workflow:
    name: iOS Build
    max_build_duration: 60
    environment:
      groups:
        - app_store_credentials
      vars:
        XCODE_WORKSPACE: "ios/App/App.xcworkspace"
        XCODE_SCHEME: "App"
        BUNDLE_ID: "com.oneummah.app"
      node: 18
      xcode: latest
      cocoapods: default
    scripts:
      - name: Install npm dependencies
        script: |
          npm install
      - name: Install Capacitor
        script: |
          npm install @capacitor/core @capacitor/cli @capacitor/ios
      - name: Initialize Capacitor
        script: |
          npx cap init "One Ummah" com.oneummah.app --web-dir=dist
      - name: Build web app
        script: |
          npm run build
      - name: Add iOS platform
        script: |
          npx cap add ios
      - name: Copy web assets
        script: |
          npx cap copy ios
          npx cap sync ios
      - name: Set up code signing
        script: |
          keychain initialize
      - name: Fetch signing files
        script: |
          app-store-connect fetch-signing-files $BUNDLE_ID \
            --type IOS_APP_STORE \
            --create
      - name: Use signing certificates
        script: |
          keychain add-certificates
      - name: Set up code signing in Xcode
        script: |
          xcode-project use-profiles
      - name: Build iOS app
        script: |
          xcode-project build-ipa \
            --workspace "$XCODE_WORKSPACE" \
            --scheme "$XCODE_SCHEME"
    artifacts:
      - build/ios/ipa/*.ipa
      - /tmp/xcodebuild_logs/*.log
    publishing:
      email:
        recipients:
          - your-email@example.com
      app_store_connect:
        api_key: $APP_STORE_CONNECT_API_KEY
        submit_to_testflight: true
```

### 9. Build Settings

**Environment Variables to Set in Codemagic:**

- `BUNDLE_ID`: `com.oneummah.app`
- `APP_STORE_CONNECT_API_KEY`: (Your API key from Apple)
- `XCODE_SCHEME`: `App`
- `XCODE_WORKSPACE`: `ios/App/App.xcworkspace`

### 10. Start Build

1. Click "Start new build"
2. Select branch: `main`
3. Select workflow: `ios-workflow`
4. Click "Start build"
5. Wait 20-40 minutes for build to complete

### 11. Download IPA

Once build succeeds:
1. Go to build details
2. Download the `.ipa` file from artifacts
3. Or Codemagic can automatically submit to App Store Connect

## App Store Submission (After Build)

### Option 1: Automatic (via Codemagic)

Enable in `codemagic.yaml`:
```yaml
publishing:
  app_store_connect:
    submit_to_testflight: true
```

Codemagic will automatically upload to TestFlight.

### Option 2: Manual

1. Download `.ipa` file from Codemagic
2. Open **Transporter** app (Mac) or **Application Loader**
3. Sign in with Apple Developer account
4. Upload `.ipa` file
5. Go to App Store Connect
6. Fill in app details
7. Submit for review

## App Store Connect Setup

1. Go to https://appstoreconnect.apple.com
2. Click "My Apps" → "+" → "New App"
3. Fill in details:
   - **Platform**: iOS
   - **Name**: One Ummah
   - **Primary Language**: English
   - **Bundle ID**: com.oneummah.app
   - **SKU**: oneummah-001

4. **App Information**:
   - Category: Social Networking
   - Content Rights: Check if you own all content

5. **Pricing and Availability**:
   - Price: Free
   - Availability: All countries

6. **App Privacy**:
   - Complete privacy questionnaire
   - Add privacy policy URL: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/privacy-policy`

7. **Version Information**:
   - Version: 1.0
   - Upload screenshots (see ICON.md for sizes needed)
   - Description (see ICON.md for sample description)
   - Keywords: `muslim,islam,social,network,friends,ummah`
   - Support URL: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/help-center`

8. **Build**:
   - Select the build uploaded from Codemagic
   - Answer export compliance questions (usually "No")

9. **Submit for Review**

## Troubleshooting

### Build Fails: "No provisioning profile found"
**Solution**: Make sure you've connected your Apple Developer account in Codemagic settings.

### Build Fails: "Code signing error"
**Solution**: 
1. Go to Apple Developer → Certificates
2. Create new certificate if needed
3. Regenerate provisioning profile

### Icon Not Showing in Build
**Solution**: Icon should be automatically detected. If not:
1. Check `/public/icon.png` exists
2. Ensure it's 1024×1024
3. Re-run `npx cap copy ios`

### Build Takes Too Long
**Solution**: Codemagic free tier has 500 minutes/month. Upgrade if needed.

## Cost Estimate

- **Codemagic Free**: 500 minutes/month (enough for 8-12 builds)
- **Codemagic Pro**: $99/month (unlimited builds)
- **Apple Developer**: $99/year (already paid ✓)

## Timeline

- Repository setup: 15 minutes
- Codemagic configuration: 30 minutes
- First build: 30-40 minutes
- App Store Connect setup: 1 hour
- **Total**: ~2-3 hours for first submission

## Alternative: Use Capacitor Locally (If You Have Mac)

If you have a Mac:
1. Install Capacitor locally
2. Build iOS app in Xcode
3. Skip Codemagic entirely
4. See main App Store guide for details

## Support

**Codemagic Documentation**: https://docs.codemagic.io/  
**Capacitor Docs**: https://capacitorjs.com/docs/ios  
**App Store Connect**: https://developer.apple.com/app-store-connect/

## Next Steps

1. ✅ Icons ready (see ICON.md)
2. ⏳ Create GitHub repository
3. ⏳ Push code to GitHub
4. ⏳ Set up Codemagic account
5. ⏳ Connect repository
6. ⏳ Configure build
7. ⏳ Run first build
8. ⏳ Submit to App Store

Good luck with your iOS build! 🚀
