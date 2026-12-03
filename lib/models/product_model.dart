class ProductModel {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class ProductList {
  final bool status;
  final String message;
  final List<ProductModel> products;

  ProductList({
    required this.status,
    required this.message,
    required this.products,
  });

  factory ProductList.fromJson(Map<String, dynamic> json) {
    final temp = json["data"]
        .map<ProductModel>(
          (item) => ProductModel(
            id: item["id"] ?? 0,
            name: item["name"] ?? '',
            price: item["price"] ?? 0,
            image: item["image"] ?? '',
            description: item["description"] ?? '',
          ),
        )
        .toList();

    return ProductList(
      status: json["status"],
      message: json["message"],
      products: temp,
    );
  }
}
