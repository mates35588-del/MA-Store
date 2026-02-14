class ProductModel {
  int? id;
  String? title; // Fake Store'da 'name' yerine 'title' var
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;

  ProductModel({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    // Fiyat bazen int (10), bazen double (10.5) gelebilir, güvenli çeviri:
    price = (json['price'] is int)
        ? (json['price'] as int).toDouble()
        : json['price'];
    description = json['description'];
    category = json['category'];
    image = json['image'];
    rating = json['rating'] != null ? Rating.fromJson(json['rating']) : null;
  }

  // Listeyi serviste kolayca çevirmek için yardımcı metot
  static List<ProductModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((item) => ProductModel.fromJson(item)).toList();
  }
}

class Rating {
  double? rate;
  int? count;

  Rating({this.rate, this.count});

  Rating.fromJson(Map<String, dynamic> json) {
    rate = (json['rate'] is int)
        ? (json['rate'] as int).toDouble()
        : json['rate'];
    count = json['count'];
  }
}
