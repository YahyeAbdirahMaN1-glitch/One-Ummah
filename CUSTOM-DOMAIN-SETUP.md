# Custom Domain Setup for One Ummah

## Current URL

Your app is currently accessible at:
```
https://one-ummah-yahyeabdirahman1526404989.adaptive.ai
```

## White-Label / Custom Domain

To remove "adaptive.ai" from the URL and use your own domain (like `oneummah.com` or `app.oneummah.com`), you need to:

### Option 1: Use Codemagic + App Store (Recommended for Mobile)

When you build your iOS app with Codemagic and publish to the App Store:
- ✅ Users download "One Ummah" app
- ✅ App opens directly (no URL shown)
- ✅ No "adaptive.ai" branding visible
- ✅ Fully white-labeled experience

**This is the best solution for mobile apps!**

### Option 2: Custom Domain for Web Access

If you also want a custom domain for web access (optional):

**Requirements:**
1. Own a domain (e.g., `oneummah.com`)
2. Contact Adaptive AI support for custom domain setup
3. Configure DNS records (they will provide instructions)

**Steps:**
1. Purchase domain from registrar (GoDaddy, Namecheap, etc.)
2. Request custom domain from Adaptive support
3. Add CNAME record pointing to Adaptive servers
4. Wait for DNS propagation (24-48 hours)
5. Access your app at `app.oneummah.com`

### Option 3: Self-Host (Advanced)

If you want complete control and remove Adaptive entirely:

**Requirements:**
- Server/hosting (Vercel, AWS, DigitalOcean, etc.)
- Database (PostgreSQL)
- Technical knowledge

**Steps:**
1. Export your app code
2. Set up server environment
3. Deploy database
4. Configure environment variables
5. Deploy app to your server
6. Point your domain to your server

**Note:** This requires significant technical work and ongoing maintenance.

---

## For App Store Submission

**You don't need a custom domain for the iOS app!**

When users download your app from the App Store:
- App name: "One Ummah" ✅
- App icon: Your custom sky icon ✅
- No URLs shown to users ✅
- Fully branded experience ✅

The `adaptive.ai` domain is only visible if someone opens the web version. Most users won't see it because they'll use the native iOS app.

---

## Recommendation

**For now:**
1. ✅ Build iOS app with Codemagic
2. ✅ Submit to App Store as "One Ummah"
3. ✅ Users download and use native app (no URL visible)
4. ⏳ Later: Consider custom domain for web version if needed

**Priority:** Get the app on the App Store first. Custom domain is optional and can be added later.

---

## Current Branding Status

✅ **App Name:** "One Ummah"  
✅ **App Icon:** Custom sky theme icon  
✅ **All Adaptive branding removed from UI**  
✅ **Chat widget hidden**  
✅ **Ready for App Store**  

The only place "adaptive.ai" appears is in the web URL, which mobile app users won't see!
