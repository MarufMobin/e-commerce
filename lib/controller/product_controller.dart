import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/network/urls.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductController{
  List<Data> products = [];

  Future<void> fetchProducts() async{
    final response = await  http.get(Uri.parse(Urls.readProduct));

    if( response.statusCode == 200 ){
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      products = model.data ?? [];

    }else{
      throw Exception('Some thing Went Wrong');
    }

  }
}