class ProductModel {
  final int id;
  final String name;
  final String desc;
  final String image;
  final String rate;
  final String price;

  ProductModel({
    required this.id,
    required this.name,
    required this.desc,
    required this.image,
    required this.rate,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      desc: json['description'],
      image: json['image'],
      rate: json['rating'],
      price: json['price'],
    );
  }
}
