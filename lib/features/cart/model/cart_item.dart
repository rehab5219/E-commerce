class CartItem {
  int? itemProductId;
  String? itemProductName;
  String? itemProductImage;
  String? itemProductPrice;
  // If you need product, quantity, addedAt, define them here or remove from constructor if not needed

  CartItem({
    this.itemProductId,
    this.itemProductName,
    this.itemProductImage,
    this.itemProductPrice,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    itemProductId: json['item_product_id'] as int?,
    itemProductName: json['item_product_name'] as String?,
    itemProductImage: json['item_product_image'] as String?,
    itemProductPrice: json['item_product_price'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'item_product_id': itemProductId,
    'item_product_name': itemProductName,
    'item_product_image': itemProductImage,
    'item_product_price': itemProductPrice,
  };
}