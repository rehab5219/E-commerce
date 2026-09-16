class CartItem {
  int? itemProductId;
  String? itemProductName;
  String? itemProductImage;
  double? itemProductPrice;
  int? quantity;

  CartItem({
    this.itemProductId,
    this.itemProductName,
    this.itemProductImage,
    this.itemProductPrice,
    this.quantity,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      itemProductId: json['id'] as int?,
      itemProductName: json['title'] as String?,
      itemProductImage: json['thumbnail'] as String?,
      itemProductPrice: (json['price'] as num?)?.toDouble(),
      quantity: json['quantity'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': itemProductId,
      'title': itemProductName,
      'thumbnail': itemProductImage,
      'price': itemProductPrice,
      'quantity': quantity,
    };
  }
}
