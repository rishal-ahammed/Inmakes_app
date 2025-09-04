import 'package:edu_app/widgets/dashboard_view.dart';
import 'package:edu_app/widgets/notification_view.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool showNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Black top header background
      body: SafeArea(
        child: Column(
          children: [
            //
            /// Top Black Header
            const Padding(padding: EdgeInsets.all(16.0)),
            //
            // 🔹 White Section with Rounded Corners
            Expanded(
              child: Container(
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      child: Row(
                        children: [
                          if (showNotifications)
                            IconButton(
                              icon: const Icon(
                                Icons.close,
                                size: 24,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                setState(() {
                                  showNotifications = false;
                                });
                              },
                            ),

                          Expanded(
                            child: Align(
                              alignment: showNotifications
                                  ? Alignment.center
                                  : Alignment.centerLeft,
                              child: Text(
                                showNotifications
                                    ? "Notifications"
                                    : "Hi Rishal",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),

                          IconButton(
                            icon: Icon(
                              Icons.notifications_none,
                              size: 28,
                              color: showNotifications
                                  ? const Color(0xFF00C458)
                                  : Colors.black,
                            ),
                            onPressed: () {
                              setState(() {
                                showNotifications = !showNotifications;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    //
                    //
                    //
                    //
                    Expanded(
                      child: showNotifications
                          ? const NotificationContent()
                          : const DashboardContent(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
