import 'dart:convert'; // jsonDecode için gerekli
import 'package:http/http.dart' as http; // http paketi için gerekli
import '../models/product_model.dart'; // Modeli tanıması için gerekli

class ApiService {
  // Fake Store API Ürünler Adresi
  final String url = "https://fakestoreapi.com/products";

  Future<List<ProductModel>> fetchProducts() async {
    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // API doğrudan liste [{}, {}] döndürdüğü için List olarak decode ediyoruz
        List<dynamic> jsonBody = jsonDecode(response.body);
        return ProductModel.fromJsonList(jsonBody);
      } else {
        print("API Hatası: ${response.statusCode}");
        return []; // Hata varsa boş liste dön
      }
    } catch (e) {
      print("Bağlantı Hatası: $e");
      return []; // Hata varsa boş liste dön
    }
  }
}
