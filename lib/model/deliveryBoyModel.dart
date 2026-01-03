import 'orderModel.dart';

class DeliveryBoyModel {
  final String id;
  final String name;
  final String phone;
  final String token;
  final String otp;
  final String vehicleType;
  final String vehicleNumber;
  final String currentStatus;
  final List<OrderModel> assignedOrders;

  DeliveryBoyModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.token,
    required this.otp,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.currentStatus,
    required this.assignedOrders,
  });

  factory DeliveryBoyModel.fromJson(Map<String, dynamic> json) {
    return DeliveryBoyModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      token: json['token'],
      otp: json["otp"],
      vehicleType: json['vehicleType'],
      vehicleNumber: json['vehicleNumber'],
      currentStatus: json['currentStatus'],
      assignedOrders: (json['assignedOrders'] as List)
          .map((e) => OrderModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'token': token,
        'otp': otp,
        'vehicleType': vehicleType,
        'vehicleNumber': vehicleNumber,
        'currentStatus': currentStatus,
        'assignedOrders': assignedOrders.map((e) => e.toJson()).toList(),
      };
}
