import 'package:dio/dio.dart';
import 'package:flutter_nhom6_bai1/model/product.dart';

class API {
  Future<List<Product>> getAPIProduct() async {
    var dio = Dio();
    var response = await dio.request('https://fakestoreapi.com/products');
    List<Product> lsProduct = [];
    if (response.statusCode == 200) {
      List ls = response.data;
      lsProduct = ls.map((json)=>Product.fromJson(json)).toList();
    } else {
      print('loi roi anh oi');
    }
    return lsProduct;
  }
}

// Đăng nhập với API dummyjson
Future<Map<String, dynamic>?> loginAPI(String username, String password) async {
  var dio = Dio();
  try {
    var response = await dio.post(
      'https://dummyjson.com/auth/login',
      data: {
        'username': username,
        'password': password,
      },
      options: Options(headers: {'Content-Type': 'application/json'}),
    );
    if (response.statusCode == 200) {
      return response.data;
    }
  } catch (e) {
    // Có thể log lỗi ở đây
  }
  return null;
}

var test_api = API();
