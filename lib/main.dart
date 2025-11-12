import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grid Produk Icon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: ProductGridPage(),
    );
  }
}

class ProductGridPage extends StatelessWidget {
  // Contoh data produk dengan icon
  final List<Map<String, dynamic>> products = [
    {
      'name': 'Sepatu Sport',
      'price': 250000,
      'icon': Icons.directions_run,
      'color': Colors.blueAccent,
    },
    {
      'name': 'Tas Kulit',
      'price': 350000,
      'icon': Icons.work,
      'color': Colors.brown,
    },
    {
      'name': 'Headphone',
      'price': 150000,
      'icon': Icons.headphones,
      'color': Colors.purple,
    },
    {
      'name': 'Jam Tangan',
      'price': 500000,
      'icon': Icons.watch,
      'color': Colors.green,
    },
    {
      'name': 'Kamera DSLR',
      'price': 1250000,
      'icon': Icons.camera_alt,
      'color': Colors.orange,
    },
    {
      'name': 'Laptop',
      'price': 7500000,
      'icon': Icons.laptop,
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🛍️ Daftar Produk'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // minimal 2 kolom
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              name: product['name'],
              price: product['price'],
              icon: product['icon'],
              color: product['color'],
            );
          },
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final int price;
  final IconData icon;
  final Color color;

  const ProductCard({
    required this.name,
    required this.price,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6, // efek bayangan halus
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 40,
              child: Icon(
                icon,
                color: color,
                size: 45,
              ),
            ),
            SizedBox(height: 12),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Rp ${price.toString()}',
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8),
                  elevation: 0,
                ),
                child: Text('Beli'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
