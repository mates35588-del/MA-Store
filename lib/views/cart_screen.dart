import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartScreen extends StatefulWidget {
  final Map<String, int> cart; // Sepet verisi (ID -> Adet)
  final List<ProductModel> allProducts; // Tüm ürünlerin listesi

  const CartScreen({super.key, required this.cart, required this.allProducts});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Toplam Tutarı Hesaplayan Fonksiyon
  double get _totalPrice {
    double total = 0;
    widget.cart.forEach((key, value) {
      var product = widget.allProducts.firstWhere(
        (p) => p.id.toString() == key,
      );
      if (product.price != null) {
        total += product.price! * value;
      }
    });
    return total;
  }

  // Ürün Adedini Artır
  void _increaseQty(String id) {
    setState(() {
      widget.cart[id] = (widget.cart[id] ?? 0) + 1;
    });
  }

  // Ürün Adedini Azalt (1 ise siler)
  void _decreaseQty(String id) {
    setState(() {
      if (widget.cart[id]! > 1) {
        widget.cart[id] = widget.cart[id]! - 1;
      } else {
        widget.cart.remove(id);
      }
    });
  }

  // Satın Alma İşlemi (Simülasyon)
  void _checkout() {
    // 1. Sepeti Temizle
    setState(() {
      widget.cart.clear();
    });

    // 2. Onay Mesajı Göster (Dialog)
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Başarılı!"),
        content: const Text("Siparişiniz alındı. Teşekkür ederiz!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // Pencereyi kapat
              Navigator.of(context).pop(); // Ana sayfaya dön
            },
            child: const Text("Tamam"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var cartItems = widget.cart.entries
        .where((element) => element.value > 0)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Sepetim", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Sepetiniz boş",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                String id = cartItems[index].key;
                int count = cartItems[index].value;

                // ID'ye göre ürünü bul
                var product = widget.allProducts.firstWhere(
                  (p) => p.id.toString() == id,
                );

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  color: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        // Resim
                        Image.network(
                          product.image ?? "",
                          width: 60,
                          height: 60,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 15),

                        // İsim ve Fiyat
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "\$${product.price}",
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Artır / Azalt Butonları
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: Colors.red,
                              ),
                              onPressed: () => _decreaseQty(id),
                            ),
                            Text(
                              "$count",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_circle_outline,
                                color: Colors.green,
                              ),
                              onPressed: () => _increaseQty(id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Toplam:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "\$${_totalPrice.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _checkout, // Satın Al Fonksiyonunu Çağır
                      child: const Text(
                        "Satın Al ",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
