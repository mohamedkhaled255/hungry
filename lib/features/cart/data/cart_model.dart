import 'package:hungry/features/cart/widgets/cart_item.dart';

class CartModel {
  final int productId;
  final int qty;
  final double spicy;
  final List<int> toppings;
  final List<int> options;

  CartModel({
    required this.productId,
    required this.qty,
    required this.spicy,
    required this.toppings,
    required this.options,
  });

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "quantity": qty,
    "spicy": spicy,
    "toppings": toppings,
    "side_options": options,
  };
}

class CartRequestModel {
  final List<CartModel> items;

  CartRequestModel({required this.items});

  Map<String, dynamic> toJson() => {
    "items": items.map((e) => e.toJson()).toList(),
  };
}

/////////////////////////////////////
class GetCartResponse {
  final int code;
  final String message;
  final CartData cartData;

  GetCartResponse({
    required this.code,
    required this.message,
    required this.cartData,
  });

  factory GetCartResponse.fromJson(Map<String, dynamic> json) {
    return GetCartResponse(
      code: json["code"],
      message: json["message"],
      cartData: CartData.fromJson(json["data"]),
    );
  }
}

class CartData {
  final int id;
  final String totalPrice;
  final List<CartItemModel> items;

  CartData({required this.id, required this.totalPrice, required this.items});

  factory CartData.fromJson(Map<String, dynamic> json) {
    return CartData(
      id: json['id'],
      totalPrice: json['total_price'],
      //items: json['items'],
      items: List<CartItemModel>.from(json["items"].map((x) => CartItemModel.fromJson(x))),
    );
  }
}

class CartItemModel {
  int itemId;
  int productId;
  String name;
  String image;
  int quantity;
  String price;
  dynamic spicy;
  List<SideOption> toppings;
  List<SideOption> sideOptions;

  CartItemModel({
    required this.itemId,
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
    itemId: json["item_id"],
    productId: json["product_id"],
    name: json["name"],
    image: json["image"],
    quantity: json["quantity"],
    price: json["price"],
    spicy: json["spicy"],
    toppings: List<SideOption>.from(
      json["toppings"].map((x) => SideOption.fromJson(x)),
    ),
    sideOptions: List<SideOption>.from(
      json["side_options"].map((x) => SideOption.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "item_id": itemId,
    "product_id": productId,
    "name": name,
    "image": image,
    "quantity": quantity,
    "price": price,
    "spicy": spicy,
    "toppings": List<dynamic>.from(toppings.map((x) => x.toJson())),
    "side_options": List<dynamic>.from(sideOptions.map((x) => x.toJson())),
  };
}

class SideOption {
  int id;
  String name;
  String image;

  SideOption({required this.id, required this.name, required this.image});

  factory SideOption.fromJson(Map<String, dynamic> json) =>
      SideOption(id: json["id"], name: json["name"], image: json["image"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name, "image": image};
}
