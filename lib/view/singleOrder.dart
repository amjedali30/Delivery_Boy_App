import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/orderModel.dart';
import '../provider/orderProvider.dart';

class SingleOrderDetails extends StatefulWidget {
  final String orderId;

  const SingleOrderDetails({super.key, required this.orderId});

  @override
  State<SingleOrderDetails> createState() => _SingleOrderDetailsState();
}

class _SingleOrderDetailsState extends State<SingleOrderDetails> {
  OrderStatus _selectedStatus = OrderStatus.assigned;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final order = context.read<OrderProvider>().selectedOrder;
    if (order != null) {
      _selectedStatus = order.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, orderProvider, _) {
        final order = orderProvider.selectedOrder;

        if (order == null) {
          return const Scaffold(
            body: Center(child: Text("Order not found")),
          );
        }

        final dt = order.deliveryInfo!.expectedTime;

        return Scaffold(
          appBar: AppBar(title: Text(order.orderId)),
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: ListView(
              children: [
                Text("Order Status: ${orderStatusText(order.status)}"),
                const SizedBox(height: 10),
                Text("Customer Details"),
                Text(order.customer.name),
                Text(order.customer.address),
                Text(order.customer.phone),
                const SizedBox(height: 10),
                Text("Order Items"),
                ...order.items.map(
                  (item) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(border: Border.all()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Item: ${item.name}"),
                        Text("Price: ${item.price}"),
                        Text("Qty: ${item.quantity}"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text("Payment"),
                Text("Amount: ${order.payment.amount}"),
                Text("Method: ${order.payment.method}"),
                Text(order.payment.paid ? "Paid" : "Not Paid"),
                const SizedBox(height: 10),
                Text(
                  "Expected: ${dt.day}-${dt.month}-${dt.year} "
                  "${dt.hour}:${dt.minute.toString().padLeft(2, '0')}",
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        _makePhoneCall(order.customer.phone);
                      },
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(border: Border.all()),
                        child: Icon(Icons.call),
                      ),
                    )),
                    SizedBox(width: 10),
                    Expanded(
                        child: Container(
                      height: 80,
                      decoration: BoxDecoration(border: Border.all()),
                      child: Icon(Icons.location_city),
                    ))
                  ],
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<OrderStatus>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Order Status',
                    border: OutlineInputBorder(),
                  ),
                  items: OrderStatus.values.map((status) {
                    return DropdownMenuItem<OrderStatus>(
                      value: status,
                      child: Text(orderStatusText(status)),
                    );
                  }).toList(),
                  onChanged: order.status == OrderStatus.delivered
                      ? null // 🔒 lock after delivered
                      : (value) {
                          print(value);
                          if (value == null) return;

                          context.read<OrderProvider>().OrderStatusUpdate(
                                value,
                                order.orderId,
                              );
                        },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }
}
