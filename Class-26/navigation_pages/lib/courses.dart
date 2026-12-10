import 'package:flutter/material.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

   @override
  Widget build(BuildContext context) {
   
   return Scaffold(
    appBar: AppBar(
        title: const Text('My Courses'),
      ),

     body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
             const Text(
              'Available Courses',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                backgroundColor: Colors.amberAccent
              ),
            ),

             const SizedBox(height: 20),
            

            // Course 1
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.computer,
                  color: Colors.teal,
                ),

                title: const Text('Flutter Development'),

                subtitle: const Text(
                  'Learn mobile app development',
                ),

                trailing: const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Flutter Development selected'),
                    ),
                  );
                },
              ),
            ),


            // Course 2
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.web_outlined,
                  color: Colors.teal,
                ),

                title: const Text('Web Development'),

                subtitle: const Text(
                  'Learn web development',
                ),

                trailing: const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Web Development Selected'),
                    ),
                  );
                },
              ),
            ),


          ],


        ),
      ),

   );

  }
}