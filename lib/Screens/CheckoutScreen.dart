import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/services.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Map<String, dynamic>> selectedProducts;
  final double totalPrice;

  const CheckoutScreen({
    super.key,
    required this.selectedProducts,
    required this.totalPrice,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int currentStep = 0;
  bool showAllProducts = false;


  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  Country? selectedCountry;


  String paymentMethod = '';
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  bool saveCard = false;

  bool validateDeliveryStep() {
    if (_fullNameController.text.isEmpty ||
        !RegExp(r'^[a-zA-Z\s]+$').hasMatch(_fullNameController.text)) {
      _showError("Please enter a valid full name (letters only).");
      return false;
    }
    if (_phoneController.text.isEmpty ||
        !RegExp(r'^[0-9]+$').hasMatch(_phoneController.text)) {
      _showError("Please enter a valid phone number (numbers only).");
      return false;
    }
    if (_addressController.text.isEmpty) {
      _showError("Please enter your delivery address.");
      return false;
    }
    if (selectedCountry == null) {
      _showError("Please select your country.");
      return false;
    }
    return true;
  }

  bool validatePaymentStep() {
    if (paymentMethod.isEmpty) {
      _showError("Please select a payment method.");
      return false;
    }
    if (!RegExp(r'^[0-9]{16}$').hasMatch(_cardNumberController.text)) {
      _showError("Card number must be 16 digits.");
      return false;
    }
    if (!RegExp(r'^(0[1-9]|1[0-2])\/[0-9]{2}$')
        .hasMatch(_expiryController.text)) {
      _showError("Expiry date must be in MM/YY format.");
      return false;
    }
    if (!RegExp(r'^[0-9]{3}$').hasMatch(_cvvController.text)) {
      _showError("CVV must be 3 digits.");
      return false;
    }
    return true;
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E1D3),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Checkout',
          style: GoogleFonts.farsan(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown[600],
          ),
        ),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            children: [
             
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStepCircle(0, 'Delivery'),
                  Expanded(
                      child:
                          Divider(color: Colors.brown[200], thickness: 2)),
                  _buildStepCircle(1, 'Payment'),
                  Expanded(
                      child:
                          Divider(color: Colors.brown[200], thickness: 2)),
                  _buildStepCircle(2, 'Review'),
                ],
              ),
              const SizedBox(height: 25),
             
              Expanded(
                child: SingleChildScrollView(
                  child: _buildCurrentStep(),
                ),
              ),
              const SizedBox(height: 20),
             
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (currentStep > 0)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                      ),
                      onPressed: () => setState(() => currentStep--),
                      child: const Text('Back',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                    ),
                    onPressed: () {
                     
                      if (currentStep == 0 && !validateDeliveryStep()) return;
                      if (currentStep == 1 && !validatePaymentStep()) return;

                      if (currentStep < 2) {
                        setState(() => currentStep++);
                      } else {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Order Placed'),
                            content: const Text(
                                'Your order has been successfully placed!'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    child: Text(
                      currentStep < 2 ? 'Next' : 'Place Order',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCircle(int step, String title) {
    bool done = currentStep > step;
    bool active = currentStep == step;
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor:
              done || active ? Colors.brown : Colors.brown[100],
          child: Text('${step + 1}',
              style: const TextStyle(color: Colors.white)),
        ),
        const SizedBox(height: 5),
        Text(title,
            style: TextStyle(
                color: Colors.brown[700], fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCurrentStep() {
    switch (currentStep) {
      case 0:
        return _buildDeliveryStep();
      case 1:
        return _buildPaymentStep();
      case 2:
        return _buildReviewStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildDeliveryStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _fullNameController,
          keyboardType: TextInputType.name,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
          ],
          decoration: InputDecoration(
            labelText: 'Full Name',
            hintText: 'Enter your full name',
            prefixIcon: const Icon(Icons.person, color: Colors.brown),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: 'Phone Number',
            hintText: 'Enter your phone number',
            prefixIcon: const Icon(Icons.phone, color: Colors.brown),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        GestureDetector(
          onTap: () => showCountryPicker(
            context: context,
            showPhoneCode: true,
            onSelect: (Country country) =>
                setState(() => selectedCountry = country),
          ),
          child: Container(
            padding:
                const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.brown),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    selectedCountry != null
                        ? '${selectedCountry!.name} (+${selectedCountry!.phoneCode})'
                        : 'Select Country',
                    style: const TextStyle(color: Colors.brown)),
                const Icon(Icons.arrow_drop_down, color: Colors.brown),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _addressController,
          keyboardType: TextInputType.streetAddress,
          decoration: InputDecoration(
            labelText: 'Address',
            hintText: 'Enter your delivery address',
            prefixIcon: const Icon(Icons.home, color: Colors.brown),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Select Payment Method',
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.brown)),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildPaymentOption('Visa', 'images/visa.png'),
            const SizedBox(width: 20),
            _buildPaymentOption('MasterCard', 'images/mastercard.png'),
          ],
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _cardNumberController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 16,
          decoration: InputDecoration(
            counterText: "",
            labelText: 'Card Number',
            hintText: '16-digit card number',
            prefixIcon:
                const Icon(Icons.credit_card, color: Colors.brown),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _expiryController,
                keyboardType: TextInputType.datetime,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9/]')),
                ],
                decoration: InputDecoration(
                  labelText: 'Expiry Date',
                  hintText: 'MM/YY',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _cvvController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 3,
                obscureText: true,
                decoration: InputDecoration(
                  counterText: "",
                  labelText: 'CVV',
                  hintText: '3 digits',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String method, String assetPath) {
    bool selected = paymentMethod == method;
    return GestureDetector(
      onTap: () => setState(() => paymentMethod = method),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(
              color: selected ? Colors.brown : Colors.transparent,
              width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.asset(assetPath, width: 50),
      ),
    );
  }

  Widget _buildReviewStep() {
    int displayCount =
        showAllProducts ? widget.selectedProducts.length : 3;
    bool needToggle = widget.selectedProducts.length > 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Order Summary',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.brown)),
        const SizedBox(height: 10),
        ...widget.selectedProducts.take(displayCount).map((product) {
          double price = double.tryParse(product['price']
                  .replaceAll(RegExp(r'[^0-9.]'), '')) ??
              0.0;
          int quantity = product['quantity'];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    color: Colors.brown.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2))
              ],
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(product['image'],
                    width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(product['name'],
                  style: const TextStyle(color: Colors.brown)),
              subtitle: Text('Quantity: $quantity'),
              trailing: Text(
                  '\$${(price * quantity).toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.brown)),
            ),
          );
        }),
        if (needToggle)
          TextButton(
            onPressed: () =>
                setState(() => showAllProducts = !showAllProducts),
            child: Text(showAllProducts ? 'Show Less' : 'View All',
                style: const TextStyle(color: Colors.brown)),
          ),
        const Divider(color: Colors.brown, thickness: 1),
        Text('Total: \$${widget.totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.brown)),
      ],
    );
  }
}
