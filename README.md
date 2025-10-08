# SoleMate 🧦

A delightful Flutter app that helps you track and reunite your lost socks! Turn laundry frustration into a small daily joy with this fun, offline-first, zero-login app.

## ✨ Features

### 🧺 Add Sock
- Floating Action Button ➕ to add a new sock
- Capture photo via camera or choose from gallery
- Enter sock name (e.g., "Blue Dots") and optional emoji tag (🔵🧦)
- Save locally via Hive database

### 💞 Sock Pair Status
- Each sock can be marked as either:
  - **Missing ❌** (can't find the pair)
  - **Paired ✅** (reunited or matched)
- One-tap toggle on each sock card
- Playful animations when status changes

### 🧦 Sock Gallery
- Main screen shows a grid of sock cards (photo + name + status icon)
- Filter bar at top: All | Missing | Paired
- Tap a card → open details page with photo, notes, date added, and status toggle

### 🔔 Laundry Reminder
- Local notifications only
- Default: Weekly "Laundry Day" reminder ("👕 Time to find your SoleMate!")
- Custom schedule settings (daily/weekly toggle)

### 🏆 Gamification
- Tracks "Sock Reunions" count
- Shows milestone animations and messages:
  - "Sock Hero! 🦸 You've reunited 5 pairs!"
  - "Laundry Zen Achieved 🧘"
- Achievement system with progress tracking

### 💾 Offline-First Architecture
- No internet or account needed
- Data stored locally in Hive boxes
- App fully functional offline
- Ready for future Firebase sync expansion

## 🎨 Design

### Color Palette
- **Background**: `#F9F6F2` - Warm off-white linen tone
- **Primary**: `#A7C7E7` - Calm pastel blue
- **Secondary**: `#F8AFA6` - Soft coral pink
- **Accent**: `#F7D488` - Light gold for buttons
- **Text**: `#333333` - Warm dark gray

### Typography
- **Font**: Poppins (headings) & Nunito (body text)
- Rounded and friendly design
- Emoji-friendly interface

### Animations
- Subtle transitions using Flutter's built-in animations
- Sock cards bounce when status changes
- Confetti animations for milestones
- Smooth micro-interactions throughout

## 🛠️ Tech Stack

- **Framework**: Flutter 3+
- **State Management**: Riverpod
- **Local Storage**: Hive (lightweight NoSQL)
- **Notifications**: flutter_local_notifications
- **Image Handling**: image_picker
- **Animations**: Flutter's AnimatedContainer, Hero, and Lottie
- **Audio**: audioplayers (for celebration sounds)
- **Fonts**: Google Fonts (Poppins & Nunito)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.10.0 or higher
- Dart SDK 3.9.2 or higher

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd SoleMate
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters:
```bash
flutter packages pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

## 📱 Screens

### Home Screen
- Statistics overview (Total, Paired, Missing, Reunions)
- Filter bar (All, Missing, Paired)
- Grid of sock cards
- Floating Action Button to add new socks

### Add Sock Screen
- Photo capture/selection
- Name input with validation
- Emoji picker with popular options
- Optional notes field

### Sock Detail Screen
- Large circular sock photo
- Status toggle with animations
- Detailed information (date added, reunion count, notes)
- Delete functionality

### Reminders Screen
- Notification settings toggle
- Frequency selection (Daily, 3 Days, Weekly)
- Current statistics
- Test notification button
- Tips for better sock management

### Achievements Screen
- Overall statistics with visual indicators
- Achievement list with progress tracking
- Milestone celebrations
- Motivation for continued use

## 🎯 Performance Goals

- Launch time: <2 seconds
- Smooth scroll up to 200 socks
- No lag when toggling or filtering
- Lightweight app size (<25MB target)

## 🔮 Future Expansion Ideas

- Firebase sync for cloud backups
- "Lost Item Tracker" category beyond socks
- Optional "Share reunion" feature (social virality)
- Theme customization (dark/light modes)
- Export/import functionality
- Sock pairing suggestions based on patterns
- Laundry schedule integration

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Support

If you have any questions or need help, please open an issue on the repository.

---

Made with ❤️ and lots of 🧦