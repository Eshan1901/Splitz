# 🚀 SplitSmart Quick Start Guide

## 5-Minute Setup

### 1. Prerequisites Check
```bash
# Check Flutter installation
flutter --version

# Should output: Flutter 3.10.0 or higher
```

### 2. Get Dependencies
```bash
cd splitz
flutter pub get
```

### 3. Run the App
```bash
# On all connected devices/emulators
flutter run

# On specific device
flutter run -d <device_id>

# Release build (faster)
flutter run --release
```

## First Test

### 1. Create a Group
- Tap **"New Group"** FAB
- Enter name: "Test Trip"
- Add members: "Alice", "Bob", "Charlie"
- Tap **"Create"**

### 2. Add an Expense
- From group card, tap on the group
- Tap **"Add Expense"**
- Fill form:
  - Description: "Hotel"
  - Amount: "3000"
  - Category: "🏨 Accommodation"
  - Paid By: "Alice"
  - Split Among: All (default)
- Tap **"Add Expense"**

### 3. View Settlement
- Tap the **Info** button (ℹ️) in app bar
- View "Individual Balances" (green/amber cards)
- View "Simplified Transactions" (settlement plan)

### 4. Add Another Expense
- Go back to group
- Tap "Add Expense"
- Description: "Dinner"
- Amount: "1500"
- Paid By: "Bob"
- Split Among: Alice, Bob, Charlie
- Tap "Add Expense"

### 5. View Updated Settlement
- Tap Info button again
- See updated balances
- Minimum transactions calculated

## 📁 Key Files to Understand

### Start Here
1. **`lib/main.dart`** - See app initialization
2. **`lib/theme/app_theme.dart`** - Understand the design system
3. **`lib/screens/home_screen.dart`** - Main entry UI

### Core Logic
4. **`lib/services/settlement_service.dart`** - The algorithm
5. **`lib/services/storage_service.dart`** - Data persistence
6. **`lib/providers/group_provider.dart`** - State management

### Models
7. **`lib/models/user.dart`** - User data structure
8. **`lib/models/expense.dart`** - Expense with categories
9. **`lib/models/balance.dart`** - Balance calculations

### UI Screens
10. **`lib/screens/group_detail_screen.dart`** - Group view
11. **`lib/screens/add_expense_screen.dart`** - Add expense form
12. **`lib/screens/summary_screen.dart`** - Settlement view

## 🎮 Testing Workflows

### Workflow 1: Simple Equal Split
```
Group: "Friends"
Members: Alice, Bob, Charlie

Expense 1: Alice pays ₹600 (split 3)
  → Alice: 0, Bob: -200, Charlie: -200
Settlement: Bob→Alice ₹200, Charlie→Alice ₹200
```

### Workflow 2: Multiple Payers
```
Group: "Trip"
Members: A, B, C, D

Expense 1: A pays ₹800 (split A,B,C) = ₹267 each
Expense 2: B pays ₹600 (split A,B,C) = ₹200 each
Expense 3: C pays ₹400 (split A,B,D) = ₹100 each

Settlement: 2-3 optimized transactions
```

### Workflow 3: Complex Scenario
```
Group: "Split Expense"
Multiple expenses with different categories
Multiple split configurations
View optimized settlement
```

## 🔍 Debugging Tips

### Check Stored Data
```bash
flutter shell
dart:flutter> 
# Access SharedPreferences
shared_preferences_android.SharedPreferences
```

### View Logs
```bash
# In another terminal
flutter logs
```

### Hot Reload
Press `r` in terminal after changes:
```
Hot reload: Updates UI instantly
Hot restart: Rebuilds entire app
```

### Common Issues

**Q: "No devices found"**
A: Run `flutter devices` to see available options

**Q: App crashes on startup**
A: Run `flutter pub get` to ensure all packages installed

**Q: Data not saving**
A: Check `StorageService.init()` is called in main()

**Q: Animations too slow**
A: Run `flutter run --release` for optimized build

## 📊 Testing Settlement Algorithm

### Test Case 1
```
Setup: 2 people, A pays B's share
Data:
  Expense: A pays 100, split(A, B)
  A: +50, B: -50
Expected: B pays A: 50 ✓
```

### Test Case 2
```
Setup: 3 people, multiple transactions
Data:
  Expense 1: A pays 600, split(A, B, C) = 200 each
  Expense 2: B pays 600, split(A, B, C) = 200 each
  Expense 3: C pays 600, split(A, B, C) = 200 each
Expected: All settled ✓
```

### Test Case 3
```
Setup: Complex scenario
Data:
  Expense 1: A pays 300 for (A, B)
  Expense 2: B pays 400 for (B, C)
  Expense 3: C pays 200 for (A, C)
Expected: Optimized settlements
```

## 🎨 UI Testing

### Visual Inspection Points
- [ ] Colors match theme (Indigo primary, Purple secondary)
- [ ] Buttons have proper touch targets (48px)
- [ ] Cards have shadows and borders
- [ ] Avatars are circular with initials
- [ ] Icons are visible and appropriately sized
- [ ] Text is readable with proper hierarchy

### Animation Points
- [ ] Page transitions are smooth
- [ ] Button presses give feedback
- [ ] Dismissible animations work
- [ ] Loading spinner visible during operations
- [ ] No janky animations

## 📝 Code Quality Checks

### Before Deployment
```bash
# Analyze code
flutter analyze

# Format code
dart format lib/

# Run tests (if added)
flutter test
```

## 🌐 Build for Deployment

### Android
```bash
flutter build apk --release
# Output: build/app/release/app-release.apk

# Or AAB for Play Store
flutter build appbundle --release
# Output: build/app/release/app-release.aab
```

### iOS
```bash
flutter build ios --release
# Then open in Xcode for final configuration
```

## 📱 Device Testing

### Real Device
```bash
# Connect phone via USB
# Enable developer mode
flutter run -d <device_id>
```

### Emulator
```bash
# Start emulator
emulator -avd <emulator_name>

# Or use Android Studio to manage devices

# Then run
flutter run
```

## 💡 Pro Tips

1. **Fast Development**: Use hot reload (press `r`)
2. **Test on Real Device**: Emulators don't always reflect real performance
3. **Check Logs Often**: `flutter logs` shows crucial info
4. **Use Release Build**: For performance testing
5. **Test Offline**: App works completely offline (no backend)

## 🎯 Next Steps After Setup

1. ✅ Run the app successfully
2. ✅ Test creating groups
3. ✅ Add expenses and verify calculations
4. ✅ Check settlement algorithms
5. ✅ Review code architecture
6. ✅ Plan customizations/enhancements

## 📚 Documentation References

- **Full Architecture**: See `ARCHITECTURE.md`
- **Project Structure**: See `README.md`
- **Flutter Docs**: https://flutter.dev/docs
- **Riverpod**: https://riverpod.dev/
- **Material 3**: https://m3.material.io/

## ✅ Verification Checklist

- [ ] App launches without errors
- [ ] Can create groups
- [ ] Can add members
- [ ] Can add expenses
- [ ] Balance calculations are correct
- [ ] Settlement algorithm works
- [ ] UI looks polished
- [ ] Data persists after restart
- [ ] Animations are smooth
- [ ] Delete functionality works

## 🎓 Learning Resources

For understanding the codebase:

1. **State Management**: Check `providers/` folder
2. **Business Logic**: Check `services/` folder
3. **UI Components**: Check `widgets/` folder
4. **Data Models**: Check `models/` folder
5. **Screens**: Check `screens/` folder

Each folder has clear, well-commented code.

---

**Happy Coding! 🚀**

If you face any issues, check the full documentation in ARCHITECTURE.md or README.md.
