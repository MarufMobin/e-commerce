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

  Future<bool> deleteProduct(String productId) async {
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));
    if (response.statusCode == 200) {
      fetchProducts();
      return true;
    } else {
      return false;
    }
  }
}
