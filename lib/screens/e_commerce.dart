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

  Future<void> fetchData() async {
    await productController.fetchProducts();
  }

  @override
  void initState() {
    fetchData();
    super.initState();
  }

  // Dialog Box are code start here
  void productDialog({
    String? id,
    String? name,
    String? img,
    int? qty,
    int? unitPrice,
    int? totalPrice,
    required bool isUpdate,
  }) {
    TextEditingController _productNameTEController = TextEditingController();
    TextEditingController _productQTYTEController = TextEditingController();
    TextEditingController _productImageTEController = TextEditingController();
    TextEditingController _productUnitPriceTEController =
        TextEditingController();
    TextEditingController _productTotalPriceTEController =
        TextEditingController();

    // Update Controller related work are start here
    _productNameTEController.text = name ?? '';
    _productImageTEController.text = img ?? '';
    _productQTYTEController.text = qty != null ? qty.toString() : '0';
    _productImageTEController.text = img ?? '';
    _productUnitPriceTEController.text = unitPrice != null
        ? unitPrice.toString()
        : '0';
    _productTotalPriceTEController.text = totalPrice != null
        ? totalPrice.toString()
        : '0';
    // Update Controller related work are end here

    // Show Dialog box code are here
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isUpdate ? 'Update Product' : 'Add Product'),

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
                ElevatedButton(
                  onPressed: () async {
                    productController.createProduct(
                      _productNameTEController.text,
                      _productImageTEController.text,
                      int.parse(_productQTYTEController.text.trim()),
                      int.parse(_productUnitPriceTEController.text.trim()),
                      int.parse(_productTotalPriceTEController.text.trim()),
                      isUpdate,
                      id,
                    );
                    // Pop the Pop up Form
                    Navigator.pop(context);
                    fetchData();
                    await productController.fetchProducts();
                    setState(() {});
                  },
                  child: Text(isUpdate ? 'Update Product' : 'Add Product'),
                ),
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
        itemCount: productController.products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          childAspectRatio: 0.6,
        ),
        itemBuilder: (context, index) {
          var product = productController.products[index];
          return ProductCard(
            product: product,
            onEdit: () {
              productDialog(
                isUpdate: true,
                name: product.productName,
                img: product.img,
                id: product.sId,
                qty: product.qty,
                totalPrice: product.totalPrice,
                unitPrice: product.unitPrice,
              );
            },
            onDelete: () {
              productController.deleteProduct(product.sId.toString()).then((
                value,
              ) async {
                if (value == true) {
                  await productController.fetchProducts();
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Product Deleted'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Something Wrong'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              });
            },
          );
        },
      ),
    );
  }

  // Floating Action Button Are here
  FloatingActionButton _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => productDialog(isUpdate: false),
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
