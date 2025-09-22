# 📱 Flutter Notification App

A comprehensive Flutter app demonstrating local notifications with multiple scheduling options.

## ✨ Features

- **Immediate Notifications** - Show notifications instantly
- **Delayed Notifications** - Schedule notifications after 1 minute
- **Absolute Time Notifications** - Schedule notifications for specific times
- **Time Picker Interface** - User-friendly time selection with visual feedback
- **Cancel All Notifications** - Remove all scheduled notifications
- **Cross-platform Support** - Works on Android, iOS, and other platforms

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Android Studio / VS Code
- Android device/emulator or iOS simulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd notification
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📋 App Structure

```
lib/
├── main.dart                 # Main app entry point and UI
└── notification_service.dart # Notification service implementation
```

### Key Components

- **MyApp** - Root widget with Material Design theme
- **MyHomePage** - Main screen with notification controls
- **NotificationService** - Singleton service for managing notifications

## 🔧 Configuration

### Android Permissions

The app automatically requests the following permissions:
- `POST_NOTIFICATIONS` - For displaying notifications
- `USE_EXACT_ALARM` - For precise timing
- `SCHEDULE_EXACT_ALARM` - For scheduling notifications
- `VIBRATE` - For notification vibration
- `WAKE_LOCK` - For wake-up functionality
- `RECEIVE_BOOT_COMPLETED` - For notifications after device restart

### iOS Permissions

iOS permissions are handled programmatically through the notification service.

## 📱 How to Use

1. **Immediate Notification**
   - Tap the green "Show Immediate Notification" button
   - Notification appears instantly

2. **Delayed Notification**
   - Tap the orange "Show Notification After 1 Minute" button
   - Notification will appear after exactly 1 minute

3. **Absolute Time Notification**
   - Use the time picker to select your desired time
   - Tap "Schedule for This Time" button
   - Notification will appear at the specified time (today or tomorrow)

4. **Cancel All Notifications**
   - Tap the red "Cancel All Notifications" button
   - All scheduled notifications will be removed

## 🛠️ Technical Details

### Dependencies

- `flutter_local_notifications: ^17.2.2` - Local notification functionality
- `timezone: ^0.9.4` - Timezone support for scheduling

### Notification Channels (Android)

The app creates separate channels for different notification types:
- **Immediate Channel** - For instant notifications
- **Delayed Channel** - For scheduled notifications
- **Custom Channel** - For custom time notifications
- **Absolute Time Channel** - For specific time notifications

### Timezone Handling

The app uses the `timezone` package to ensure accurate scheduling across different timezones and handles daylight saving time changes.

## 🐛 Troubleshooting

### Common Issues

1. **Notifications not appearing**
   - Check if notification permissions are granted
   - Ensure the app is not in battery optimization mode
   - For Android 13+, manually grant POST_NOTIFICATIONS permission

2. **Scheduled notifications not working**
   - Check if exact alarm permissions are granted
   - Ensure device is not in deep sleep mode
   - Test with shorter delays first

3. **Time picker not working**
   - Ensure the app has proper permissions
   - Check if the selected time is valid

### Testing

Run the app and test each notification type:
1. Test immediate notifications first
2. Test delayed notifications with shorter delays
3. Test absolute time notifications
4. Verify cancel functionality works

## 📄 License

This project is for educational purposes and demonstrates Flutter notification implementation.

## 🤝 Contributing

Feel free to fork this project and submit pull requests for improvements!

## 📚 Resources

- [Flutter Local Notifications Documentation](https://pub.dev/packages/flutter_local_notifications)
- [Flutter Notification Best Practices](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
- [Android Notification Guidelines](https://developer.android.com/guide/topics/ui/notifiers/notifications)
