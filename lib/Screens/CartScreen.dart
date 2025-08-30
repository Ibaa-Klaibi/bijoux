import 'package:bijoux/Screens/CheckoutScreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartList;

  const CartScreen({super.key, required this.cartList});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<bool> selectedItems;
  late List<int> quantities;
  double totalPrice = 0.0;

  @override
  void initState() {
    super.initState();
    selectedItems = List<bool>.filled(widget.cartList.length, false);
    quantities = List<int>.filled(widget.cartList.length, 1);
    calculateTotal();
  }

  void calculateTotal() {
    double sum = 0.0;
    for (int i = 0; i < widget.cartList.length; i++) {
      if (selectedItems[i]) {
        String priceString = widget.cartList[i]['price']!;
        double price = double.tryParse(priceString.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
        sum += price * quantities[i];
      }
    }
    setState(() {
      totalPrice = sum;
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
          "My cart",
          style: GoogleFonts.farsan(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown[600],
          ),
        ),
        centerTitle: true,
        leading: const Icon(Icons.settings, color: Colors.brown),
      ),
      body: widget.cartList.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(fontSize: 18, color: Colors.brown),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: widget.cartList.length,
                    itemBuilder: (context, index) {
                      final product = widget.cartList[index];
                      double price = double.tryParse(
                              product['price']!.replaceAll(RegExp(r'[^0-9.]'), '')) ??
                          0.0;
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        margin: const EdgeInsets.only(bottom: 15),
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            children: [
                              Checkbox(
                                value: selectedItems[index],
                                activeColor: Colors.brown,
                                onChanged: (val) {
                                  setState(() {
                                    selectedItems[index] = val!;
                                    calculateTotal();
                                  });
                                },
                              ),
                              const SizedBox(width: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  product['image']!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['name']!,
                                      style: const TextStyle(
                                          color: Colors.brown,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "\$${(price * quantities[index]).toStringAsFixed(2)}",
                                      style: const TextStyle(
                                          color: Colors.black, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF5E1D3),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      icon: const Icon(Icons.remove,
                                          color: Colors.brown, size: 14),
                                      onPressed: () {
                                        if (quantities[index] > 1) {
                                          setState(() {
                                            quantities[index]--;
                                            calculateTotal();
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      quantities[index].toString(),
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.brown),
                                    ),
                                    const SizedBox(width: 4),
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      icon: const Icon(Icons.add,
                                          color: Colors.brown, size: 14),
                                      onPressed: () {
                                        setState(() {
                                          quantities[index]++;
                                          calculateTotal();
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${totalPrice.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                     GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutScreen(
          selectedProducts: widget.cartList
              .asMap()
              .entries
              .where((entry) => selectedItems[entry.key])
              .map((entry) => {
                    'name': entry.value['name'],
                    'price': entry.value['price'],
                    'quantity': quantities[entry.key],
                    'image': entry.value['image'],
                  })
              .toList(),
          totalPrice: totalPrice,
        ),
      ),
    );
  },
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.brown,
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Text(
      "Checkout",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xFFF5E1D3),
      ),
      textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
