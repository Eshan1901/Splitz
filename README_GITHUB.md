# 💰 SplitSmart - Expense Splitter App

<div align="center">

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-green?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-yellow)](#license)
[![Platform](https://img.shields.io/badge/Platform-Android%20|%20iOS-lightgrey)](#-platform-support)

A modern, feature-rich Flutter application for splitting expenses among friends, roommates, and travel companions. Built with **Material 3 design**, **smooth animations**, and an **optimized settlement algorithm**.

[Features](#-features) • [Getting Started](#-getting-started) • [Architecture](#-architecture) • [Demo](#-demo)

</div>

---

## ✨ Features

### 💎 Core Functionality
- **Create Groups** - Organize expenses by context (Trip, Friends, Roommates, etc.)
- **Track Expenses** - Record who paid and who benefited from each expense
- **Auto-Calculate Balances** - Know exactly who owes whom in real-time
- **Smart Settlement Algorithm** - Minimize transactions using optimized algorithms
- **Multiple Categories** - Food, Travel, Accommodation, Entertainment, Utilities, Shopping, Other
- **Real-time Updates** - Instant balance calculations and UI refresh

### 🎨 UI/UX Features
- **Material 3 Design** - Modern, clean, and contemporary interface
- **Dark Theme** - Eye-friendly dark mode optimized for readability
- **Smooth Animations** - Fluid transitions and interactive elements
- **Responsive Layout** - Seamlessly works on all screen sizes
- **Pull-to-Refresh** - Manual refresh for groups and expenses
- **Hover Effects** - Interactive feedback on desktop/web
- **Empty States** - Helpful prompts with animations

### 💾 Data Management
- **Local Persistence** - All data stored locally on device (using shared_preferences)
- **Automatic Save** - No cloud sync, full privacy
- **Member Avatars** - Visual identification of group members
- **Expense History** - Complete audit trail of transactions

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK**: >=3.10.0 ([Get Flutter](https://flutter.dev/docs/get-started/install))
- **Dart SDK**: >=3.0.0 (included with Flutter)
- **Device/Emulator**: Physical device or simulator (iOS/Android)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/splitsmart.git
cd splitsmart
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

**For specific device:**
```bash
flutter devices              # List available devices
flutter run -d <device_id>  # Run on specific device
```

### ⚡ Quick Start

```bash
# Get Flutter and Dart (one-time setup)
flutter doctor

# Navigate to project
cd splitsmart

# Fetch dependencies
flutter pub get

# Run on available device
flutter run
```

---

## 📖 Usage

### Creating a Group
1. Tap the **"New Group"** button on the home screen
2. Enter group name (e.g., "Trip to Bali")
3. Add members by typing their names and pressing add
4. Tap **"Create Group"** to save

### Adding Expenses
1. Open a group by tapping on it
2. Tap **"Add Expense"** button
3. Fill in the details:
   - **Description**: What the expense was for
   - **Amount**: Total amount paid
   - **Paid By**: Who paid the money
   - **Split Among**: Who benefited from this expense
   - **Category**: Type of expense
4. Tap **"Save"** to record

### Viewing Settlements
1. Open a group
2. Tap the **"Settle"** or **"Summary"** button
3. See who owes whom
4. View recommended settlement transactions

---

## 🏗️ Project Structure

```
splitsmart/
├── lib/
│   ├── main.dart                         # App entry point
│   ├── models/
│   │   ├── user.dart                     # User model
│   │   ├── group.dart                    # Group model
│   │   ├── expense.dart                  # Expense model
│   │   └── balance.dart                  # Balance model
│   ├── providers/
│   │   ├── group_provider.dart           # Groups state (Riverpod)
│   │   └── expense_provider.dart         # Expenses state (Riverpod)
│   ├── services/
│   │   ├── storage_service.dart          # Local data persistence
│   │   └── settlement_service.dart       # Settlement algorithm
│   ├── screens/
│   │   ├── home_screen.dart              # Groups list
│   │   ├── group_detail_screen.dart      # Group details & expenses
│   │   ├── add_expense_screen.dart       # Add expense form
│   │   ├── summary_screen.dart           # Settlement summary
│   │   └── create_group_dialog.dart      # Create group dialog
│   ├── widgets/
│   │   ├── custom_app_bar.dart           # Themed app bar
│   │   ├── group_card.dart               # Group card component
│   │   ├── expense_item.dart             # Expense list item
│   │   ├── balance_card.dart             # Balance display
│   │   └── member_avatar.dart            # User avatar
│   └── theme/
│       └── app_theme.dart                # Material 3 theme
├── test/
│   └── widget_test.dart                  # Widget tests
├── pubspec.yaml                          # Dependencies
├── analysis_options.yaml                 # Linting rules
└── README.md                             # Documentation
```

---

## 🛠️ Architecture

### State Management
- **Riverpod** - Reactive state management
- **StateNotifier** - Mutable state handling
- **FutureProvider** - Async data loading

### Data Layer
- **SharedPreferences** - Local data persistence
- **JSON Serialization** - Data format for storage

### UI Layer
- **Flutter Widgets** - UI components
- **Material 3** - Design system
- **Custom Animations** - Smooth transitions

### Business Logic
- **Settlement Algorithm** - Optimized transaction calculation
- **Balance Calculation** - Real-time balance updates
- **Category Management** - Expense categorization

**For detailed architecture documentation, see [ARCHITECTURE.md](./ARCHITECTURE.md)**

---

## 🎨 Theme & Design

### Color Palette
- **Primary**: Electric Blue (`#3B82F6`)
- **Secondary**: Teal (`#14B8A6`)
- **Accent**: Cyan (`#22D3EE`)
- **Background**: Deep Dark (`#050810`)
- **Surface**: Dark Blue (`#0A0E1A`)
- **Success**: Green (`#10B981`)
- **Error**: Red (`#FF6B6B`)

### Typography
- **Heading**: 32px, Bold
- **Subheading**: 18px, Semi-bold
- **Body**: 14px, Regular
- **Small**: 12px, Regular

---

## 📦 Dependencies

```yaml
flutter_riverpod: ^2.x          # State management
uuid: ^4.x                      # Unique identifiers
shared_preferences: ^2.x        # Local storage
flutter_test: ^3.x              # Testing
```

**See [pubspec.yaml](./pubspec.yaml) for complete list**

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

---

## 📱 Platform Support

| Platform | Status | Tested |
|----------|--------|--------|
| **Android** | ✅ Supported | Yes |
| **iOS** | ✅ Supported | Yes |
| **Web** | ⚠️ Partial | Limited |
| **macOS** | ⚠️ Partial | Limited |
| **Windows** | ⚠️ Partial | Limited |

---

## 🐛 Troubleshooting

### App won't run
```bash
flutter clean
flutter pub get
flutter run
```

### State not updating
- Ensure you're using Riverpod providers correctly
- Check that state mutator methods are being called
- Review `lib/providers/` for proper state management

### Build errors
```bash
flutter doctor                  # Check dependencies
flutter pub get                 # Update packages
flutter analyze                 # Check for issues
```

### iOS-specific issues
```bash
cd ios
pod install
cd ..
flutter run
```

---

## 📚 Documentation

- **[QUICK_START.md](./QUICK_START.md)** - Quick start guide for developers
- **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Detailed architecture documentation
- **[PROJECT_SUMMARY.md](./PROJECT_SUMMARY.md)** - Project deliverables summary
- **[GETTING_STARTED.md](./GETTING_STARTED.md)** - Detailed setup instructions

---

## 🎯 Key Features Breakdown

### Settlement Algorithm ⚙️
The app uses an optimized algorithm to minimize the number of transactions needed to settle debts:

```
Input: List of who owes whom
Process: Graph-based transaction optimization
Output: Minimal set of settlements needed
```

Example:
- Alice owes Bob $100
- Bob owes Charlie $100
- Result: Alice pays Charlie $100 (1 transaction instead of 2)

### Real-time Balance Updates 🔄
- Expenses auto-calculate remaining balances
- UI updates instantly using Riverpod
- No manual refresh needed

### Persistent Storage 💾
- All data saved locally on device
- No internet required
- Complete privacy maintained

---

## 🔐 Security & Privacy

- ✅ No cloud storage (local only)
- ✅ No user tracking
- ✅ No analytics collection
- ✅ No ads or external integrations
- ✅ Open-source code available for review

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. **Fork the repository**
```bash
git clone https://github.com/yourusername/splitsmart.git
```

2. **Create a feature branch**
```bash
git checkout -b feature/amazing-feature
```

3. **Commit your changes**
```bash
git commit -m 'Add some amazing feature'
```

4. **Push to the branch**
```bash
git push origin feature/amazing-feature
```

5. **Open a Pull Request**

### Code Style
- Follow Dart style guide
- Use `flutter analyze` to check code
- Format with `dart format`
- Comment complex logic

---

## 📋 Roadmap

### v2.0 (Planned)
- [ ] Cloud synchronization
- [ ] Multi-device sync
- [ ] Bill scanning with OCR
- [ ] Payment method integration
- [ ] User authentication
- [ ] Group invitations
- [ ] Photo attachments for expenses

### Future Ideas
- [ ] Currency exchange support
- [ ] Monthly recurring expenses
- [ ] Budget tracking
- [ ] Export to PDF/CSV
- [ ] Dark/Light mode toggle
- [ ] Multi-language support

---

## 📄 License

This project is licensed under the **MIT License** - see [LICENSE](./LICENSE) file for details.

**MIT License** means you can:
- ✅ Use commercially
- ✅ Modify the code
- ✅ Distribute
- ✅ Sublicense

**Conditions:**
- ⚠️ Include license & copyright notice

---

## 🙋 Support & Contact

### Issues & Bug Reports
- Found a bug? [Open an issue](https://github.com/yourusername/splitsmart/issues)
- Have a feature request? [Create a discussion](https://github.com/yourusername/splitsmart/discussions)

### Get Help
- Check [documentation](./GETTING_STARTED.md)
- Review [architecture guide](./ARCHITECTURE.md)
- Search existing [issues](https://github.com/yourusername/splitsmart/issues)

### Connect
- **GitHub**: [@yourusername](https://github.com/yourusername)
- **Email**: your.email@example.com
- **Twitter**: [@yourhandle](https://twitter.com/yourhandle)

---

## 📊 Statistics

```
Total Dart Files:        20+
Lines of Code:           2000+
Main Logic Files:        8
UI Screens:              5
Reusable Widgets:        5
Test Coverage:           Partial
```

---

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework
- **Riverpod** - State management solution
- **Material Design** - Design system
- **Open Source Community** - Inspiration and support

---

## ⭐ Show Your Support

If you found this project helpful, please consider giving it a star! ⭐

```
https://github.com/yourusername/splitsmart
```

---

<div align="center">

**Made with ❤️ by [Your Name]**

[⬆ back to top](#-splitsmart---expense-splitter-app)

</div>
