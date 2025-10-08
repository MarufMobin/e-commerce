import 'package:e_commerce/controller/product_controller.dart';
import 'package:e_commerce/widgets/product_card.dart';
import 'package:flutter/material.dart';

class ECommerce extends StatefulWidget {
  const ECommerce({super.key});

  @override
  State<ECommerce> createState() => _ECommerceState();
}

class _ECommerceState extends State<ECommerce> {
  // Product Api are calling here
  final ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    setState(() {
      productController.fetchProducts();
    });
  }

  // Dialog Box are code start here
  void productDialog() {
    TextEditingController _productNameTEController = TextEditingController();
    TextEditingController _productQTYTEController = TextEditingController();
    TextEditingController _productImageTEController = TextEditingController();
    TextEditingController _productUnitPriceTEController =
        TextEditingController();
    TextEditingController _productTotalPriceTEController =
        TextEditingController();

    // Show Dialog box code are here
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Product'),

        // Add Product Fields Are here
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Product Name'),
              controller: _productNameTEController,
            ),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Product Image'),
              controller: _productImageTEController,
            ),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Product Quantity'),
              controller: _productQTYTEController,
            ),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Product Unit Price'),
              controller: _productUnitPriceTEController,
            ),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Total Price'),
              controller: _productTotalPriceTEController,
            ),
            SizedBox(height: 16),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Close'),
                ),
                SizedBox(width: 5),
                ElevatedButton(onPressed: () {}, child: Text('Add Product')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: _buildFloatingActionButton(),
      body: GridView.builder(
        itemCount: 10,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          childAspectRatio: 0.6,
        ),
        itemBuilder: (context, index) {
          return ProductCard(
            onEdit: () {
              productDialog();
            },
            onDelete: () {},
          );
        },
      ),
    );
  }

  // Floating Action Button Are here
  FloatingActionButton _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => productDialog(),
      child: Icon(Icons.add),
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    );
  }

  // App Bar are here
  AppBar _buildAppBar() {
    return AppBar(
      title: Text(
        'ZulZana Commerce',
        style: TextStyle(color: Colors.white, fontSize: 24),
      ),
      backgroundColor: Colors.green,
      centerTitle: true,
    );
  }
}
