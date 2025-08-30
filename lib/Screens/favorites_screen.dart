import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Map<String, dynamic>> favoriteList;
  final Function(Map<String, dynamic>) addToCartCallback;
  final Function(Map<String, dynamic>) removeFromFavoritesCallback;
  final VoidCallback goToCartCallback;

  const FavoritesScreen({
    super.key,
    required this.favoriteList,
    required this.addToCartCallback,
    required this.removeFromFavoritesCallback,
    required this.goToCartCallback,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final Set<String> _favoriteIds = {};
  final Map<String, double> _scaleMap = {}; 

  @override
  void initState() {
    super.initState();
    for (var product in widget.favoriteList) {
      _favoriteIds.add(product['name']);
      _scaleMap[product['name']] = 1.0;
    }
  }

  void _animateCartIcon(String productName) {
    setState(() {
      _scaleMap[productName] = 1.5; 
    });
    Future.delayed(Duration(milliseconds: 150), () {
      setState(() {
        _scaleMap[productName] = 1.0; 
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E1D3),
        elevation: 0,
        title: Text(
          "My Favorites",
          style: GoogleFonts.farsan(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown[600],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.brown),
            onPressed: widget.goToCartCallback,
          ),
        ],
      ),
      body: widget.favoriteList.isEmpty
          ? Center(
              child: Text(
                "No favorites yet",
                style: GoogleFonts.farsan(
                  fontSize: 20,
                  color: Colors.brown[400],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: widget.favoriteList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final product = widget.favoriteList[index];
                final isFavorite = _favoriteIds.contains(product['name']);
                return Container(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.asset(
                                product['image']!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                  widget.addToCartCallback(product);
                                  _animateCartIcon(product['name']!);
                                },
                                child: AnimatedScale(
                                  scale: _scaleMap[product['name']]!,
                                  duration: const Duration(milliseconds: 150),
                                  child: CircleAvatar(
                                    radius: 18,
                                    backgroundColor:
                                        Colors.white.withOpacity(0.8),
                                    child: const Icon(
                                      Icons.shopping_cart,
                                      color: Colors.brown,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name']!,
                              style: GoogleFonts.farsan(
                                fontSize: 16,
                                color: Colors.brown[700],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product['price']!,
                              style: GoogleFonts.farsan(
                                fontSize: 14,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (isFavorite) {
                                        _favoriteIds.remove(product['name']);
                                        widget.removeFromFavoritesCallback(
                                            product);
                                      } else {
                                        _favoriteIds.add(product['name']);
                                      }
                                    });
                                  },
                                  child: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color:
                                        isFavorite ? Colors.red : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
