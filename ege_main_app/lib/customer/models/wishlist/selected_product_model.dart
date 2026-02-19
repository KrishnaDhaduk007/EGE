class SelectedProduct {
  final String id;
  int quantity;

  SelectedProduct({
    required this.id,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'product': id,
      'quantity': quantity,
    };
  }

  factory SelectedProduct.fromJson(Map<String, dynamic> json) {
    return SelectedProduct(
      id: json['product'],
      quantity: json['quantity'],
    );
  }
}
