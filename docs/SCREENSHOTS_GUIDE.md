# 📸 How to Add Screenshots to README

This guide explains how to add screenshots to your GitHub README.

## Step-by-Step Guide

### 1. Create Screenshots Directory
```bash
# Create docs folder if it doesn't exist
mkdir -p docs/screenshots
```

### 2. Capture Screenshots
You can get screenshots in several ways:

#### Option A: Using Flutter DevTools
```bash
# Run your app in debug mode
flutter run

# Open the app and navigate to each screen
# Use your device's screenshot tool (usually Volume Down + Power)
```

#### Option B: Using Android Emulator
- Right-click on emulator → "Take Screenshot"
- Save to your computer

#### Option C: Using iOS Simulator
- Cmd + S to take a screenshot
- Automatically saved to Desktop

#### Option D: Using Physical Device
- Standard screenshot methods for your phone
- Connect via USB and pull screenshots

### 3. Screenshot Naming Convention
Name your screenshots in order:
```
01_home_screen.png
02_empty_state.png
03_group_card.png
04_create_group.png
05_add_members.png
06_group_created.png
07_group_detail.png
08_expenses_list.png
09_add_expense.png
10_expense_form.png
11_select_category.png
12_split_options.png
13_summary_screen.png
14_who_owes_whom.png
15_balance_detail.png
16_dark_theme.png
17_animations.png
18_loading_states.png
```

### 4. Place Screenshots
Move all PNG files to:
```
docs/screenshots/
```

Directory structure:
```
splitsmart/
├── docs/
│   └── screenshots/
│       ├── 01_home_screen.png
│       ├── 02_empty_state.png
│       ├── ...
│       └── 18_loading_states.png
└── README.md
```

### 5. Optional: Create Demo Thumbnail
```
docs/demo_thumbnail.png
```
This is used for the demo video link in README.

### 6. Commit to Git
```bash
git add docs/screenshots/
git commit -m "Add app screenshots to README"
git push origin main
```

### 7. Verify on GitHub
- Go to your GitHub repository
- Check that images display properly in README
- The images should show inline in the screenshots section

---

## Screenshot Tips

### Resolution
- **Recommended**: 1080 × 1920 pixels (9:16 ratio)
- Keep consistent aspect ratio across all screenshots
- Avoid too small/large images

### Quality
- Use PNG format for best quality
- Compress images to reduce file size (optional tools: TinyPNG, ImageOptim)
- Ensure text is readable

### Content
- Show real data, not placeholder text
- Display different features in each screenshot
- Include both success and empty states
- Show transitions/animations if possible

### Cropping (Optional)
- Crop only the screen content (remove status bar if desired)
- Use consistent spacing/framing
- Tools: Preview (Mac), Paint (Windows), or online tools

---

## Markdown Image Syntax

The README uses this format to display images:
```markdown
<img src="docs/screenshots/01_home_screen.png" width="250" alt="Home Screen">
```

- `src`: Path to image file
- `width="250"`: Display width (250px works well)
- `alt`: Alt text for accessibility

Multiple images in a row:
```markdown
<div align="center">
  <img src="docs/screenshots/01_home_screen.png" width="250" alt="Home Screen">
  <img src="docs/screenshots/02_empty_state.png" width="250" alt="Empty State">
  <img src="docs/screenshots/03_group_card.png" width="250" alt="Group Card">
</div>
```

---

## Troubleshooting

### Images not showing on GitHub?
1. Check file paths are relative: `docs/screenshots/image.png`
2. Verify files exist in the docs/screenshots folder
3. Push changes to GitHub
4. Wait a few seconds for cache to clear
5. Hard refresh: Ctrl+Shift+R

### Images show broken link?
- Verify folder structure is correct
- Check image file names match exactly (case-sensitive)
- Ensure files are committed and pushed to GitHub

### File size too large?
- Resize images to 1080x1920px
- Use an image compressor (TinyPNG)
- Convert to WebP format (optional)

---

## What to Screenshot

### Essential Screens
- ✅ Home Screen (main page with groups)
- ✅ Empty State (when no groups exist)
- ✅ Create Group Dialog
- ✅ Group Detail Screen
- ✅ Add Expense Screen
- ✅ Settlement Summary

### Nice to Have
- Empty states with animations
- Loading states
- Different UI variations
- Dark theme showcase
- Error states
- Animation transitions (if possible)

---

## Quick Commands

```bash
# Navigate to project
cd splitsmart

# Create directories
mkdir -p docs/screenshots

# Create sample screenshot (replace paths)
# Take screenshot on your device → save to docs/screenshots/

# Commit changes
git add docs/screenshots/
git commit -m "Add app screenshots"
git push

# View README locally (optional)
# Open README.md in your browser or Markdown viewer
```

---

## Video Demo (Optional)

To add a demo video link:

1. **Record a video** using:
   - Android: Android Studio Screen Recorder
   - iOS: Built-in screen recording
   - Desktop: OBS Studio
   - Video editor: DaVinci Resolve (free)

2. **Upload to YouTube** (unlisted or public)

3. **Update README** video link:
```markdown
[![SplitSmart Demo Video](docs/screenshots/demo_thumbnail.png)](https://youtube.com/watch?v=YOUR-VIDEO-ID)
```

4. **Create thumbnail**:
   - Use a screenshot from your app
   - Add text overlay with app name
   - Recommended size: 1280 × 720px

---

## GitHub Tips

### Relative Paths
- Always use forward slashes: `docs/screenshots/image.png`
- Don't use `C:\Users\...` or absolute paths
- Works from any branch/location

### Branch Considerations
- Screenshots should be on `main` branch
- For PRs, include screenshot references
- Helps reviewers understand changes visually

### README Updates
- Update image count if adding more
- Keep section names consistent
- Match captions with actual screenshots

---

## Examples from Other Projects

Here are some great README examples with screenshots:

- [Flutter Examples](https://github.com/flutter/samples)
- [Splitwise Clone](https://github.com/search?q=splitwise+flutter)
- [Material Design Gallery](https://github.com/material-components/material-components-flutter-gallery)

---

## Support

If you have questions:
1. Check your app locally first
2. Test on different devices
3. Compare with examples above
4. Refer to GitHub's image documentation

---

**Happy screenshotting! 📸**

Next step: Push your README with screenshots to GitHub!
