import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
//  Data Models & Mock Data
// ---------------------------------------------------------------------------

class Bag {
  final String id;
  final String name;
  final double price;
  final Color color;
  final String description;
  final String imageUrl;

  Bag({
    required this.id,
    required this.name,
    required this.price,
    required this.color,
    this.imageUrl = '',
    this.description =
        'This luxury item is crafted with the finest materials, embodying elegance and sophistication. Perfect for any occasion.',
  });
}

extension PriceFormatting on double {
  String formatPrice() {
    return toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}

// Dummy Products (Real Examples with Unsplash Images)
final List<Bag> dummyBags = [
  Bag(
    id: '1',
    name: 'Chanel Classic Flap',
    price: 350000.00,
    color: Colors.black,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?fit=crop&w=800&q=80&fm=jpg',
    description:
        'The Chanel Classic Flap bag is an iconic accessory featuring the signature diamond quilting, CC turn-lock closure, and interwoven leather chain strap. A timeless investment piece.',
  ),
  Bag(
    id: '2',
    name: 'Louis Vuitton Speedy',
    price: 55000.00,
    color: Colors.brown,
    imageUrl:
        'https://images.unsplash.com/photo-1591561954557-26941169b49e?fit=crop&w=800&q=80&fm=jpg',
    description:
        'The Speedy is a compact city bag in the elegant Monogram canvas. Launched in 1930 as the "Express", it remains a contemporary icon.',
  ),
  Bag(
    id: '3',
    name: 'Hermes Birkin',
    price: 450000.00,
    color: Colors.orange.shade800,
    imageUrl:
        'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?fit=crop&w=800&q=80&fm=jpg',
    description:
        'The Birkin bag is a symbol of wealth and exclusivity. Handcrafted from the finest leather, it features a spacious interior and the signature saddle stitching.',
  ),
  Bag(
    id: '4',
    name: 'Gucci Marmont',
    price: 85000.00,
    color: Colors.white,
    imageUrl:
        'https://media.gucci.com/style/DarkGray_Center_0_0_490x490/1728492310/446744_AAER0_1523_001_055_0008_Light.jpg',
    description:
        'The GG Marmont chain shoulder bag has a softly structured shape and an oversized flap closure with Double G hardware. The sliding chain strap can be worn multiple ways.',
  ),
  Bag(
    id: '5',
    name: 'Prada Re-Edition',
    price: 45000.00,
    color: Colors.black,
    imageUrl:
        'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?fit=crop&w=800&q=80&fm=jpg',
    description:
        'Inspired by the iconic hobo bag, the Prada Re-Edition 2005 is made of Re-Nylon: a regenerated nylon yarn produced from recycled plastic trash.',
  ),
  Bag(
    id: '6',
    name: 'Dior Saddle',
    price: 130000.00,
    color: Colors.grey,
    imageUrl:
        'https://images.unsplash.com/photo-1594223274512-ad4803739b7c?fit=crop&w=800&q=80&fm=jpg',
    description:
        'The legendary Saddle bag features a Magnetic "D" stirrup clasp and the "CD" signature on each side of the handle. Updated by Maria Grazia Chiuri.',
  ),
  Bag(
    id: '7',
    name: 'YSL Loulou',
    price: 95000.00,
    color: Colors.black,
    imageUrl:
        'https://corsocomo88.com/cdn/shop/files/YSL_Yves-saint-laurent_loulou_navy-blue_IMG_6201.jpg?v=1740390564&width=1946',
    description:
        'The Loulou bag is defined by its Y-quilted leather and oxidized silver-tone metal hardware. A soft and spacious shoulder bag for effortless chic.',
  ),
  Bag(
    id: '8',
    name: 'Celine Triomphe',
    price: 115000.00,
    color: Colors.brown,
    imageUrl:
        'https://d2cva83hdk3bwc.cloudfront.net/celine-triomphe-shoulder-bag-in-triomphe-canvas-and-calfskin-tan-1.jpg',
    description:
        'The Triomphe bag is a testament to Celine\'s heritage, featuring the historic Triomphe gold link closure. Crafted in shiny calfskin with a classic silhouette.',
  ),
  Bag(
    id: '9',
    name: 'Fendi Baguette',
    price: 105000.00,
    color: Colors.purple,
    imageUrl:
        'https://static.fendi.com/dam/is/image/fendi/8BR793AKBZF1EM3_01?wid=1000&hei=1000&hash=1a39755cc1bca6a7b003be3119d856d5-19768439eeb',
    description:
        'The iconic Baguette bag, carried under the arm like the French loaf. Reimagined in endless variations, this version features the signature FF clasp.',
  ),
  Bag(
    id: '10',
    name: 'Bottega Veneta Jodie',
    price: 88000.00,
    color: Colors.green,
    imageUrl:
        'https://bottega-veneta.dam.kering.com/m/3d5bc07035cde2d9/eCom-600261VCPP01229_A.jpg?v=4',
    description:
        'The Jodie bag showcases Bottega Veneta\'s signature Intrecciato weave in a rounded shape with a knot detail on the handle. Modern minimalism at its best.',
  ),
  Bag(
    id: '11',
    name: 'Loewe Puzzle',
    price: 110000.00,
    color: Colors.brown,
    imageUrl:
        'https://d2cva83hdk3bwc.cloudfront.net/loewe-small-puzzle-bag-in-soft-grained-calfskin-with-gold-hardware-sand-1.jpg',
    description:
        'The Puzzle bag is the first creation by Jonathan Anderson for Loewe. Its cuboid shape and precise cutting technique create distinctive geometric lines.',
  ),
  Bag(
    id: '12',
    name: 'Givenchy Antigona',
    price: 78000.00,
    color: Colors.black,
    imageUrl:
        'https://assets.givenchy.com/asset/da116663-2b9f-4ff6-a662-3d6210554aad/High-Resolution-JPG/BB5149B13A206-03-01.jpg',
    description:
        'The Antigona bag is a structured tote inspired by the silhouette of a Boston bag. It represents a perfect balance of sharp lines and curved forms.',
  ),
];

// Cart Item Model
class CartItem {
  final Bag bag;
  int quantity;

  CartItem({required this.bag, this.quantity = 1});

  double get totalPrice => bag.price * quantity;
}

// Global Cart State
List<CartItem> cart = [];

void addToCart(Bag bag) {
  final index = cart.indexWhere((item) => item.bag.id == bag.id);
  if (index >= 0) {
    cart[index].quantity++;
  } else {
    cart.add(CartItem(bag: bag));
  }
}

void removeFromCart(int index) {
  cart.removeAt(index);
}

void incrementQuantity(int index) {
  cart[index].quantity++;
}

void decrementQuantity(int index) {
  if (cart[index].quantity > 1) {
    cart[index].quantity--;
  } else {
    removeFromCart(index);
  }
}

// Global User State
String? registeredEmail;
String? registeredPassword;
String? currentUserEmail;

String currentUserName = 'Jane Doe'; // Default name
String? currentUserImage; // Profile picture URL
double userBalance = 0.0; // User's wallet balance
List<Order> orderHistory = []; // Global order history

// Order Model
class Order {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double totalAmount;

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
  });
}

// ---------------------------------------------------------------------------
//  Main Application Entry Point
// ---------------------------------------------------------------------------

// Global Theme State
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  runApp(const SAndTShopApp());
}

class SAndTShopApp extends StatelessWidget {
  const SAndTShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: 'S&T Shop',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
            primaryColor: Colors.black,
            colorScheme: const ColorScheme.light(
              primary: Colors.black,
              secondary: Color(0xFFD4AF37), // Gold accent
              surface: Colors.white,
              onPrimary: Colors.white,
              onSecondary: Colors.black,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
              centerTitle: true,
              titleTextStyle: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
              iconTheme: IconThemeData(color: Colors.black),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: Colors.white,
              selectedItemColor: Color(0xFFD4AF37),
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ), // Minimal boxy look
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            inputDecorationTheme: const InputDecorationTheme(
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD4AF37)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
              labelStyle: TextStyle(color: Colors.grey),
              prefixIconColor: Colors.black54,
            ),
            snackBarTheme: const SnackBarThemeData(
              backgroundColor: Colors.black,
              contentTextStyle: TextStyle(color: Colors.white),
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            primaryColor: Colors.white,
            colorScheme: const ColorScheme.dark(
              primary: Colors.white,
              secondary: Color(0xFFD4AF37),
              surface: Color(0xFF1E1E1E),
              onPrimary: Colors.black,
              onSecondary: Colors.white,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF121212),
              foregroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
              iconTheme: IconThemeData(color: Colors.white),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: Color(0xFF1E1E1E),
              selectedItemColor: Color(0xFFD4AF37),
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            inputDecorationTheme: const InputDecorationTheme(
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFD4AF37)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
              labelStyle: TextStyle(color: Colors.grey),
              prefixIconColor: Colors.white54,
            ),
            snackBarTheme: const SnackBarThemeData(
              backgroundColor: Colors.white,
              contentTextStyle: TextStyle(color: Colors.black),
            ),
            useMaterial3: true,
          ),
          routes: {
            '/': (context) => const LoginPage(),
            '/register': (context) => const RegisterPage(),
            '/main': (context) => const MainPage(),
            '/settings': (context) => const SettingsPage(),
            '/wallet': (context) => const WalletPage(),
            '/order_history': (context) => const OrderHistoryPage(),
          },
          initialRoute: '/',
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  Settings Page
// ---------------------------------------------------------------------------

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final booleanIsDark = themeNotifier.value == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('SETTINGS')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            secondary: Icon(booleanIsDark ? Icons.dark_mode : Icons.light_mode),
            value: booleanIsDark,
            activeColor: const Color(0xFFD4AF37),
            onChanged: (val) {
              themeNotifier.value = val ? ThemeMode.dark : ThemeMode.light;
            },
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Version'),
            trailing: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Register Page
// ---------------------------------------------------------------------------

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  void _register() {
    final email = _emailController.text;
    final password = _passwordController.text;
    final confirm = _confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    // Validate email format
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      return;
    }

    // Validate password length
    if (password.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be at least 8 characters')),
      );
      return;
    }

    if (password != confirm) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    // Save to global mock storage
    registeredEmail = email;
    registeredPassword = password;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration Successful! Please Login.')),
    );

    Navigator.pop(context); // Go back to Login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REGISTER')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'CREATE ACCOUNT',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                ),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _register,
                child: const Text('REGISTER'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Login Page
// ---------------------------------------------------------------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    final email = _emailController.text;
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    // Validate email format
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      return;
    }

    // Simple validation against "registered" data
    // For prototype, we allow login if it matches OR if no one registered yet (demo mode),
    // but the user specifically asked to use the registered email.
    // So if registeredEmail is set, we must match it.
    if (registeredEmail != null &&
        (email != registeredEmail || password != registeredPassword)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
      return;
    }

    // Set current user
    currentUserEmail = email;

    Navigator.pushReplacementNamed(context, '/main');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'S&T SHOP',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'LUXURY BAGS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  letterSpacing: 2.0,
                  color: Color(0xFFD4AF37),
                ),
              ),
              const SizedBox(height: 60),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(onPressed: _login, child: const Text('LOGIN')),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/register');
                },
                child: const Text(
                  'Create an Account',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Main Page (Bottom Navigation)
// ---------------------------------------------------------------------------

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [HomeTab(), CartTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      // Using body instead of IndexedStack to ensure the CartTab rebuilds
      // when we navigate to it, reflecting changes made in HomeTab.
      body: _tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Shop'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Home Tab
// ---------------------------------------------------------------------------

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('COLLECTION')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyBags.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final bag = dummyBags[index];
          return ProductCard(bag: bag);
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Bag bag;

  const ProductCard({super.key, required this.bag});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductDetailPage(bag: bag)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: Colors.grey[100],
                child: bag.imageUrl.isNotEmpty
                    ? Image.network(
                        bag.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(Icons.broken_image, color: Colors.grey),
                          );
                        },
                      )
                    : Center(
                        child: Icon(
                          Icons.shopping_bag,
                          size: 64,
                          color: bag.color,
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bag.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '฿${bag.price.formatPrice()}',
                    style: const TextStyle(
                      color: Color(0xFFD4AF37), // Gold
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onSurface,
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      onPressed: () {
                        addToCart(bag);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${bag.name} added to cart'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text(
                        'ADD TO CART',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Product Detail Page
// ---------------------------------------------------------------------------

class ProductDetailPage extends StatelessWidget {
  final Bag bag;

  const ProductDetailPage({super.key, required this.bag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              color: Colors.grey[100],
              width: double.infinity,
              child: bag.imageUrl.isNotEmpty
                  ? Image.network(bag.imageUrl, fit: BoxFit.cover)
                  : Icon(Icons.shopping_bag, size: 120, color: bag.color),
            ),
          ),
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          bag.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '฿${bag.price.formatPrice()}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFFD4AF37),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'DESCRIPTION',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bag.description,
                    style: TextStyle(color: Colors.grey[600], height: 1.5),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.onSurface,
                        foregroundColor: Theme.of(context).colorScheme.surface,
                      ),
                      onPressed: () {
                        addToCart(bag);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${bag.name} added to cart'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Text('ADD to CART'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Cart Tab
// ---------------------------------------------------------------------------

class CartTab extends StatefulWidget {
  const CartTab({super.key});

  @override
  State<CartTab> createState() => _CartTabState();
}

class _CartTabState extends State<CartTab> {
  // Helper to calculate total
  double get totalPrice => cart.fold(0, (sum, item) => sum + item.totalPrice);
  int get totalItems => cart.fold(0, (sum, item) => sum + item.quantity);

  @override
  Widget build(BuildContext context) {
    // Rebuild whenever this tab is shown
    return Scaffold(
      appBar: AppBar(title: const Text('MY CART')),
      body: cart.isEmpty
          ? const Center(child: Text("Your cart is empty."))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              color: Colors.grey[100],
                              child: item.bag.imageUrl.isNotEmpty
                                  ? Image.network(
                                      item.bag.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              const Icon(
                                                Icons.broken_image,
                                                size: 20,
                                              ),
                                    )
                                  : Icon(
                                      Icons.shopping_bag,
                                      color: item.bag.color,
                                    ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.bag.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text('฿${item.bag.price.formatPrice()}'),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                setState(() {
                                  decrementQuantity(index);
                                });
                              },
                            ),
                            Text(
                              '${item.quantity}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                setState(() {
                                  incrementQuantity(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        offset: const Offset(0, -4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'TOTAL ($totalItems items)',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '฿${totalPrice.formatPrice()}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFD4AF37),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (cart.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Cart is empty!')),
                              );
                              return;
                            }
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CheckoutPage(),
                              ),
                            ).then((value) {
                              // Rebuild when returning from checkout (e.g. if cleared)
                              setState(() {});
                            });
                          },
                          child: const Text('CHECKOUT'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Profile Tab
// ---------------------------------------------------------------------------

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  void _editName() {
    final controller = TextEditingController(text: currentUserName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Username'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Username'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'CANCEL',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                currentUserName = controller.text;
              });
              Navigator.pop(context);
            },
            child: const Text(
              'SAVE',
              style: TextStyle(color: Color(0xFFD4AF37)),
            ),
          ),
        ],
      ),
    );
  }

  void _editProfileImage() {
    final controller = TextEditingController(text: currentUserImage ?? '');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile Picture'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter an Image URL linked to your profile picture.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Image URL',
                hintText: 'https://example.com/image.jpg',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'CANCEL',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                currentUserImage = controller.text.isNotEmpty
                    ? controller.text
                    : null;
              });
              Navigator.pop(context);
            },
            child: const Text(
              'SAVE',
              style: TextStyle(color: Color(0xFFD4AF37)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PROFILE')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.black,
                  backgroundImage:
                      currentUserImage != null && currentUserImage!.isNotEmpty
                      ? NetworkImage(currentUserImage!)
                      : null,
                  child: currentUserImage == null || currentUserImage!.isEmpty
                      ? const Icon(Icons.person, size: 50, color: Colors.white)
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: _editProfileImage,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFFD4AF37),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  currentUserName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: _editName,
                  tooltip: 'Edit Username',
                ),
              ],
            ),
            Text(
              currentUserEmail ?? 'Guest User',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            // Wallet Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Balance',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '฿${userBalance.formatPrice()}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFD4AF37),
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/wallet',
                      ).then((_) => setState(() {}));
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Top Up'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Order History'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(context, '/order_history');
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () {
                // Logout Logic
                Navigator.of(context, rootNavigator: true).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Checkout Page
// ---------------------------------------------------------------------------

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _selectedPaymentMethod = 0; // 0: Card, 1: PromptPay, 2: COD

  @override
  Widget build(BuildContext context) {
    final double total = cart.fold(0, (sum, item) => sum + item.totalPrice);

    return Scaffold(
      appBar: AppBar(title: const Text('CHECKOUT')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ORDER SUMMARY',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
                        ...cart.map(
                          (e) => Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${e.bag.name} x${e.quantity}'),
                                Text('฿${e.totalPrice.formatPrice()}'),
                              ],
                            ),
                          ),
                        ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'TOTAL',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '฿${total.formatPrice()}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD4AF37),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'PAYMENT METHOD',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _paymentOption(0, 'Credit Card', Icons.credit_card),
                  _paymentOption(1, 'PromptPay', Icons.qr_code),
                  _paymentOption(2, 'Cash on Delivery (COD)', Icons.money),
                  _paymentOption(
                    3,
                    'Wallet Balance (฿${userBalance.formatPrice()})',
                    Icons.account_balance_wallet,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _processPayment(context);
                },
                child: const Text('CONFIRM PAYMENT'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption(int value, String label, IconData icon) {
    return RadioListTile<int>(
      activeColor: const Color(0xFFD4AF37),
      value: value,
      groupValue: _selectedPaymentMethod,
      onChanged: (int? newValue) {
        setState(() {
          _selectedPaymentMethod = newValue!;
        });
      },
      title: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }

  void _processPayment(BuildContext context) {
    // Check wallet balance if wallet payment is selected
    final double total = cart.fold(0, (sum, item) => sum + item.totalPrice);
    if (_selectedPaymentMethod == 3) {
      if (userBalance < total) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Insufficient wallet balance. Please top up.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    // Simulate payment processing
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (!context.mounted) return;
      Navigator.pop(context); // Close loader

      // Deduct balance if wallet payment
      if (_selectedPaymentMethod == 3) {
        setState(() {
          userBalance -= total;
        });
      }

      // Create Order
      final order = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        date: DateTime.now(),
        items: List.from(cart), // Copy items
        totalAmount: total,
      );
      orderHistory.insert(0, order); // Add to history (newest first)

      // Clear cart
      cart.clear();

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          title: const Text('Payment Successful'),
          content: const Text(
            'Thank you for your purchase! Your order is being processed.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Clear cart and go back to Home
                cart.clear();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const MainPage()),
                  (route) => false,
                );
              },
              child: Text(
                'OK',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
// ---------------------------------------------------------------------------
//  Wallet Page
// ---------------------------------------------------------------------------

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final _amountController = TextEditingController();
  int _selectedPaymentMethod = 0; // 0: Card, 1: PromptPay

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Widget _paymentOption(int value, String label, IconData icon) {
    return RadioListTile<int>(
      activeColor: const Color(0xFFD4AF37),
      value: value,
      groupValue: _selectedPaymentMethod,
      onChanged: (int? newValue) {
        setState(() {
          _selectedPaymentMethod = newValue!;
        });
      },
      title: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).iconTheme.color),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }

  void _processTopUp() {
    final amountText = _amountController.text.replaceAll(',', '');
    final amount = double.tryParse(amountText);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    // Simulate processing
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (!context.mounted) return;
      Navigator.pop(context); // Close loader

      setState(() {
        userBalance += amount;
      });

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          title: const Text('Top Up Successful'),
          content: Text(
            '฿${amount.formatPrice()} has been added to your wallet.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to Profile
              },
              child: Text(
                'OK',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MY WALLET')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4AF37), Color(0xFFF4CF57)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD4AF37).withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Balance',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '฿${userBalance.formatPrice()}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'TOP UP AMOUNT',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                prefixText: '฿ ',
                labelText: 'Enter Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'PAYMENT METHOD',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  _paymentOption(0, 'Credit/Debit Card', Icons.credit_card),
                  const Divider(height: 1),
                  _paymentOption(1, 'PromptPay', Icons.qr_code),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _processTopUp,
                child: const Text('CONFIRM TOP UP'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ---------------------------------------------------------------------------
//  Order History Page
// ---------------------------------------------------------------------------

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ORDER HISTORY')),
      body: orderHistory.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.history, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'No orders yet.',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/main',
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                    child: const Text('START SHOPPING'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orderHistory.length,
              itemBuilder: (context, index) {
                final order = orderHistory[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ExpansionTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order #${order.id.substring(order.id.length - 6)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '฿${order.totalAmount.formatPrice()}',
                          style: const TextStyle(
                            color: Color(0xFFD4AF37),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(
                      '${order.date.day}/${order.date.month}/${order.date.year} ${order.date.hour}:${order.date.minute.toString().padLeft(2, '0')}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    children: [
                      const Divider(),
                      ...order.items.map((item) {
                        return ListTile(
                          leading: Container(
                            width: 40,
                            height: 40,
                            color: Colors.grey[200],
                            child: item.bag.imageUrl.isNotEmpty
                                ? Image.network(
                                    item.bag.imageUrl,
                                    fit: BoxFit.cover,
                                  )
                                : const Icon(
                                    Icons.shopping_bag,
                                    size: 20,
                                    color: Colors.grey,
                                  ),
                          ),
                          title: Text(item.bag.name, maxLines: 1),
                          subtitle: Text('Qty: ${item.quantity}'),
                          trailing: Text(
                            '฿${item.totalPrice.formatPrice()}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
