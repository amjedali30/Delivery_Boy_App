class OrderModel {
  final String orderId;
  final OrderStatus status;
  final DateTime orderDate;

  final DateTime? deliveredAt;
  final Customer customer;
  final List<OrderItem> items;
  final Payment payment;
  final DeliveryInfo? deliveryInfo;

  OrderModel({
    required this.orderId,
    required this.status,
    required this.orderDate,
    this.deliveredAt,
    required this.customer,
    required this.items,
    required this.payment,
    this.deliveryInfo,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'],
      status: orderStatusFromString(json['status']),
      orderDate: DateTime.parse(json['orderDate']),
      deliveredAt: json['deliveredAt'] != null
          ? DateTime.parse(json['deliveredAt'])
          : null,
      customer: Customer.fromJson(json['customer']),
      items: (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
      payment: Payment.fromJson(json['payment']),
      deliveryInfo: json['delivery'] != null
          ? DeliveryInfo.fromJson(json['delivery'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'status': status.name,
        'orderDate': orderDate.toIso8601String(),
        'deliveredAt': deliveredAt?.toIso8601String(),
        'customer': customer.toJson(),
        'items': items.map((e) => e.toJson()).toList(),
        'payment': payment.toJson(),
        'delivery': deliveryInfo?.toJson(),
      };
}

class DeliveryInfo {
  final DateTime expectedTime;
  final double lat;
  final double lng;

  DeliveryInfo({
    required this.expectedTime,
    required this.lat,
    required this.lng,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryInfo(
      expectedTime: DateTime.parse(json['expectedTime']),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'expectedTime': expectedTime.toIso8601String(),
        'lat': lat,
        'lng': lng,
      };
}

class Payment {
  final String method;
  final double amount;
  final bool paid;

  Payment({
    required this.method,
    required this.amount,
    required this.paid,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      method: json['method'],
      amount: (json['amount'] as num).toDouble(),
      paid: json['paid'],
    );
  }

  Map<String, dynamic> toJson() => {
        'method': method,
        'amount': amount,
        'paid': paid,
      };
}

class Customer {
  final String name;
  final String phone;
  final String address;

  Customer({
    required this.name,
    required this.phone,
    required this.address,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'address': address,
      };
}

class OrderItem {
  final String productId;
  final String name;
  final int quantity;
  final double price;

  OrderItem({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'],
      name: json['name'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'name': name,
        'quantity': quantity,
        'price': price,
      };
}

enum OrderStatus {
  assigned,
  pickedUp,
  outForDelivery,
  delivered,
  cancelled,
}

OrderStatus orderStatusFromString(String status) {
  return OrderStatus.values.firstWhere(
    (e) => e.name == status,
    orElse: () => OrderStatus.assigned,
  );
}

String orderStatusText(OrderStatus status) {
  switch (status) {
    case OrderStatus.assigned:
      return "Assigned";
    case OrderStatus.pickedUp:
      return "Picked Up";
    case OrderStatus.outForDelivery:
      return "Out for Delivery";
    case OrderStatus.delivered:
      return "Delivered";
    case OrderStatus.cancelled:
      return "Cancelled";
  }
}
