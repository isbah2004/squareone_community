import 'package:squareone_community/constants/app_exports.dart';
import 'package:flutter/material.dart';

class DiscountTab extends StatelessWidget {
  const DiscountTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discounts'),
      ),
      body: const Center(
        child: Text('Welcome to the Discount Tab!'),
      ),
    );
  }
}
