import 'package:flutter/material.dart';

void main() => runApp(const TrendyMartApp());

class TrendyMartApp extends StatelessWidget {
  const TrendyMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrendyMart',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
        cardTheme: const CardThemeData(
          elevation: 3,
          margin: EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

// ---------------- HOME PAGE ---------------- //
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.storefront, size: 90, color: Colors.teal),
              const SizedBox(height: 20),
              const Text(
                'Welcome to TrendyMart!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Find the latest trends and quality products all in one place.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Shop Now'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ProductListPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- PRODUCT MODEL ---------------- //
class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}

final List<Product> sampleProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Headphones',
    price: 99.99,
    imageUrl:
    'https://baseuspakistan.pk/wp-content/uploads/2025/01/0_1_2_700x1.jpg',
    description:
    'Noise-cancelling wireless headphones with long battery life and deep bass sound.',
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    price: 149.99,
    imageUrl:
    'https://media.wisemarket.com.pk/product/bml-bw8-wearfit-pro-ultra-smart-watch-57.webp',
    description:
    'Track your fitness and health with this premium smartwatch that pairs with your phone.',
  ),
  Product(
    id: 'p3',
    name: 'Leather Backpack',
    price: 120.00,
    imageUrl:
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
    description:
    'Stylish leather backpack perfect for travel or daily office use.',
  ),
  Product(
    id: 'p4',
    name: 'Running Shoes',
    price: 89.50,
    imageUrl:
    'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
    description:
    'Comfortable and lightweight shoes for everyday runs and workouts.',
  ),
  Product(
    id: 'p5',
    name: 'Bluetooth Speaker',
    price: 79.99,
    imageUrl:
    'https://images.unsplash.com/photo-1581291518857-4e27b48ff24e?w=400',
    description:
    'Portable speaker with loud sound, deep bass, and splash resistance.',
  ),
];

// ---------------- PRODUCT LIST PAGE ---------------- //
class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TrendyMart Products'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sampleProducts.length,
        padding: const EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final product = sampleProducts[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsPage(product: product),
                ),
              );
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        product.imageUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 5),
                          Text('\$${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.teal,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          Text(
                            product.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        size: 16, color: Colors.black38),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------- PRODUCT DETAILS ---------------- //
class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ---- Product Image ----
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AspectRatio(
                aspectRatio: 1.6,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.contain, // prevents cropping
                ),
              ),
            ),
            const SizedBox(height: 18),

            // ---- Product Title and Price ----
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.teal,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // ---- Product Ratings ----
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 22),
                Icon(Icons.star, color: Colors.amber, size: 22),
                Icon(Icons.star, color: Colors.amber, size: 22),
                Icon(Icons.star, color: Colors.amber, size: 22),
                Icon(Icons.star_half, color: Colors.amber, size: 22),
                SizedBox(width: 6),
                Text('(4.5/5)',
                    style: TextStyle(fontSize: 14, color: Colors.black54)),
              ],
            ),

            const SizedBox(height: 20),

            // ---- Product Short Description ----
            Text(
              product.description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),

            const SizedBox(height: 20),

            // ---- Stock Info ----
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                '✅ In Stock – Ready to Ship',
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 25),

            // ---- Product Features ----
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Key Features',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal),
              ),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Colors.teal),
                  title: Text('Premium build quality'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Colors.teal),
                  title: Text('1-year warranty included'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Colors.teal),
                  title: Text('Free delivery on orders above \$100'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ---- Add to Wishlist Button ----
            OutlinedButton.icon(
              icon: const Icon(Icons.favorite_border),
              label: const Text('Add to Wishlist'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.teal,
                side: const BorderSide(color: Colors.teal),
                padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to wishlist!'),
                    backgroundColor: Colors.teal,
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // ---- Checkout Button ----
            ElevatedButton.icon(
              icon: const Icon(Icons.shopping_cart_checkout),
              label: const Text('Proceed to Checkout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutFormPage(product: product),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ---------------- CHECKOUT FORM ---------------- //
class CheckoutFormPage extends StatefulWidget {
  final Product product;

  const CheckoutFormPage({super.key, required this.product});

  @override
  State<CheckoutFormPage> createState() => _CheckoutFormPageState();
}

class _CheckoutFormPageState extends State<CheckoutFormPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String address = '';
  String paymentMethod = 'Cash on Delivery';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('Product: ${widget.product.name}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter your name' : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email Address'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                value!.contains('@') ? null : 'Enter a valid email',
                onSaved: (value) => email = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter your address' : null,
                onSaved: (value) => address = value!,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: paymentMethod,
                decoration: const InputDecoration(labelText: 'Payment Method'),
                items: const [
                  DropdownMenuItem(
                      value: 'Cash on Delivery',
                      child: Text('Cash on Delivery')),
                  DropdownMenuItem(
                      value: 'Credit Card', child: Text('Credit Card')),
                  DropdownMenuItem(value: 'Easypaisa', child: Text('Easypaisa')),
                ],
                onChanged: (value) => setState(() {
                  paymentMethod = value!;
                }),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderConfirmationPage(
                          name: name,
                          product: widget.product,
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Submit Order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- ORDER CONFIRMATION ---------------- //
class OrderConfirmationPage extends StatelessWidget {
  final String name;
  final Product product;

  const OrderConfirmationPage(
      {super.key, required this.name, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.teal, size: 100),
              const SizedBox(height: 24),
              Text(
                'Thank You, $name!',
                style:
                const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Your order for "${product.name}" has been submitted successfully.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                        (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
