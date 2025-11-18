# 🎨 Chatboards App - Visual Flow & Screen Guide

## App Navigation Flow

```
📱 APP LAUNCH
    ↓
┌─────────────────────┐
│   SPLASH SCREEN     │  (3 seconds, animated)
│  "Chatboards for    │
│   the New Age"      │
└─────────────────────┘
    ↓
    ├─ Authenticated? ──YES──→ Message Boards Home
    │
    └─ NO ──→ Login Screen
                ↓
                ├─ Login Success ──→ Message Boards Home
                │
                └─ New User? ──→ Register Screen
                                    ↓
                                Registration Success ──→ Message Boards Home
```

## Screen-by-Screen Breakdown

### 1. 🌟 Splash Screen
```
╔════════════════════════════════╗
║   Gradient Background          ║
║   (Deep Purple → Light Purple) ║
║                                ║
║         🗨️ (Forum Icon)        ║
║                                ║
║       Chatboards               ║
║                                ║
║    for the New Age             ║
║                                ║
║         ⏳ Loading...          ║
╚════════════════════════════════╝
```
**Features**: Fade-in animation, auto-redirect

---

### 2. 🔐 Login Screen
```
╔════════════════════════════════╗
║   🗨️ Forum Icon                ║
║                                ║
║   Welcome Back!                ║
║   Login to your account        ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 📧 Email             │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 🔒 Password 👁        │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │      LOGIN           │    ║
║   └──────────────────────┘    ║
║                                ║
║   Don't have an account?       ║
║   [Register]                   ║
╚════════════════════════════════╝
```
**Features**: Email/password input, show/hide password, validation

---

### 3. 📝 Register Screen
```
╔════════════════════════════════╗
║   👤 Person Add Icon           ║
║                                ║
║   Create Account               ║
║   Join the conversation        ║
║                                ║
║   ┌────────┐  ┌────────┐      ║
║   │First   │  │Last    │      ║
║   │Name    │  │Name    │      ║
║   └────────┘  └────────┘      ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 📧 Email             │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 💼 Role ▼            │    ║
║   │ (User/Admin/Mod)     │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 🔒 Password 👁        │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │ 🔒 Confirm Password  │    ║
║   └──────────────────────┘    ║
║                                ║
║   ┌──────────────────────┐    ║
║   │     REGISTER         │    ║
║   └──────────────────────┘    ║
║                                ║
║   Already have an account?     ║
║   [Login]                      ║
╚════════════════════════════════╝
```
**Features**: Multi-field form, role dropdown, password confirmation

---

### 4. 🏠 Message Boards Home (with Drawer)
```
╔════════════════════════════════╗
║ ≡  Message Boards              ║
╠════════════════════════════════╣
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 💬 General Discussion   │  ║
║  │ Talk about anything     │→ ║
║  └─────────────────────────┘  ║
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 💻 Technology           │  ║
║  │ Discuss latest tech     │→ ║
║  └─────────────────────────┘  ║
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 🏀 Sports               │  ║
║  │ All things sports       │→ ║
║  └─────────────────────────┘  ║
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 🎬 Entertainment        │  ║
║  │ Movies, music, more     │→ ║
║  └─────────────────────────┘  ║
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 🎮 Gaming               │  ║
║  │ Gaming discussions      │→ ║
║  └─────────────────────────┘  ║
║                                ║
║  ┌─────────────────────────┐  ║
║  │ 🍕 Food & Cooking       │  ║
║  │ Share recipes & food    │→ ║
║  └─────────────────────────┘  ║
╚════════════════════════════════╝

NAVIGATION DRAWER (when ≡ tapped):
┌──────────────────────┐
│   ┌────────────┐     │
│   │     U      │     │  (Avatar)
│   └────────────┘     │
│   User Name          │
│   user@email.com     │
├──────────────────────┤
│ 📋 Message Boards    │
│ 👤 Profile           │
│ ⚙️ Settings          │
└──────────────────────┘
```
**Features**: 6 themed boards, custom icons, drawer menu

---

### 5. 💬 Chat Screen
```
╔════════════════════════════════╗
║ ← General Discussion           ║
╠════════════════════════════════╣
║                                ║
║  ┌──────────────────┐         ║
║  │ John Doe • 2:30 PM│         ║
║  │ Hello everyone!   │         ║
║  └──────────────────┘         ║
║                                ║
║         ┌──────────────────┐  ║
║         │ You • 2:31 PM    │  ║
║         │ Hi there!        │  ║
║         └──────────────────┘  ║
║                                ║
║  ┌──────────────────┐         ║
║  │ Jane • 2:32 PM   │         ║
║  │ How's everyone?  │         ║
║  └──────────────────┘         ║
║                                ║
║                                ║
╠════════════════════════════════╣
║ ┌────────────────────┐  [📤]  ║
║ │ Type a message...  │        ║
║ └────────────────────┘        ║
╚════════════════════════════════╝
```
**Features**: Real-time messages, timestamps, user colors, send button

---

### 6. 👤 Profile Screen
```
╔════════════════════════════════╗
║ ← Profile                  ✏️  ║
╠════════════════════════════════╣
║                                ║
║         ┌─────────┐            ║
║         │    U    │            ║
║         └─────────┘            ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ Email                    │ ║
║  │ user@example.com         │ ║
║  └──────────────────────────┘ ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 👤 First Name            │ ║
║  │ John                     │ ║
║  └──────────────────────────┘ ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 👤 Last Name             │ ║
║  │ Doe                      │ ║
║  └──────────────────────────┘ ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 💼 Role ▼                │ ║
║  │ User                     │ ║
║  └──────────────────────────┘ ║
║                                ║
║  (Edit mode shows Save/Cancel) ║
╚════════════════════════════════╝
```
**Features**: View/edit toggle, profile updates, avatar

---

### 7. ⚙️ Settings Screen
```
╔════════════════════════════════╗
║ ← Settings                     ║
╠════════════════════════════════╣
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 🎂 Date of Birth         │ ║
║  │ Not set             [✏️] │ ║
║  └──────────────────────────┘ ║
║                                ║
║  Account                       ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 📧 Change Email       → │ ║
║  └──────────────────────────┘ ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │ 🔒 Change Password    → │ ║
║  └──────────────────────────┘ ║
║                                ║
║  ┌──────────────────────────┐ ║
║  │     🚪 LOGOUT            │ ║
║  └──────────────────────────┘ ║
╚════════════════════════════════╝
```
**Features**: Personal info, account management, logout

---

## 🎨 Color Scheme

**Primary Colors:**
- Deep Purple: `#512DA8` (main theme)
- Purple Gradient: `#512DA8` → `#9575CD` → `#CE93D8`
- White: `#FFFFFF` (cards, text)
- Grey: Various shades for secondary text

**Board Colors:**
- 🔵 Blue - General Discussion
- 🟣 Purple - Technology
- 🟠 Orange - Sports
- 🔴 Red - Entertainment
- 🟢 Green - Gaming
- 🟡 Amber - Food & Cooking

## 📊 Data Flow

```
User Actions → Firebase Auth → Authentication State
                                     ↓
                            User Logged In/Out
                                     ↓
                              Update UI State

User Registration → Firebase Auth (create user)
                         ↓
                  Cloud Firestore (store profile)
                         ↓
                  Navigate to Home

Send Message → Cloud Firestore (add message)
                    ↓
              Real-time Stream Update
                    ↓
              All Users See New Message

Edit Profile → Cloud Firestore (update user doc)
                    ↓
              Profile Updated Everywhere
```

## 🔄 Real-time Features

**Messages**: Stream-based updates using Firestore snapshots
- New messages appear instantly
- No page refresh needed
- Automatic scroll to latest

**Authentication State**: Firebase Auth state listener
- Auto-redirect on login/logout
- Persistent sessions
- Secure token management

## 🎯 Key User Interactions

1. **Tap Message Board** → Opens chat room
2. **Tap ≡ Menu** → Opens drawer
3. **Tap Profile in Drawer** → Profile screen
4. **Tap Settings in Drawer** → Settings screen
5. **Tap Edit (✏️)** → Enable profile editing
6. **Tap Send (📤)** → Send message
7. **Tap Date Field** → Open date picker
8. **Tap Logout** → Sign out and return to login

---

**This visual guide helps you understand the complete user journey through the Chatboards app!** 🚀
