import 'package:bijoux/Screens/AboutScreen.dart';
import 'package:bijoux/Screens/CartScreen.dart';
import 'package:bijoux/Screens/favorites_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;
  bool isLoggedIn = false; 
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  final List<String> carouselImages = [
    'images/222.jpg',
    'images/777.jpg',
    'images/333.jpg',
    'images/444.jpg',
  ];
  final List<String> categories = [
    'All',
    'Rings',
    'Necklaces',
    'Bracelets',
    'Earrings',
    'Sets',
  ];
  String selectedCategory = "All";
  String searchQuery = "";
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> productsList = [
    {"name": "Elegant gold bracelet", "image": "images/bracelet1.jpg", "price": "50\$", "category": "Bracelets"},
    {"name": "Butterfly jewelry set", "image": "images/set (1).jpg", "price": "55\$", "category": "Sets"},
    {"name": "Silver Butterfly Ring", "image": "images/ring2.jpg", "price": "45\$", "category": "Rings"},
    {"name": "Gold and pearl necklace", "image": "images/Necklace (5).jpg", "price": "30\$", "category": "Necklaces"},
    {"name": "Golden butterfly bracelet", "image": "images/bracelet5.jpg", "price": "33\$", "category": "Bracelets"},
    {"name": "Golden butterfly earrings", "image": "images/Earrings (1).jpg", "price": "23\$", "category": "Earrings"},
    {"name": "Heartbeat Necklace", "image": "images/Necklace (6).jpg", "price": "70\$", "category": "Necklaces"},
    {"name": "Gold & Pearl Duo ring", "image": "images/ring1.jpg", "price": "50\$", "category": "Rings"},
    {"name": "Butterfly style earrings", "image": "images/Earrings (2).jpg", "price": "20\$", "category": "Earrings"},
    {"name": "Gold Butterfly Band with Stones", "image": "images/ring11.jpg", "price": "30\$", "category": "Rings"},
    {"name": "Golden rose bracelet", "image": "images/bracelet6.jpg", "price": "45\$", "category": "Bracelets"},
    {"name": "Butterfly jewelry combo", "image": "images/set (8).jpg", "price": "50\$", "category": "Sets"},
    {"name": "Golden heart earrings", "image": "images/Earrings (6).jpg", "price": "30\$", "category": "Earrings"},
    {"name": "Three studded gold rings", "image": "images/ring 12.jpg", "price": "72\$", "category": "Rings"},
    {"name": "Rose gold bracelet", "image": "images/bracelet4.jpg", "price": "65\$", "category": "Bracelets"},
    {"name": "Silver butterfly necklace", "image": "images/Necklace (1).jpg", "price": "20\$", "category": "Necklaces"},
    {"name": "Rose jewelry set2", "image": "images/set (3).jpg", "price": "40\$", "category": "Sets"},
    {"name": "Silver Heart & Zigzag Band", "image": "images/ring4.jpg", "price": "60\$", "category": "Rings"},
    {"name": "Butterfly charm bracelet", "image": "images/bracelet9.jpg", "price": "50\$", "category": "Bracelets"},
    {"name": "Pearl and gold necklace", "image": "images/Necklace (2).jpg", "price": "32\$", "category": "Necklaces"},
    {"name": "Golden butterfly studs", "image": "images/Earrings (3).jpg", "price": "20\$", "category": "Earrings"},
    {"name": "Butterfly ring", "image": "images/ring3.jpg", "price": "35\$", "category": "Rings"},
    {"name": "Gold infinity bracelet", "image": "images/bracelet10.jpg", "price": "23\$", "category": "Bracelets"},
    {"name": "Elegant gold necklace ", "image": "images/Necklace (4).jpg", "price": "18\$", "category": "Necklaces"},
    {"name": "Infinity Jewelry Collection", "image": "images/set (6).jpg", "price": "75\$", "category": "Sets"},
    {"name": "Gold Bow Ring with Gemstones", "image": "images/ring13.jpg", "price": "53\$", "category": "Rings"},
    {"name": "Elegant earrings set", "image": "images/Earrings (5).jpg", "price": "55\$", "category": "Earrings"},
    {"name": "Golden charm bracelet", "image": "images/bracelet3.jpg", "price": "40\$", "category": "Bracelets"},
    {"name": "Rose jewelry set", "image": "images/set (2).jpg", "price": "50\$", "category": "Sets"},
    {"name": "Golden heart necklace", "image": "images/Necklace (3).jpg", "price": "27\$", "category": "Necklaces"},
    {"name": "Butterfly jewelry pack", "image": "images/set (9).jpg", "price": "65\$", "category": "Sets"},
    {"name": "Silver Butterfly with Blue Gemstones", "image": "images/ring6.jpg", "price": "55\$", "category": "Rings"},
    {"name": "Butterfly style drops", "image": "images/Earrings (4).jpg", "price": "15\$", "category": "Earrings"},
    {"name": "Golden rose bangle", "image": "images/bracelet6.jpg", "price": "45\$", "category": "Bracelets"},
    {"name": "Pearl jewelry set", "image": "images/set (7).jpg", "price": "80\$", "category": "Sets"},
    {"name": "Butterfly style set", "image": "images/set (11).jpg", "price": "45\$", "category": "Sets"},
  ];
    List<bool> favoriteStatus = [];
  List<Map<String, dynamic>> favoriteList = [];
  List<Map<String, dynamic>> cartList = [];

  @override
  void initState() {
    super.initState();
    favoriteStatus = List<bool>.filled(productsList.length, false);
  }
 void onLoginSuccess(String username) {
    setState(() {
      isLoggedIn = true;
    
      _pageIndex = 2; 
    });
  }
Widget drawerItem(IconData icon, String title, VoidCallback onTap) {
  return ListTile(
    leading: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, color: Color(0xFFBFA58A), size: 22),
    ),
    title: Text(
      title,
      style: GoogleFonts.farsan(
        fontSize: 18,
        color: Color(0xFF6B4F3E), 
        fontWeight: FontWeight.w600,
      ),
    ),
    onTap: onTap,
  );
}


Widget profilePage() {
  if (!isLoggedIn) {
    return LoginScreen(onLogin: () {
      setState(() {
        isLoggedIn = true;
      });
    });
  }

  return Scaffold(
    backgroundColor: const Color(0xFFF5E1D3),
drawer: Drawer(
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFFFFF8F0), Color(0xFFD8BFAA)], 
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          drawerItem(Icons.settings, "Settings", () {
           
          }),
          drawerItem(Icons.stars, "Points", () {
          
          }),
          drawerItem(Icons.info, "About", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutScreen()),
            );
          }),
          const Divider(
            thickness: 1,
            color: Color(0xFFBFA58A),
            indent: 20,
            endIndent: 20,
          ),
          drawerItem(Icons.logout, "Logout", () {
            setState(() {
              isLoggedIn = false;
              _pageIndex = 0;
            });
            Navigator.pop(context);
          }),
        ],
      ),
    ),
  ),
),

    body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.person, size: 28, color: Colors.brown),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.qr_code_scanner,
                      size: 28, color: Colors.brown),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "New in the App",
              style: GoogleFonts.farsan(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown[700]),
            ),
            const SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: productsList.length < 6 ? productsList.length : 6,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = productsList[index];
                double price = double.tryParse(
                    product['price']!.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  const BorderRadius.vertical(top: Radius.circular(20)),
                              child: Image.asset(product['image']!,
                                  fit: BoxFit.cover, width: double.infinity),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                   
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.7),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.favorite_border,
                                          color: Colors.red, size: 20),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  GestureDetector(
                                    onTap: () {
                                      // إضافة للسلة
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.7),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.shopping_cart_outlined,
                                          color: Colors.brown, size: 20),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        child: Column(
                          children: [
                            Text(
                              product['name']!,
                              style: GoogleFonts.farsan(
                                  fontSize: 14, color: Colors.brown[300]),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold, color: Colors.brown),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    final filteredProducts = productsList.where((p) {
      final matchCategory = selectedCategory == "All" || p["category"] == selectedCategory;
      final matchSearch = p["name"]!.toLowerCase().contains(searchQuery.toLowerCase());
      return matchCategory && matchSearch;
    }).toList();

    Widget homeContent() {
      return SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: 350,
                    autoPlay: true,
                    viewportFraction: 1.0,
                    enlargeCenterPage: false,
                  ),
                  items: carouselImages.map((image) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        image,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    );
                  }).toList(),
                ),
                Positioned(
                  top: 10,
                  left: 20,
                  right: 20,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: TextField(
                            controller: searchController,
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value;
                              });
                            },
                            decoration: const InputDecoration(
                              icon: Icon(Icons.search, color: Colors.brown),
                              hintText: 'Search',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FavoritesScreen(
                                favoriteList: favoriteList,
                                addToCartCallback: (product) {
                                  setState(() {
                                    if (!cartList.contains(product)) {
                                      cartList.add(product);
                                    }
                                  });
                                },
                                removeFromFavoritesCallback: (product) {
                                  setState(() {
                                    favoriteStatus[productsList.indexOf(product)] = false;
                                    favoriteList.removeWhere((item) => item['name'] == product['name']);
                                  });
                                },
                                goToCartCallback: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CartScreen(cartList: cartList),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                        child: const Icon(Icons.favorite_border, color: Colors.black, size: 25),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 70,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                selectedCategory = categories[index];
                              });
                            },
                            child: Center(
                              child: Text(
                                categories[index],
                                style: GoogleFonts.farsan(
                                  fontSize: 18,
                                  color: selectedCategory == categories[index]
                                      ? Colors.amber
                                      : Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                              child: Image.asset(
                                product['image']!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    product['name']!,
                                    style: GoogleFonts.farsan(fontSize: 16, color: Colors.brown[300]),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      product['price']!,
                                      style: GoogleFonts.farsan(
                                        fontSize: 16,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          if (!cartList.contains(product)) {
                                            cartList.add(product);
                                          }
                                        });
                                      },
                                      child: const Icon(Icons.shopping_cart, size: 18, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            final originalIndex = productsList.indexWhere((p) => p['name'] == product['name']);
                            if (originalIndex != -1) {
                              favoriteStatus[originalIndex] = !favoriteStatus[originalIndex];
                              if (favoriteStatus[originalIndex]) {
                                favoriteList.add(productsList[originalIndex]);
                              } else {
                                favoriteList.removeWhere((item) => item['name'] == product['name']);
                              }
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            favoriteStatus[productsList.indexWhere((p) => p['name'] == product['name'])]
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _pageIndex,
        height: 60.0,
        backgroundColor: const Color(0xFFF5E1D3),
        color: const Color(0xFFBFA58A),
        buttonBackgroundColor: const Color(0xFFBFA58A),
        animationDuration: const Duration(milliseconds: 300),
        animationCurve: Curves.easeInOut,
        items: const <Widget>[
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.shopping_cart, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
      body: SafeArea(
        child: _pageIndex == 0
            ? homeContent()
            : _pageIndex == 1
                ? CartScreen(cartList: cartList)
                : profilePage(),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final VoidCallback onLogin;
  const LoginScreen({required this.onLogin, super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _nameValid = true;
  bool _emailValid = true;

  final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9!#%&'*+/=?^_{|}~-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  void _validateAndLogin() {
    setState(() {
      _nameValid = _nameController.text.trim().isNotEmpty;
      _emailValid = _emailRegex.hasMatch(_emailController.text.trim());
    });

    if (!_nameValid || !_emailValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid Name and Email."),
          backgroundColor: Colors.redAccent,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    widget.onLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              Center(
                child: Text(
                  "Bijoux",
                  style: GoogleFonts.farsan(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[700],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                "Login",
                style: GoogleFonts.farsan(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown[700],
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Name",
                  labelStyle: const TextStyle(color: Colors.brown),
                  errorText: _nameValid ? null : "Name cannot be empty",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Email",
                  labelStyle: const TextStyle(color: Colors.brown),
                  errorText: _emailValid ? null : "Enter a valid email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _validateAndLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Color(0xFFF5E1D3),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}