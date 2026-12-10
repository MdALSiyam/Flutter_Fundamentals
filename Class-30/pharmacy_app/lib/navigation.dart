import 'package:flutter/material.dart';

import 'main.dart';
import 'form.dart';

class AppNavigation {
  static void openDashboard(BuildContext context, String email) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DashboardScreen(userEmail: email)),
    );
  }

  static void logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  static void openProfile(BuildContext context, String email) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProfileScreen(email: email)),
    );
  }

  static void openMedicines(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MedicineListPage()),
    );
  }

  static void openAddForm(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddMedicineForm()),
    );
  }

  static void openDetails(BuildContext context, Map<String, String> med) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(med: med)),
    );
  }

  static void goBack(BuildContext context) {
    Navigator.pop(context);
  }
}

class ProfileScreen extends StatelessWidget {
  final String email;

  const ProfileScreen({super.key, required this.email});

  Widget _tile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 42,
            backgroundColor: Colors.teal,
            child: Icon(Icons.person, size: 46, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Md. Abdul Latif Siyam',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Flutter Developer',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 20),
          _tile(Icons.email, 'Email', email),
          _tile(Icons.location_on, 'Location', 'Dhaka, Bangladesh'),
          _tile(Icons.local_pharmacy, 'Role', 'Pharmacy Manager'),
        ],
      ),
    );
  }
}

class MedicineListPage extends StatelessWidget {
  const MedicineListPage({super.key});

  final List<Map<String, String>> items = const [
    {
      'name': 'Napa Extra',
      'cat': 'Tablet',
      'price': '2.50',
      'desc': 'Fever & pain relief',
    },
    {
      'name': 'Seclo 20mg',
      'cat': 'Capsule',
      'price': '6.00',
      'desc': 'Gastric & acidity',
    },
    {
      'name': 'Fexo 120mg',
      'cat': 'Tablet',
      'price': '9.00',
      'desc': 'Allergy relief',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Medicines'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => AppNavigation.openDetails(context, items[i]),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.medication, color: Colors.teal, size: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[i]['name']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        items[i]['cat']!,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Text(
                  '৳${items[i]['price']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Map<String, String> med;

  const DetailScreen({super.key, required this.med});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(med['name']!),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.local_pharmacy, size: 70, color: Colors.teal),
            const SizedBox(height: 16),
            Text(
              med['name']!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              '${med['cat']} • ৳${med['price']}',
              style: const TextStyle(color: Colors.teal),
            ),
            const SizedBox(height: 12),
            Text(med['desc']!),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => AppNavigation.goBack(context),
                child: const Text('Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
