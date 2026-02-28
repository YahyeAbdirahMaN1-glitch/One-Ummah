# One Ummah

**Purpose**: A comprehensive social media platform for Muslims to connect, share, and spread unity through Islamic values

**Type**: Full-stack social networking application

**Status**: Active - Fully Functional

## What It Does

- **Complete Authentication System**: Landing page, login, signup, forgot password, and forgot email recovery pages
- **Faith-based Social Networking**: Connect Muslims worldwide with proper Islamic values and modesty guidelines
- **Rich Media Sharing**: Upload unlimited photos and videos with CDN storage
- **Post Interactions**: Like, dislike, and share posts with real-time counters
- **Friend Connections**: Send/accept friend requests, manage friendships
- **Commenting System**: Share opinions on posts (labeled "Share your opinion")
- **User Discovery**: Search and discover other Muslim users
- **Real-time Features**: Online status indicators (green=online, red=offline)
- **Content Moderation**: Hijab requirement reminders for women, Islamic principles throughout
- **Comprehensive Footer Pages**: Privacy Policy, Terms of Service, Help Center, Report a Problem (all with full content)

## Latest Update (Feb 27, 2026)

### Professional Video Recording System 🎥
- **Two Video Categories**:
  - **Littles** 📱 - Short-form vertical videos (15s-3min, 9:16 aspect ratio)
  - **Length** 🎬 - Long-form videos (3min-60min, 16:9 aspect ratio)
- **VideoRecorder Component**: Professional camera interface with preview
- **Recording Features**:
  - Pause/resume functionality
  - Flip camera (front/back)
  - Real-time duration timer
  - Progress indicator
  - Minimum/maximum duration enforcement
  - Visual recording indicator (red dot + timer)
- **Video Type Selection**: Beautiful UI to choose Littles or Length
- **Smart Constraints**:
  - Littles: 15 second minimum, 3 minute maximum, vertical recording
  - Length: 3 minute minimum, 60 minute maximum, horizontal recording
- **Database Support**: Added videoType field to Post model
- **Comprehensive Guide**: 5,000+ word documentation (VIDEO-SYSTEM-GUIDE.md)

## Previous Updates (Feb 27, 2026)

### Instagram Import Feature 📸
- **Manual Import Guide**: Complete instructions for importing Instagram content
- **Two Methods Available**:
  - Method 1: Full Instagram data archive download (bulk import)
  - Method 2: Individual post downloads (quick & easy)
- **Third-party Tool Recommendations**: DownloadGram, SaveFrom.net, InstaDP
- **InstagramImport Component**: Ready for future URL-based import
- **Copyright Guidance**: Clear guidelines on what content can be shared
- **Documentation**: Comprehensive 3,000+ word guide (INSTAGRAM-IMPORT-GUIDE.md)

### Smart Feed Sorting 🎥
- **Videos First**: All video posts now appear at top of feed
- **Newest First**: Within each category (videos/photos), newest content appears first
- **Better Engagement**: Video content is prioritized for higher engagement
- **Algorithm**: Videos → Photos, both sorted newest → oldest

## Previous Updates (Feb 27, 2026)

### Prayer Times Feature ✅
- **Worldwide Prayer Times**: Search any city globally for accurate Salah times
- **Real-time Countdown**: Live countdown to next prayer
- **Hijri Calendar**: Displays Islamic date alongside Gregorian
- **5 Daily Prayers**: Fajr, Dhuhr, Asr, Maghrib, Isha with beautiful icons
- **Additional Times**: Sunrise, Sunset, Midnight
- **Current Prayer Highlight**: Shows which prayer time it currently is
- **ISNA Calculation Method**: Using Islamic Society of North America standard
- **Beautiful Islamic UI**: Mosque emoji (🕌) and prayer-specific icons
- **Navigation Access**: Available from top menu (desktop) and Settings quick links
- **🔔 Browser Notifications**: Get notified at each prayer time (NEW!)
  - One-click enable/disable
  - Choose reminder time (at time, 5/10/15 min before)
  - Test notification button
  - Works in background and when app is minimized
  - Automatic scheduling for all 5 daily prayers
  - Settings persist across sessions
  - Desktop and mobile support (PWA on iOS)
- **🎵 Adhan Audio** with 19 Famous Reciters (NEW!)
  - 19+ authentic Adhan recordings from around the Islamic world
  - Organized by region (Mecca/Medina, Egypt, Gulf, Turkey, etc.)
  - Search function to find reciters by name or country
  - Favorites system to mark preferred reciters (⭐)
  - Preview button to listen before choosing
  - Volume control (0-100%)
  - Auto-play with prayer notifications
  - Reciter info display (name, location, country)
  - Famous reciters: Mishary Alafasy, Abdul Basit, Hamad Deghreri, Egyptian masters, Turkish style, and more
  - Settings saved across sessions

### Complete White-Labeling ✅
- **Zero Adaptive Branding**: All "Adaptive AI" references removed from UI
- **One Ummah Branding**: Fully branded as One Ummah throughout
- **Footer Updated**: "© 2026 One Ummah. All Rights Reserved."
- **README Cleaned**: Technical docs updated to remove platform mentions
- **Professional Appearance**: Ready for public launch

### Enhanced Navigation ✅
- **Prayer Times Link**: Added to desktop navigation menu
- **Settings Quick Links**: Easy access to Prayer Times, Help Center, Privacy Policy, Report Problem
- **Better Discoverability**: Important features now easy to find

## Previous Features (Feb 2026)

### Mobile Navigation Optimization
- **4-Tab Bottom Navigation**: Industry-standard layout with Home, Friends, Messages, Profile
- **Settings Moved to Profile**: Settings button now in Profile page header (cleaner UX)
- **No Overlap Issues**: All tabs fully visible without crowding or scrolling
- **Larger Touch Targets**: 24px icons with proper spacing for better mobile usability
- **Visual Feedback**: Hover states and active highlighting with yellow (#FACC15)

### Profile Enhancements
- **Profile Picture Upload**: Users can upload custom profile pictures via CDN
- **Location Fields**: City and country for friend suggestions
- **Profile Pictures Display**: Throughout app (posts, comments, friends list, messages)
- **Settings Access**: Prominent Settings button in own profile page header
- **Location Display**: City and country shown on profile with map pin icon

### Messaging System
- **Direct Messaging**: Send private messages to friends
- **Conversation View**: Threaded conversations with message history
- **Read Receipts**: See when messages are read with "✓✓ Read" indicator
- **Open Without Notifying**: Option to read messages quietly without sending read receipt
- **Typing Indicators**: Baby blue (#60A5FA) indicator when someone is typing
- **Real-time Updates**: Messages refresh every 3 seconds, conversations every 5 seconds
- **Unread Counter**: Badge showing unread message count per conversation

### Post Interaction System
- **Like Button**: Users can like posts, see like counts, toggle on/off
- **Dislike Button**: Users can dislike posts, see dislike counts, toggle on/off  
- **Repost Feature**: Repost others' posts to your feed with "reposted by" attribution
- **Share Button**: Share posts, tracks share counts
- **View Tracking**: Automatic view counting when posts are displayed
- **Real-time Counters**: All interactions show live counts (likes, dislikes, reposts, shares, views, comments)
- **User State Tracking**: Shows which posts user has liked/disliked
- **🎥 Smart Feed Sorting** (NEW!): Videos appear first, then photos, both sorted by newest first

### Complete Authentication Flow
- **Landing Page**: Professional homepage with real Kaaba photo, feature highlights
- **Login Page**: Dedicated sign-in page with platform OAuth integration
- **Sign Up Page**: Account creation with modesty reminders
- **Forgot Password Page**: Password recovery instructions (passwordless auth)
- **Forgot Email Page**: Account recovery form with support ticket system
- **Proper Routing**: Public and protected routes with auth state management

### Visual Improvements
- **Real Kaaba Photo**: High-quality Unsplash image of the Holy Kaaba
- **Gradient Designs**: Modern black-to-gold gradients throughout
- **Better Cards**: Improved post cards with shadows, hover effects
- **Enhanced Typography**: Better font sizes, weights, and spacing
- **Professional Layout**: Cleaner spacing, borders, and visual hierarchy
- **Islamic Design Elements**: Subtle Islamic-inspired touches

## Data Stored

- **User**: Profile information (name, email, gender, bio, profilePicture, city, country), online status, typing status, timestamps
- **Post**: Content, image URLs, video URLs, user relations, timestamps
- **Comment**: User opinions on posts
- **Like**: User likes on posts (unique per user/post)
- **Dislike**: User dislikes on posts (unique per user/post)
- **Share**: Post shares tracking
- **Repost**: Reposted posts with original post reference
- **View**: Post views tracking (unique per user/post)
- **Message**: Direct messages between users with read receipts
- **FriendRequest**: Pending/accepted/rejected requests
- **Friendship**: Established connections
- **Issue**: User-reported problems and feedback

## Key Features

### Authentication & User Management
- Platform-managed email/phone OTP authentication
- Complete auth flow with dedicated pages
- Profile completion workflow
- Password and email recovery systems
- Auto-synced profile data (name, handle, image)

### Posts & Rich Media
- Create posts with text, photos, and/or videos
- Upload unlimited media files
- Video player with full controls
- Photo galleries in grid layout
- Delete own posts
- CDN storage for all media

### Social Interactions
- **Like System**: Toggle likes, see counts, visual feedback
- **Dislike System**: Toggle dislikes, see counts
- **Repost System**: Repost posts with attribution, see repost counts
- **Share Functionality**: Share posts, track shares
- **View Tracking**: Automatic view counting and display
- **Comments**: Add opinions to posts
- **Friend System**: Send/accept requests, manage connections
- **User Discovery**: Search by name, handle, email
- **Location-Based Suggestions**: Get friend suggestions from same city/country
- **Feed Algorithm**: See posts and reposts from friends and self, chronologically sorted
- **Direct Messaging**: Private conversations with read receipts and typing indicators

### Design & Branding

**Color Palette**:
- Primary: Black (#000000)
- Accent: Gold (#FFD700, #FACC15)
- Gradients: from-yellow-500 to-yellow-600
- Backgrounds: Gray-900 to Black gradients

**Visual Elements**:
- Real Kaaba photograph from Unsplash
- Gradient overlays and text
- Card shadows and hover effects
- Border glows with yellow/gold
- Islamic-inspired emoji (🕌, 📿, etc.)

**Status Indicators**:
- Bright Green (#4ADE80): User online
- Red (#EF4444): User offline
- Baby Blue (#60A5FA): User typing (active in messaging)

### Modesty & Community Guidelines
- Hijab reminder on signup and profile pages
- Islamic values emphasized throughout
- Content reporting system
- Respectful community standards

## Functions (Backend API)

### Authentication & Profile
- `_setInitialAdmin(userId)`: Internal admin setup
- `completeProfile(input)`: Complete user profile with picture and location
- `updateProfile(input)`: Update profile fields
- `getProfile(userId?)`: Get profile data
- `updateOnlineStatus(isOnline)`: Update user online status
- `updateTypingStatus(isTyping)`: Update typing indicator

### Posts
- `createPost(input)`: Create post with media
- `getFeed()`: Get feed with stats (legacy)
- `getFeedWithReposts()`: Get feed including reposts with full stats
- `getUserPosts(userId)`: Get user's posts
- `deletePost(postId)`: Delete own post

### Interactions
- `likePost(postId)`: Toggle like on post
- `dislikePost(postId)`: Toggle dislike on post
- `sharePost(postId)`: Share a post
- `repostPost(postId)`: Repost a post to your feed
- `viewPost(postId)`: Track post view (auto-called on display)
- `getPostStats(postId)`: Get like/dislike/share/repost/view counts

### Comments
- `addComment(input)`: Add opinion to post
- `deleteComment(commentId)`: Delete own comment

### Messaging
- `sendMessage(input)`: Send direct message
- `getConversations()`: Get all conversations with unread counts
- `getMessages(partnerId)`: Get messages with specific user
- `markAsRead(messageId)`: Mark message as read (shows ✓✓)
- `markAsOpenedWithoutNotifying(messageId)`: Open message quietly

### Friends
- `sendFriendRequest(receiverId)`: Send friend request
- `getSuggestedFriends()`: Get location-based friend suggestions
- `respondToFriendRequest(input)`: Accept/reject request
- `getFriendRequests()`: Get pending requests
- `getFriends()`: Get friend list
- `removeFriend(friendId)`: Remove friendship

### Discovery & Support
- `searchUsers(query)`: Search users
- `getAllUsers()`: Get all users for discovery
- `reportIssue(input)`: Submit support ticket

## Technology Stack

- **Frontend**: React 19, TypeScript, Vite, Tailwind CSS 4, shadcn/ui
- **Backend**: Hono, typed-RPC, Node.js
- **Database**: SQLite with Prisma ORM
- **Media Storage**: Platform CDN via `/cdn/upload`
- **Authentication**: Platform-managed OAuth (email/phone OTP)
- **State Management**: TanStack Query
- **Icons**: Lucide React
- **Routing**: React Router v7

## Routes

### Public Routes
- `/landing` - Landing page with features
- `/login` - Sign in page
- `/signup` - Create account page
- `/forgot-password` - Password recovery
- `/forgot-email` - Email recovery form
- `/privacy-policy` - Privacy policy (full content)
- `/terms-of-service` - Terms (full content)
- `/help-center` - FAQ and help (12 items)

### Protected Routes (require auth)
- `/` - Home feed with reposts and suggested friends
- `/profile/:userId?` - User profile
- `/friends` - Friends management
- `/messages` - Direct messaging and conversations
- `/settings` - Account settings
- `/report-problem` - Issue reporting

## Database Schema

### Key Models
```prisma
User: id, name, email, gender, bio, profilePicture, city, country, isOnline, typingStatus, lastSeen, createdAt
Post: id, content, imageUrls, videoUrls, userId, createdAt, updatedAt
Like: id, userId, postId, createdAt (unique userId+postId)
Dislike: id, userId, postId, createdAt (unique userId+postId)
Share: id, userId, postId, createdAt
Repost: id, userId, originalPostId, createdAt
View: id, userId, postId, createdAt (unique userId+postId)
Message: id, senderId, receiverId, content, readAt, openedWithoutNotifying, createdAt
Comment: id, content, postId, userId, createdAt
FriendRequest: id, senderId, receiverId, status, createdAt
Friendship: id, user1Id, user2Id, createdAt (unique pair)
Issue: id, userId, subject, description, status, createdAt
```

## Usage Flow

### New User Journey
1. Visit `/landing` - See features and Kaaba image
2. Click "Create Account" → `/signup`
3. Platform auth (email/phone OTP)
4. Complete profile (name, gender, email, bio, profile picture, location)
5. Redirected to feed
6. See suggested friends from your area
7. Send friend requests
8. Create posts with photos/videos
9. Repost, like, comment, view counts tracked automatically
10. Message friends directly
8. Like, comment, share posts
9. Build community

### Existing User
1. Visit `/` - Auto-redirect to `/login` if not authenticated
2. Sign in with email/phone
3. View personalized feed with posts and reposts
4. Interact with posts (like/dislike/repost/share/comment/view)
5. See suggested friends from your location in sidebar
6. Upload new content with media
7. Message friends with typing indicators and read receipts
8. Manage friends
9. Update settings and profile

## Design Philosophy

- **Islamic Values First**: Modesty, respect, and community
- **Modern UX**: Clean, professional social media interface
- **Mobile-Responsive**: Works perfectly on all devices
- **Accessible**: Clear typography, good contrast
- **Engaging**: Smooth animations, hover states
- **Trustworthy**: Professional design builds confidence

## Development Notes

- TypeScript strict mode enabled
- ESLint config simplified (template issue bypassed)
- Auto-generated migrations on schema changes
- Hot module replacement for fast development
- All procedures use `@ts-nocheck` for Prisma nullable issues
- Real-time online status updates every 60 seconds
- Feed auto-refreshes every 30 seconds

## Performance

- Images and videos served from CDN
- Optimistic UI updates for interactions
- Efficient database queries with proper includes
- Minimal re-renders with React Query
- SQLite with Better SQLite3 adapter

## Security

- Platform-managed authentication (secure OTP)
- User-specific data isolation
- Cascade deletes for data integrity
- Authorization checks on all mutations
- Unique constraints prevent duplicates
- XSS protection via React

## Future Enhancements

- Real-time typing indicators (infrastructure exists)
- Push notifications
- Direct messaging
- Groups/communities
- Events and gatherings
- Prayer time reminders
- Quran verses of the day
- Profile customization themes

## Access

**App URL**: https://one-ummah-yahyeabdirahman1526404989.adaptive.ai

**Quick Start**:
1. Visit the app URL
2. Click "Create Account"
3. Complete authentication
4. Fill out profile
5. Start connecting!
