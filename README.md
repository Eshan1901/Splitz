# 💰 SplitSmart - Expense Splitter App

<div align="center">

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-green?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-yellow)](#license)
[![Platform](https://img.shields.io/badge/Platform-Android%20|%20iOS-lightgrey)](#-platform-support)

A modern, feature-rich Flutter application for splitting expenses among friends, roommates, and travel companions. Built with **Material 3 design**, **smooth animations**, and an **optimized settlement algorithm**.

[Features](#-features) • [Screenshots](#-screenshots) • [Getting Started](#-getting-started) • [Demo Video](#-demo-video)

</div>

---

## 🎬 Screenshots

### 📱 Home Screen & Creating Groups
<div align="center">
  <img src="docs/screenshots/01_home_screen.jpeg" width="250" alt="Home Screen">
  <img src="docs/screenshots/02_create_group.jpeg" width="250" alt="Create Group">
  <img src="docs/screenshots/03_group_detail.jpeg" width="250" alt="Group Detail">
</div>

**✨ Key Features Shown:**
- **01**: Organized list of all groups with real-time balances
- **02**: Interactive group creation with member management
- **03**: Group details showing member balances and expenses

> 📸 **Want more screenshots?** Follow [this guide](./docs/SCREENSHOTS_GUIDE.md) to add more screenshots from your app!

---

## ✨ Features

### 💎 Core Functionality
- **✅ Create Groups** - Organize expenses by context (Trip, Friends, Roommates, etc.)
- **✅ Track Expenses** - Record who paid and who benefited from each expense
- **✅ Auto-Calculate Balances** - Know exactly who owes whom in real-time
- **✅ Smart Settlement** - Minimize transactions using optimized algorithms
- **✅ Expense Categories** - Food, Travel, Accommodation, Entertainment, Utilities, Shopping, Other
- **✅ Real-time Updates** - Instant balance calculations and UI refresh
- **✅ Pull-to-Refresh** - Manually sync your data

### 🎨 UI/UX Excellence
- **Material 3 Design** - Modern, clean, contemporary interface
- **Dark Theme** - Eye-friendly dark mode (default)
- **Smooth Animations** - Fluid transitions and interactions
- **Responsive Layout** - Works perfectly on all screen sizes
- **Hover Effects** - Interactive feedback on desktop
- **Empty States** - Helpful animations when no data exists
- **Member Avatars** - Visual identification with colored initials

### 💾 Data & Privacy
- **Local Storage Only** - All data stays on your device
- **No Cloud Sync** - Complete privacy, no tracking
- **Automatic Save** - Changes saved instantly
- **Complete History** - Full expense audit trail
- **No Ads** - Ad-free experience

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK**: >=3.10.0 ([Download](https://flutter.dev/docs/get-started/install))
- **Dart SDK**: >=3.0.0 (included with Flutter)
- **Device**: Physical device or emulator (iOS/Android)

### Quick Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/splitsmart.git
cd splitsmart
```

2. **Get dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

4. **Or run on specific device**
```bash
flutter devices                    # List available devices
flutter run -d <device_id>         # Run on specific device
```

### ⚡ 30-Second Setup
```bash
# 1. Install Flutter (first time only)
# Follow: https://flutter.dev/docs/get-started/install

# 2. Clone and navigate
git clone https://github.com/yourusername/splitsmart.git
cd splitsmart

# 3. Run!
flutter pub get && flutter run
```

---

## 📖 How to Use

### Step 1️⃣ Create a Group
1. Tap **"New Group"** button (bottom right)
2. Enter a name (e.g., "Bangkok Trip")
3. Add member names
4. Tap **"Create Group"**

### Step 2️⃣ Add Expenses
1. Open your group
2. Tap **"Add Expense"** button
3. Enter expense details:
   - What it's for (description)
   - How much (amount)
   - Who paid?
   - Who benefited?
   - What category?
4. Save!

### Step 3️⃣ View Settlements
1. Tap **"Summary"** in your group
2. See who owes whom
3. Check the minimized transactions
4. Settle up!

---

## 🏗️ Architecture & Structure

```
splitsmart/
├── docs/
│   ├── screenshots/                      # App screenshots (add yours here)
│   │   ├── 01_home_screen.png
│   │   ├── 02_empty_state.png
│   │   ├── ...
│   │   └── 18_loading_states.png
│   └── demo_thumbnail.png                # Demo video thumbnail
│
├── lib/
│   ├── main.dart                         # App entry point & initialization
│   │
│   ├── models/                           # Data structures
│   │   ├── user.dart                     # User data model
│   │   ├── group.dart                    # Group data model
│   │   ├── expense.dart                  # Expense with categories
│   │   └── balance.dart                  # Balance & Settlement
│   │
│   ├── providers/                        # State Management (Riverpod)
│   │   ├── group_provider.dart           # Groups state & operations
│   │   └── expense_provider.dart         # Expenses state & operations
│   │
│   ├── services/                         # Business Logic
│   │   ├── storage_service.dart          # Local persistence (SharedPreferences)
│   │   └── settlement_service.dart       # Settlement algorithm & calculations
│   │
│   ├── screens/                          # Full Screens
│   │   ├── home_screen.dart              # Groups list (home)
│   │   ├── group_detail_screen.dart      # Group details & expenses
│   │   ├── add_expense_screen.dart       # Add expense form
│   │   ├── summary_screen.dart           # Settlement summary
│   │   └── create_group_dialog.dart      # Create group dialog
│   │
│   ├── widgets/                          # Reusable Components
│   │   ├── custom_app_bar.dart           # Themed app bar
│   │   ├── group_card.dart               # Group card (with animations)
│   │   ├── expense_item.dart             # Expense list item
│   │   ├── balance_card.dart             # Balance display
│   │   └── member_avatar.dart            # User avatar
│   │
│   └── theme/
│       └── app_theme.dart                # Material 3 theme (dark mode)
│
├── test/
│   └── widget_test.dart                  # Widget tests
│
├── pubspec.yaml                          # Dependencies & project config
├── analysis_options.yaml                 # Dart analysis rules
├── README.md                             # This file
├── ARCHITECTURE.md                       # Detailed architecture
├── LICENSE                               # MIT License
└── .gitignore
```

---

## 🎨 Design System

### Color Palette
| Color | Hex Code | Usage |
|-------|----------|-------|
| **Primary Blue** | `#3B82F6` | Buttons, Primary Actions |
| **Secondary Teal** | `#14B8A6` | Accents, Links |
| **Accent Cyan** | `#22D3EE` | Highlights |
| **Background** | `#050810` | App Background (very dark) |
| **Surface** | `#0A0E1A` | Cards, Surfaces |
| **Success Green** | `#10B981` | Money Owed to You |
| **Error Red** | `#FF6B6B` | Money You Owe |

### Typography
- **Display Large**: 32px, Bold (page titles)
- **Heading**: 20px, Semi-bold (section headers)
- **Body**: 14px, Regular (main text)
- **Small**: 12px, Regular (captions)

---

## 💻 Tech Stack

| Technology | Purpose | Version |
|-----------|---------|---------|
| **Flutter** | UI Framework | 3.10+ |
| **Dart** | Language | 3.0+ |
| **Riverpod** | State Management | 2.5+ |
| **SharedPreferences** | Data Storage | 2.2+ |
| **Material 3** | Design System | Latest |

---

## 📦 Dependencies

```yaml
# State Management
flutter_riverpod: ^2.5.0

# Utilities
uuid: ^4.0.0                    # Generate unique IDs
intl: ^0.19.0                   # Internationalization

# Storage
shared_preferences: ^2.2.0      # Local data persistence

# Testing
flutter_test:
  sdk: flutter
```

**Check [pubspec.yaml](./pubspec.yaml) for complete list**

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage report
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart

# Generate coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| **Android** | ✅ Full | SDK 21+ |
| **iOS** | ✅ Full | iOS 12+ |
| **Web** | ⚠️ Partial | Limited testing |
| **macOS** | ⚠️ Partial | Limited testing |
| **Windows** | ⚠️ Partial | Limited testing |

---

## ⚙️ How the Algorithm Works

### Smart Settlement Algorithm
Minimizes the number of transactions needed to settle all debts:

```
Example Group: Alice, Bob, Charlie
Expenses:
  - Alice paid $300 for hotel (split 3 ways) → Alice: +$100, Bob: -$100, Charlie: -$100
  - Bob paid $120 for dinner (split 3 ways) → Bob: +$40, Alice: -$40, Charlie: -$40

Balances:
  - Alice: +$60 (owed)
  - Bob: -$60 (owes)
  - Charlie: -$140 (owes)

Optimized Settlement:
  1. Bob pays Alice: $60
  2. Charlie pays Alice: $140
  (Total: 2 transactions)
```

### Real-Time Balance Updates
Balances update instantly when you:
- Add a new expense
- Delete an expense
- Modify expense details
- Add/remove members

---

## 🔒 Security & Privacy

- ✅ **No Cloud Storage** - Data stored locally only
- ✅ **No Analytics** - No tracking or telemetry
- ✅ **No Ads** - Ad-free, no advertisements
- ✅ **No Account Required** - No login needed
- ✅ **Open Source** - Code is transparent
- ✅ **Offline First** - Works without internet

---

## 🐛 Troubleshooting

### App won't run?
```bash
# Clean everything
flutter clean

# Get dependencies
flutter pub get

# Try again
flutter run
```

### State not updating?
- Check that you're watching the right provider
- Verify state mutators are being called
- Review console for errors

### Build errors?
```bash
flutter doctor                 # Check dependencies
flutter pub upgrade            # Update packages
flutter analyze                # Check code quality
```

### iOS issues?
```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
flutter run
```

---

## 📚 Documentation

- **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Detailed technical architecture
- **[QUICK_START.md](./QUICK_START.md)** - Quick start guide for developers
- **[GETTING_STARTED.md](./GETTING_STARTED.md)** - Comprehensive setup guide

---

## 🤝 Contributing

We love contributions! Here's how to help:

1. **Fork the repo**
```bash
git clone https://github.com/yourusername/splitsmart.git
```

2. **Create a feature branch**
```bash
git checkout -b feature/amazing-feature
```

3. **Make your changes**
```bash
# Edit, test, verify
flutter test
flutter analyze
```

4. **Commit your work**
```bash
git commit -m "Add some amazing feature"
```

5. **Push to your branch**
```bash
git push origin feature/amazing-feature
```

6. **Open a Pull Request** 🎉

### Code Style
- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Run `dart format` before committing
- Use `flutter analyze` to check code
- Add comments for complex logic

---

## 📋 Roadmap

### Current Version (v1.0) ✅
- ✅ Create & manage groups
- ✅ Add & track expenses
- ✅ Calculate balances
- ✅ Smart settlement algorithm
- ✅ Local data persistence
- ✅ Dark theme
- ✅ Smooth animations

### Planned (v2.0) 🚧
- [ ] Cloud sync
- [ ] Multi-device sync
- [ ] Bill scanning (OCR)
- [ ] Payment integration
- [ ] Group invitations
- [ ] Photo attachments

### Future Ideas 💡
- [ ] Currency exchange
- [ ] Recurring expenses
- [ ] Budget tracking
- [ ] Export to PDF/CSV
- [ ] Multi-language
- [ ] Voice input
- [ ] Push notifications

---

## 📊 Statistics

```
Total Dart Files:        20+
Lines of Code:           2000+
Functions/Methods:       150+
Reusable Widgets:        5
UI Screens:              5
Test Coverage:           Growing
APK Size:                ~50MB
```

---

## 📄 License

This project is licensed under the **MIT License**. See [LICENSE](./LICENSE) file.

**You can:**
- ✅ Use commercially
- ✅ Modify code
- ✅ Distribute
- ✅ Use privately

**You must:**
- ⚠️ Include license notice

---

## 🙋 Support

### Have Questions?
- 📖 Check [Documentation](./GETTING_STARTED.md)
- 🏗️ Review [Architecture](./ARCHITECTURE.md)
- 🔍 Search [Issues](https://github.com/yourusername/splitsmart/issues)

### Found a Bug? 🐛
[Open an Issue](https://github.com/yourusername/splitsmart/issues) with:
- Screenshots
- Steps to reproduce
- Device info (Android/iOS version)

### Feature Request? 💡
[Start a Discussion](https://github.com/yourusername/splitsmart/discussions)

### Connect
- **GitHub**: [@yourusername](https://github.com/yourusername)
- **Email**: your.email@example.com
- **Twitter**: [@yourhandle](https://twitter.com)

---

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework ❤️
- **Riverpod Contributors** - State management
- **Material Design** - Beautiful design system
- **Community** - Support and inspiration

---

## ⭐ Support This Project

If SplitSmart helped you, please:
- 🌟 Give it a star on GitHub
- 📢 Share with friends
- 🐛 Report bugs
- 💡 Suggest features
- 🤝 Contribute code

**GitHub**: [splitsmart](https://github.com/yourusername/splitsmart)

---

<div align="center">

**Made with ❤️ using Flutter**

v1.0.0 | MIT License | [Report Bug](https://github.com/yourusername/splitsmart/issues) | [Request Feature](https://github.com/yourusername/splitsmart/discussions)

[⬆️ Back to Top](#-splitsmart---expense-splitter-app)

</div>
