import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/network/urls.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductController {
  List<Data> products = [];

  //When i get call the Fetch Product then the api hit and store data products List
  Future<void> fetchProducts() async {
    final response = await http.get(Uri.parse(Urls.readProduct));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      products = model.data ?? [];
    } else {
      throw Exception('Some thing Went Wrong');
    }
  }

  // Delete Product Code are here
  Future<bool> deleteProduct(String productId) async {
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));
    if (response.statusCode == 200) {
      fetchProducts();
      return true;
    } else {
      return false;
    }
  }

  // Product Create Related Code are here
  Future<void> createProduct(
    String productName,
    String img,
    int qty,
    int unitePrice,
    int totalPrice,
    bool isUpdate,
    String? productId,
  ) async {
    final response = await http.post(
      Uri.parse(isUpdate ? Urls.updateProduct(productId!) : Urls.createProduct),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "ProductName": productName,
        "ProductCode": DateTime.now().microsecondsSinceEpoch,
        "Img": img,
        "Qty": qty,
        "UnitPrice": unitePrice,
        "TotalPrice": totalPrice,
      }),
    );

    // Navigation after Create Product
    if (response.statusCode == 201) {
      fetchProducts();
    }
  }

  // product Update Related work are here
}
