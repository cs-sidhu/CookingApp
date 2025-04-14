import 'dart:async';
import 'package:flutter/material.dart';
import 'package:letscook/main.dart'; 


class ReminderManager extends StatefulWidget {
  final Widget child;
  const ReminderManager({required this.child, super.key});

  @override
  State<ReminderManager> createState() => _ReminderManagerState();

  static _ReminderManagerState? of(BuildContext context) {
    return context.findAncestorStateOfType<_ReminderManagerState>();
  }

 
}

class _ReminderManagerState extends State<ReminderManager> {
  Timer? _reminderTimer;
  bool enabled = false;

  void startReminder({required Duration interval}) {
    _reminderTimer?.cancel();
    enabled = true;
    _reminderTimer = Timer.periodic(interval, (_) => _showReminder());
  }


  void stopReminder() {
    _reminderTimer?.cancel();
    enabled = false;
  }

   void showOnceReminder({Duration delay = const Duration(seconds: 10)}) async {
  

        await Future.delayed(delay);

        if (!mounted) return;

        final context = navigatorKey.currentContext;
        if (context != null) {
          
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Cooking Reminder"),
              content: const Text("It's time to cook something tasty! 🍳"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        } else {
          debugPrint("⚠️ context is null");
        }
     }



  void _showReminder() {
    if (!enabled) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Cooking Reminder"),
        content: const Text("It's time to cook something tasty! 🍳"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _reminderTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
