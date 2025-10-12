import 'package:e_commerce/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  // On Click Function are here
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final Data product;

  const ProductCard({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 10),
          // Only product Image related work are here
          Container(
            height: 140,
            child: Image.network(
              height: 140,
              fit: BoxFit.cover,
              'https://assets.swappie.com/cdn-cgi/image/width=600,height=600,fit=contain,format=auto/swappie-iphone-15-pro-max-natural-titanium-back.png?v=c9cac115',
            ),
          ),

          // Product Details and action related work are here
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  'Product Name : ${product.productName}',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Price: ${product.totalPrice} | QTY: ${product.qty}',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          // Action Button are here
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: onEdit,
                  icon: Icon(Icons.edit, color: Colors.blue),
                ),
                SizedBox(width: 5),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
