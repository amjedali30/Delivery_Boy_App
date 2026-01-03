import 'package:flutter/material.dart';
import '../model/deliveryBoyModel.dart';
import '../model/orderModel.dart';
import '../service/deliveryData.dart';
import '../service/sharedPrefrence.dart';

class OrderProvider extends ChangeNotifier {
  List<OrderModel> _orders = [];
  OrderModel? _selectedOrder;

  List<OrderModel> get orders => _orders;
  OrderModel? get selectedOrder => _selectedOrder;
  final SharedPref _pref = SharedPref();
  void setOrders(List<OrderModel> list) {
    _orders = list;
    notifyListeners();
  }

  void getOrderById(String orderId) {
    try {
      _selectedOrder = _orders.firstWhere((o) => o.orderId == orderId);
    } catch (e) {
      _selectedOrder = null;
    }
    notifyListeners();
  }

  void clearSelectedOrder() {
    _selectedOrder = null;
    notifyListeners();
  }

  Future<void> fetchOrder() async {
    notifyListeners();

    final token = await _pref.getToken();

    if (token == null) {
      _orders = [];

      notifyListeners();
      return;
    }

    try {
      final deliveryBoyJson = mockDeliveryBoyList.firstWhere(
        (e) => e['token'] == token,
      );

      final deliveryBoy = DeliveryBoyModel.fromJson(deliveryBoyJson);

      _orders = deliveryBoy.assignedOrders;
    } catch (e) {
      _orders = [];
    }

    notifyListeners();
  }

  Future<void> fetchOrderSuccess() async {
    notifyListeners();

    final token = await _pref.getToken();

    if (token == null) {
      _orders = [];

      notifyListeners();
      return;
    }

    try {
      final deliveryBoyJson = mockDeliveryBoyList.firstWhere(
        (e) => e['token'] == token,
      );

      final deliveryBoy = DeliveryBoyModel.fromJson(deliveryBoyJson);

      _orders = deliveryBoy.assignedOrders;
      print(_orders);
    } catch (e) {
      _orders = [];
    }

    notifyListeners();
  }

  Future<void> OrderStatusUpdate(OrderStatus status, String orderId) async {
    final index = _orders.indexWhere((o) => o.orderId == orderId);
    if (index == -1) return;
    final oldOrder = _orders[index];
    final token = await _pref.getToken();
    final updatedOrder = OrderModel(
      orderId: oldOrder.orderId,
      status: status,
      orderDate: oldOrder.orderDate,
      deliveredAt: status == OrderStatus.delivered
          ? DateTime.now()
          : oldOrder.deliveredAt,
      customer: oldOrder.customer,
      items: oldOrder.items,
      payment: oldOrder.payment,
      deliveryInfo: oldOrder.deliveryInfo,
    );
    _orders[index] = updatedOrder;

    if (_selectedOrder?.orderId == orderId) {
      _selectedOrder = updatedOrder;
    }
    print(_selectedOrder!.status);
    updateMockOrderStatus(token!, orderId, status);
    notifyListeners();
  }
}
