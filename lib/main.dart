import 'package:flutter/material.dart';
import 'notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Notifications Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Local Notifications'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final NotificationService _notificationService = NotificationService();
  TimeOfDay _selectedTime = TimeOfDay.now(); // For absolute time scheduling

  @override
  void dispose() {
    super.dispose();
  }

  void _showImmediateNotification() {
    _notificationService.showImmediateNotification();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Immediate notification sent!')),
    );
  }

  void _showDelayedNotification() {
    _notificationService.showDelayedNotification();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification scheduled for 1 minute!')),
    );
  }


  void _showAbsoluteTimeNotification() async {
    final DateTime now = DateTime.now();
    DateTime scheduledDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    // If the selected time has already passed today, schedule for tomorrow
    if (scheduledDateTime.isBefore(now)) {
      scheduledDateTime = scheduledDateTime.add(const Duration(days: 1));
    }

    await _notificationService.showAbsoluteTimeNotification(scheduledDateTime);
    
    if (mounted) {
      final String timeText = _selectedTime.format(context);
      final String dateText = scheduledDateTime.day == now.day ? 'today' : 'tomorrow';
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Notification scheduled for $timeText $dateText!')),
      );
    }
  }

  void _cancelAllNotifications() {
    _notificationService.cancelAllNotifications();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications cancelled!')),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Icon(
              Icons.notifications_active,
              size: 80,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 30),
            const Text(
              'Local Notification Demo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Test different types of notifications',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            
            // Button 1: Immediate Notification
            ElevatedButton.icon(
              onPressed: _showImmediateNotification,
              icon: const Icon(Icons.flash_on),
              label: const Text('Show Immediate Notification'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            
            // Button 2: 1 Minute Delay
            ElevatedButton.icon(
              onPressed: _showDelayedNotification,
              icon: const Icon(Icons.schedule),
              label: const Text('Show Notification After 1 Minute'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            
            // Button 3: Absolute Time Notification
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Schedule for Specific Time',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // Time Display
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.purple.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.purple.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.access_time, color: Colors.purple, size: 24),
                          const SizedBox(width: 8),
            Text(
                            _selectedTime.format(context),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // Time Picker Button
                    OutlinedButton.icon(
                      onPressed: () async {
                        final TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: _selectedTime,
                        );
                        if (picked != null && picked != _selectedTime) {
                          setState(() {
                            _selectedTime = picked;
                          });
                        }
                      },
                      icon: const Icon(Icons.schedule),
                      label: const Text('Select Time'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        side: BorderSide(color: Colors.purple.shade300),
                        foregroundColor: Colors.purple.shade700,
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    ElevatedButton.icon(
                      onPressed: _showAbsoluteTimeNotification,
                      icon: const Icon(Icons.event),
                      label: const Text('Schedule for This Time'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Cancel All Button
            OutlinedButton.icon(
              onPressed: _cancelAllNotifications,
              icon: const Icon(Icons.cancel),
              label: const Text('Cancel All Notifications'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
