# One Ummah - Islamic Social Media Platform

> Connecting Muslims worldwide to spread unity and brotherhood

[![iOS App](https://img.shields.io/badge/Platform-iOS-black.svg)](https://www.apple.com/app-store/)
[![React](https://img.shields.io/badge/React-18.x-blue.svg)](https://reactjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.x-blue.svg)](https://www.typescriptlang.org/)
[![License](https://img.shields.io/badge/License-Proprietary-red.svg)]()

---

## 📱 About

**One Ummah** is a full-featured Islamic social media platform designed to connect Muslims worldwide. The app combines social networking features with essential Islamic tools like prayer times, Adhan notifications, and Islamic content sharing.

### ✨ Key Features

- 📝 **Social Networking**: Posts, comments, likes, shares, reposts
- 📹 **Video Recording**: Instagram-style camera with Littles (15s-3min vertical) and Length (3min+ horizontal) videos
- 🎥 **Photo Capture**: Full camera integration for photo sharing
- 🕌 **Prayer Times**: Worldwide prayer times with city/country search (powered by Aladhan API)
- 🔔 **Adhan Notifications**: 8 authentic Adhan reciters with full audio files
- ⏰ **Prayer Reminders**: Customizable notifications (at time, 5/10/15 minutes before)
- 👥 **Friend System**: Friend requests, suggestions based on location
- 💬 **Direct Messaging**: Private messaging with read receipts
- 🌍 **Global Community**: Connect with Muslims from around the world

---

## 🛠️ Tech Stack

### **Frontend**
- **React 18** with TypeScript
- **Vite** for fast development and optimized builds
- **Tailwind CSS** for styling
- **shadcn/ui** component library
- **React Router** for navigation
- **Lucide React** for icons

### **Backend**
- **Node.js** with TypeScript
- **Prisma ORM** for database management
- **SQLite** database (development/production)
- **Express-style** RPC endpoints
- **Adaptive AI SDK** for platform integration

### **Media & Assets**
- **Instagram-style camera** with VIDEO/PHOTO modes
- **8 Adhan reciters** (1.4MB total audio files)
- **Optimized icons** for iOS (13 sizes)
- **Responsive design** (mobile-first)

---

## 📦 Project Structure

```
one-ummah/
├── src/
│   ├── api/                    # Backend RPC procedures
│   │   ├── procedures.ts       # Main API endpoints
│   │   └── server.ts           # Server configuration
│   ├── components/             # React components
│   │   ├── InstagramVideoRecorder.tsx  # Camera component
│   │   ├── Layout.tsx          # App layout with navigation
│   │   └── ui/                 # shadcn/ui components
│   ├── pages/                  # Page components
│   │   ├── HomePage.tsx        # Main feed
│   │   ├── PrayerTimesPage.tsx # Prayer times + Adhan
│   │   ├── FriendsPage.tsx     # Friend management
│   │   ├── MessagesPage.tsx    # Direct messaging
│   │   ├── ProfilePage.tsx     # User profile
│   │   ├── SettingsPage.tsx    # App settings
│   │   └── LoginPage.tsx       # Authentication
│   ├── lib/                    # Utility functions
│   ├── App.tsx                 # Main app component
│   ├── main.tsx                # App entry point
│   └── index.css               # Global styles
├── public/
│   ├── adhans/                 # Adhan audio files (8 reciters)
│   ├── icon*.png               # App icons (various sizes)
│   ├── favicon.ico             # Browser favicon
│   └── manifest.json           # PWA manifest
├── ios-icons/                  # iOS app icons (13 sizes)
├── migrations/                 # Prisma database migrations
├── schema.prisma               # Database schema
├── package.json                # Dependencies
├── vite.config.ts              # Vite configuration
└── tsconfig.json               # TypeScript configuration
```

---

## 🚀 Getting Started

### **Prerequisites**

- **Node.js** 18.x or higher
- **npm** or **yarn**
- **Git**

### **Installation**

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR-USERNAME/one-ummah-ios.git
   cd one-ummah-ios
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Set up environment variables:**
   
   The project includes `.env.development` and `.env.production` files. These are tracked in git (required for the Adaptive platform).

4. **Run database migrations:**
   ```bash
   npx prisma migrate dev
   ```

5. **Start development server:**
   ```bash
   npm run dev
   ```

6. **Open in browser:**
   ```
   http://localhost:57079
   ```

---

## 📱 Building for iOS

This project is configured to build iOS apps using **Codemagic CI/CD**.

### **Codemagic Setup**

1. **Connect Codemagic to GitHub:**
   - Sign up at https://codemagic.io
   - Connect your GitHub account
   - Select this repository

2. **Configure iOS Build:**
   - Set up iOS code signing (certificates + provisioning profiles)
   - Configure bundle ID: `com.oneummah.app` (or your preferred ID)
   - Set app version and build number

3. **Build Settings:**
   - **Icons:** All 13 iOS icon sizes are in `/ios-icons/`
   - **Assets:** Adhan audio files in `/public/adhans/`
   - **Environment:** Use production environment for App Store builds

4. **Trigger Build:**
   - Push to `main` branch (auto-build)
   - Or manually trigger build in Codemagic dashboard

5. **Download .ipa:**
   - Build completes in 10-20 minutes
   - Download .ipa file from Codemagic
   - Submit to App Store Connect

### **Manual Build (Alternative)**

If you prefer building locally:

```bash
# Install dependencies
npm install

# Build for production
npm run build

# Output will be in /dist directory
```

---

## 🗄️ Database Schema

The app uses **Prisma ORM** with **SQLite** database.

### **Main Models:**

- **User**: Email, password, profile info, city, country
- **Post**: Content, images, videos, video type (littles/length)
- **Comment**: Post comments with user info
- **Like/Dislike**: Post engagement
- **Share/Repost**: Content sharing
- **View**: Post view tracking
- **Message**: Direct messaging between users
- **FriendRequest/Friendship**: Social connections

### **Database Commands:**

```bash
# Generate Prisma client
npx prisma generate

# Create migration
npx prisma migrate dev --name description

# View database
npx prisma studio
```

---

## 🎨 Customization

### **Branding**

- **App Name:** "One Ummah" (easily customizable)
- **Colors:** Black background with gold accents
- **Theme:** Islamic, professional design
- **Icons:** Located in `/public/` and `/ios-icons/`

### **Key Files to Customize:**

- `src/components/Layout.tsx` - Header, footer, navigation
- `src/index.css` - Global styles and theme colors
- `public/manifest.json` - PWA configuration
- `index.html` - Page title and meta tags

---

## 🔐 Authentication

The app uses **email/password authentication** with:

- ✅ Email validation
- ✅ Password hashing (bcrypt)
- ✅ "Remember Me" option
- ✅ Forgot password recovery
- ✅ Forgot email recovery

**No phone number required** - privacy-focused design.

---

## 📸 Video Recording System

### **Instagram-Style Camera**

Located in `src/components/InstagramVideoRecorder.tsx`:

- **VIDEO Mode:**
  - **Littles**: 15 seconds - 3 minutes, vertical (9:16)
  - **Length**: 3 minutes - unlimited, horizontal (16:9)
- **PHOTO Mode:**
  - Capture photos with camera button
- **Features:**
  - Front/back camera flip
  - Proper face centering (`object-contain`)
  - Front camera mirroring
  - Real-time recording timer
  - Video preview before posting

---

## 🕌 Prayer Times & Adhan

### **Prayer Times API**

Powered by **Aladhan API** (https://aladhan.com/prayer-times-api):

- Search by city/country
- Worldwide coverage
- 5 daily prayers: Fajr, Dhuhr, Asr, Maghrib, Isha
- Accurate calculation methods

### **Adhan Reciters (8 Total)**

All audio files are **FULL Adhan recordings** (not samples):

1. **Mishary (Minshawi)** - 232KB - Classic Saudi style
2. **Abdul Basit** - 203KB - Egyptian melodious
3. **Adhan from Mecca** - 199KB - Masjid al-Haram
4. **Egyptian Style** - 181KB - Traditional Egyptian
5. **Abdul Ghaffar** - 185KB - Traditional classic
6. **Hafiz Murad (Turkish)** - 102KB - Turkish style
7. **Saber (Indonesian)** - 148KB - Southeast Asian
8. **Adhan from Medina** - 96KB - Masjid an-Nabawi

**Total Size:** 1.4MB (highly optimized)

### **Notification Features**

- Browser push notifications
- Customizable reminders (at time, 5/10/15 min before)
- Plays Adhan audio with notifications
- Volume control
- Favorite reciters system
- Search reciters by region

---

## 🌐 White-Label Ready

This app is **100% white-labeled** with:

- ✅ NO third-party branding visible to users
- ✅ Custom "One Ummah" branding throughout
- ✅ Adaptive chat widget completely hidden
- ✅ Professional appearance for App Store
- ✅ Custom domain support (OneUmmah.ca)

**Documentation:**
- `WHITE-LABEL-COMPLETE.md` - Full white-label verification
- `NAMECHEAP-DOMAIN-SETUP.md` - Custom domain setup guide

---

## 📚 Documentation Files

- **APP.md** - Comprehensive app documentation
- **WHITE-LABEL-COMPLETE.md** - White-label verification
- **UPDATES-FEB-28-2026.md** - Latest updates summary
- **NAMECHEAP-DOMAIN-SETUP.md** - Custom domain setup
- **DOMAIN-SETUP-CHECKLIST.md** - Quick setup checklist
- **IOS-ICON-SETUP.md** - Icon documentation
- **PRAYER-NOTIFICATIONS.md** - Prayer notification guide
- **VIDEO-SYSTEM-GUIDE.md** - Video recording system docs

---

## 🚢 Deployment

### **Development**

```bash
npm run dev
```

### **Production Build**

```bash
npm run build
```

### **iOS App Store**

1. Build with Codemagic (recommended)
2. Download .ipa file
3. Upload to App Store Connect
4. Fill in app metadata
5. Submit for review

**Expected Review Time:** 1-3 days

---

## 📝 License

**Proprietary** - All rights reserved.

This project is private and not licensed for public use or distribution.

---

## 👨‍💻 Developer

**Yahye Abdirahman**

- **App:** One Ummah
- **Platform:** iOS (React Native Web + Adaptive AI)
- **Domain:** OneUmmah.ca (custom domain)
- **Status:** Production-ready, pending App Store approval

---

## 🆘 Support

For issues, questions, or support:

1. Check documentation files in project root
2. Review `APP.md` for technical details
3. Contact developer directly

---

## 🙏 Acknowledgments

- **Aladhan API** - Prayer times data
- **PrayTimes.org** - Adhan audio files
- **Adaptive AI** - Development platform
- **shadcn/ui** - Component library
- **Lucide** - Icon library

---

## 📊 App Statistics

- **Total Lines of Code:** ~10,000+
- **Components:** 30+
- **Pages:** 15+
- **Database Models:** 12
- **API Endpoints:** 20+
- **Adhan Audio Files:** 8 (1.4MB total)
- **Icons:** 18 (web + iOS)
- **Target Platform:** iOS 15+
- **App Store Category:** Social Networking

---

## 🎯 Roadmap

### **Phase 1: Launch** ✅
- [x] Core social features
- [x] Prayer times integration
- [x] Adhan notifications
- [x] Video recording system
- [x] White-label complete
- [x] iOS icons optimized
- [ ] App Store submission

### **Phase 2: Growth** (Post-Launch)
- [ ] Custom domain active (OneUmmah.ca)
- [ ] User onboarding flow
- [ ] Push notifications (iOS)
- [ ] Analytics integration
- [ ] Performance optimization

### **Phase 3: Expansion** (Future)
- [ ] Android app
- [ ] More Adhan reciters
- [ ] Qibla direction finder
- [ ] Islamic calendar integration
- [ ] Quran reading feature
- [ ] Community groups/forums

---

**Last Updated:** February 28, 2026  
**Version:** 1.0.0  
**Status:** Production-ready, preparing for App Store submission

---

**Built with ❤️ for the Muslim community worldwide** 🌍🕌
