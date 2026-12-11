
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {

  final String userEmail;

  const DashboardPage({
    super.key,
    required this.userEmail,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,

        actions: [

          // Logout Button
          IconButton(
            icon: const Icon(Icons.logout),

            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Welcome
            const Text(
              "Welcome!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 10),

            // Email
            Text(
              userEmail,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            // First Row
            Row(
              children: [

                Expanded(
                  child: dashboardCard(icon: Icons.school,title: "Courses", color: Colors.blue,),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: dashboardCard(
                    icon: Icons.assignment,
                    title: "Results",
                    color: Colors.orange,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 15),

            // Second Row
            Row(
              children: [

                Expanded(
                  child: dashboardCard(
                    icon: Icons.calendar_month,
                    title: "Attendance",
                    color: Colors.green,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: dashboardCard(
                    icon: Icons.notifications,
                    title: "Notices",
                    color: Colors.purple,
                  ),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  // Dashboard Card Function
  Widget dashboardCard({
    required IconData icon,
    required String title,
    required Color color,
  }) {

    return Container(
      height: 140,

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 45,
            color: color,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

        ],
      ),
    );
  }
}
