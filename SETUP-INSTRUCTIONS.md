# 🚀 ONE UMMAH - SETUP INSTRUCTIONS

**Downloaded:** February 28, 2026  
**Framework:** React 18 + TypeScript + Vite  
**Size:** 7.7MB (source code only, excluding node_modules)

---

## 📦 What's Included

This ZIP contains your **complete One Ummah source code**:

- ✅ All React components (30+)
- ✅ All pages (15+)
- ✅ Backend API endpoints (20+)
- ✅ Database schema & migrations
- ✅ Icons (18 files, all sizes)
- ✅ Adhan audio files (8 reciters, 1.4MB)
- ✅ Configuration files
- ✅ Documentation (10+ files)

**Total:** 150+ files, 10,000+ lines of code

---

## 🛠️ SETUP INSTRUCTIONS

### **Step 1: Extract ZIP**

```bash
# Extract the ZIP file
unzip one-ummah-source-code.zip
cd one-ummah
```

---

### **Step 2: Install Dependencies**

```bash
# Install Node.js packages
npm install
```

**Requirements:**
- Node.js 18.x or higher
- npm 8.x or higher

**This will install:**
- React 18
- TypeScript
- Vite
- Tailwind CSS
- Prisma ORM
- shadcn/ui components
- All other dependencies

**Expected:** ~250MB in `node_modules/`

---

### **Step 3: Set Up Database**

```bash
# Generate Prisma client
npx prisma generate

# Run database migrations
npx prisma migrate dev
```

**This creates:**
- SQLite database (`development.db`)
- Prisma client for TypeScript
- All database tables (User, Post, Message, etc.)

---

### **Step 4: Start Development Server**

```bash
# Start Vite dev server
npm run dev
```

**Output:**
```
  VITE v7.3.1  ready in 603 ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
```

**Open:** http://localhost:5173/

---

## 🏗️ PROJECT STRUCTURE

```
one-ummah/
├── src/
│   ├── api/                    # Backend RPC endpoints
│   │   ├── procedures.ts       # Main API logic
│   │   ├── server.ts           # Server setup
│   │   └── db.ts               # Database client
│   ├── components/             # React components
│   │   ├── InstagramVideoRecorder.tsx  # Camera
│   │   ├── Layout.tsx          # App layout
│   │   └── ui/                 # shadcn components
│   ├── pages/                  # Page components
│   │   ├── HomePage.tsx        # Main feed
│   │   ├── PrayerTimesPage.tsx # Prayer times
│   │   ├── LoginPage.tsx       # Auth
│   │   └── ...
│   ├── lib/                    # Utilities
│   ├── App.tsx                 # Root component
│   ├── main.tsx                # Entry point
│   └── index.css               # Global styles
├── public/
│   ├── adhans/                 # Adhan audio (8 files)
│   ├── icon*.png               # App icons
│   └── manifest.json           # PWA config
├── ios-icons/                  # iOS icons (13 sizes)
├── migrations/                 # DB migrations
├── schema.prisma               # Database schema
├── package.json                # Dependencies
├── vite.config.ts              # Vite config
├── tsconfig.json               # TypeScript config
└── README.md                   # This file
```

---

## 📝 AVAILABLE SCRIPTS

```bash
# Development server (with HMR)
npm run dev

# Production build
npm run build

# Preview production build
npm run preview

# Database management
npx prisma studio        # Visual database editor
npx prisma migrate dev   # Create new migration
npx prisma generate      # Regenerate client
```

---

## 🗄️ DATABASE SCHEMA

**Main Models:**

- **User** - Email, password, profile info
- **Post** - Content, images, videos
- **Comment** - Post comments
- **Like/Dislike** - Engagement
- **Share/Repost** - Content sharing
- **View** - View tracking
- **Message** - Direct messaging
- **FriendRequest** - Friend requests
- **Friendship** - Social connections

**Full schema:** See `schema.prisma`

---

## 🌐 UPLOADING TO GITHUB

### **Option 1: Create New Repository**

```bash
# Initialize git (if not already)
git init
git add .
git commit -m "Initial commit: One Ummah source code"

# Create repo on GitHub, then:
git remote add origin https://github.com/YOUR-USERNAME/one-ummah-ios.git
git branch -M main
git push -u origin main
```

### **Option 2: Use Existing Repository**

Your repository is already set up at:
```
https://github.com/YahyeAbdirahMaN1-glitch/one-ummah-ios.git
```

Just create the repository on GitHub and push!

---

## 🔧 CODEMAGIC CI/CD SETUP

### **Step 1: Push to GitHub** (see above)

### **Step 2: Connect Codemagic**

1. Go to https://codemagic.io
2. Sign up with GitHub
3. Add your `one-ummah-ios` repository
4. Configure build settings

### **Step 3: Build Configuration**

**Build commands:**
```yaml
scripts:
  - npm install
  - npm run build
```

**Node version:** 18.x

**For iOS:**
- Upload code signing certificates
- Configure Bundle ID: `com.oneummah.app`
- Set icons from `/ios-icons/` directory

### **Step 4: Trigger Build**

Push to `main` branch → Automatic build → Download .ipa

**Full guide:** See `CODEMAGIC-SETUP.md`

---

## 📱 BUILDING FOR iOS

### **Icons Ready:**

All 13 iOS icon sizes are in `/ios-icons/`:
- 20x20, 29x29, 40x40, 58x58, 60x60
- 76x76, 80x80, 87x87, 120x120
- 152x152, 167x167, 180x180, 1024x1024

**Total:** 1.6MB optimized icons

### **App Store Assets:**

- App name: One Ummah
- Bundle ID: com.oneummah.app (or your choice)
- Icons: Ready ✅
- Adhan audio: Ready ✅
- All features working ✅

---

## 🎨 KEY FEATURES

### **Social Networking:**
- Posts with unlimited photos/videos
- Comments, likes, dislikes, shares, reposts
- Video-first feed sorting
- Direct messaging with read receipts
- Friend system with location suggestions

### **Islamic Features:**
- Prayer times (worldwide, 195+ countries)
- 8 Adhan reciters with full audio
- Prayer notifications (customizable)
- Reminders (at time, 5/10/15 min before)

### **Media:**
- Instagram-style camera (VIDEO/PHOTO modes)
- Littles: 15s-3min vertical videos
- Length: 3min+ horizontal videos
- Photo capture with camera

---

## 🔐 AUTHENTICATION

- Email/password login
- Password hashing (bcrypt)
- "Remember Me" option
- Forgot password recovery
- Forgot email recovery
- Profile setup wizard

**No phone number required** ✅

---

## 🌍 WHITE-LABEL READY

Your app is **100% white-labeled**:

- ✅ NO Adaptive AI branding
- ✅ Custom "One Ummah" branding
- ✅ Chat widget completely hidden
- ✅ Professional appearance
- ✅ App Store ready

**Docs:** See `WHITE-LABEL-COMPLETE.md`

---

## 📚 DOCUMENTATION FILES

- **README.md** - GitHub README (you're reading this)
- **APP.md** - Technical documentation
- **GITHUB-EXPORT-GUIDE.md** - GitHub setup (1000+ lines)
- **CODEMAGIC-SETUP.md** - Codemagic configuration
- **WHITE-LABEL-COMPLETE.md** - White-label verification
- **PRAYER-NOTIFICATIONS.md** - Prayer system docs
- **VIDEO-SYSTEM-GUIDE.md** - Video recording docs
- **DOMAIN-SETUP-CHECKLIST.md** - Custom domain guide

---

## 🆘 TROUBLESHOOTING

### **"Module not found" errors**

```bash
# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

### **Database errors**

```bash
# Reset database
rm development.db
npx prisma migrate dev
npx prisma generate
```

### **Build errors**

```bash
# Clear Vite cache
rm -rf dist node_modules/.vite
npm run build
```

### **Port already in use**

```bash
# Vite uses port 5173 by default
# Kill process or change port in vite.config.ts
```

---

## 📊 PROJECT STATS

- **Total Files:** 150+
- **Lines of Code:** 10,000+
- **Components:** 30+
- **Pages:** 15+
- **API Endpoints:** 20+
- **Database Models:** 12
- **Icons:** 18 (all sizes)
- **Adhan Reciters:** 8
- **Documentation:** 10+ files
- **Total Size:** 7.7MB (source)
- **With node_modules:** ~265MB

---

## 🎯 NEXT STEPS

1. ✅ Extract ZIP (done!)
2. ⏳ Run `npm install`
3. ⏳ Run `npx prisma migrate dev`
4. ⏳ Run `npm run dev`
5. ⏳ Test locally
6. ⏳ Push to GitHub
7. ⏳ Connect Codemagic
8. ⏳ Build iOS app
9. ⏳ Submit to App Store

---

## 🙏 SUPPORT

**Questions?** Check these files:
- `APP.md` - Complete technical docs
- `GITHUB-EXPORT-GUIDE.md` - GitHub setup
- `CODEMAGIC-SETUP.md` - CI/CD setup

**Resources:**
- React Docs: https://react.dev
- Vite Docs: https://vitejs.dev
- Prisma Docs: https://www.prisma.io/docs
- Tailwind CSS: https://tailwindcss.com

---

## 📄 LICENSE

**Proprietary** - All rights reserved.

This is your private source code. Not licensed for public distribution.

---

## ✅ VERIFIED COMPLETE

- [x] All source code included
- [x] All assets included (icons, audio, images)
- [x] All configuration files included
- [x] All documentation included
- [x] Database schema & migrations included
- [x] Ready to run locally
- [x] Ready for GitHub
- [x] Ready for Codemagic
- [x] Ready for App Store

---

**Built with ❤️ for the Muslim community**

**App:** One Ummah  
**Developer:** Yahye Abdirahman  
**Date:** February 28, 2026  
**Status:** Production-ready for iOS App Store

---

🚀 **Happy Building!**
