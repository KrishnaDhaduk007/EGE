class WebMyOrderItemModel {
  final String orderName;
  final String status;
  final String productName;
  final String quantity;
  final double price;
  final String imageUrl;

  WebMyOrderItemModel({
    required this.orderName,
    required this.status,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.imageUrl,
  });
}
