class InvoiceModel {
  final String invoiceNumber;
  final String totalPayment;
  final String purchaseTime;
  final String barcode;
  final List<InvoiceItem> items;
  final String paymentMethod;
  final InvoiceSummary summary;

  InvoiceModel({
    required this.invoiceNumber,
    required this.totalPayment,
    required this.purchaseTime,
    required this.barcode,
    required this.items,
    required this.paymentMethod,
    required this.summary,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      invoiceNumber: json['invoiceNumber'] ?? '',
      totalPayment: json['totalPayment'] ?? '0.00',
      purchaseTime: json['purchaseTime'] ?? '',
      barcode: json['barcode'] ?? '',
      items: (json['items'] as List<dynamic>?)?.map((item) => InvoiceItem.fromJson(item)).toList() ?? [],
      paymentMethod: json['paymentMethod'] ?? '',
      summary: InvoiceSummary.fromJson(json['summary'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'invoiceNumber': invoiceNumber,
      'totalPayment': totalPayment,
      'purchaseTime': purchaseTime,
      'barcode': barcode,
      'items': items.map((item) => item.toJson()).toList(),
      'paymentMethod': paymentMethod,
      'summary': summary.toJson(),
    };
  }
}

class InvoiceItem {
  final String name;
  final String quantity;
  final String price;

  InvoiceItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    return InvoiceItem(
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? '',
      price: json['price'] ?? '0.00',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'quantity': quantity,
      'price': price,
    };
  }
}

class InvoiceSummary {
  final String subtotal;
  final String discount;
  final String subscriptionBenefit;
  final String deliveryFee;
  final String carbonImpact;
  final String orderTotal;

  InvoiceSummary({
    required this.subtotal,
    required this.discount,
    required this.subscriptionBenefit,
    required this.deliveryFee,
    required this.carbonImpact,
    required this.orderTotal,
  });

  factory InvoiceSummary.fromJson(Map<String, dynamic> json) {
    return InvoiceSummary(
      subtotal: json['subtotal'] ?? '0.00',
      discount: json['discount'] ?? '0.00',
      subscriptionBenefit: json['subscriptionBenefit'] ?? '0.00',
      deliveryFee: json['deliveryFee'] ?? '0.00',
      carbonImpact: json['carbonImpact'] ?? '0.00',
      orderTotal: json['orderTotal'] ?? '0.00',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subtotal': subtotal,
      'discount': discount,
      'subscriptionBenefit': subscriptionBenefit,
      'deliveryFee': deliveryFee,
      'carbonImpact': carbonImpact,
      'orderTotal': orderTotal,
    };
  }
}
