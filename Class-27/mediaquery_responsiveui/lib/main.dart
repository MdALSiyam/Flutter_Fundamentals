import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsivePage(),
    ),
  );
}

class ResponsivePage extends StatelessWidget {
  const ResponsivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final cols = size.width < 600 ? 1 : (size.width < 900 ? 2 : 3);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediaQuery & Responsive UI'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // MediaQuery Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Width: ${size.width.toStringAsFixed(0)} | '
                'Height: ${size.height.toStringAsFixed(0)} | '
                'Ratio: ${ratio.toStringAsFixed(2)} | '
                'Cols: $cols',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 14),

            // LayoutBuilder Profile
            LayoutBuilder(
              builder: (context, c) {
                const avatar = CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.person, color: Colors.white),
                );
                const info = Column(
                  children: [
                    Text(
                      'Md. Abdul Latif Siyam',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Flutter Developer'),
                  ],
                );
                return c.maxWidth < 500
                    ? const Column(
                        children: [avatar, SizedBox(height: 8), info],
                      )
                    : const Row(children: [avatar, SizedBox(width: 14), info]);
              },
            ),
            const SizedBox(height: 14),

            // Responsive Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2,
              ),
              itemBuilder: (_, i) => Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Card ${i + 1}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
