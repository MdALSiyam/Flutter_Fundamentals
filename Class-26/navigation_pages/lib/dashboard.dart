import 'package:flutter/material.dart';
import 'courses.dart';

class DashboardPage extends StatelessWidget {

  final String userEmail;

  const DashboardPage({
    super.key,
    required this.userEmail,
  });

   // Drawer menu function
  void drawerMenuAction(
    BuildContext context,
    String menuName,
  ) {
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$menuName clicked'),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,

        actions: [
          /* Padding(
      padding: const EdgeInsets.only(right: 10),

      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),

          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white,
              width: 1,
            ),
          ),

          child: Text(
            userEmail,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ),
    ),
 */

          // Logout Button
          IconButton(
            icon: const Icon(Icons.logout),

            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),

drawer: Drawer(
  child: ListView(
    padding: EdgeInsets.zero,
    children: [
      DrawerHeader(
  decoration: const BoxDecoration(
    color: Colors.teal,
  ),

  child: Column(
    children: [
      CircleAvatar(
        radius: 35,
        child: Icon(Icons.person),
      ),

      Text('Student Dashboard'),

      Text(userEmail),
    ],
  ),
),
      ListTile(
  leading: const Icon(Icons.book),
  title: const Text('Courses'),

  onTap: () {
   //drawerMenuAction(context, 'Courses');

 // Close the Drawer
    Navigator.pop(context);

// Navigate to Courses Page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CoursesPage(),
      ),
    );

  },
),
    ],
  ),
  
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
