import 'package:dio/dio.dart';
import 'package:flutter_application_1/Modal/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.request('https://fakestoreapi.com/products');
    List<Product> ls = [];
    if (response.statusCode == 200) {
      List data = response.data;
      ls = data.map((x) => Product.fromJson(x)).toList();
    } else {
      print("lỗi ");
    }
    return ls;
  }
}

var test_api = API();
