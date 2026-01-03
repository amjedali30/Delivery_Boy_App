import 'package:delivery_boy_app/model/orderModel.dart';
import 'package:delivery_boy_app/provider/authProvider.dart';
import 'package:delivery_boy_app/provider/orderProvider.dart';
import 'package:delivery_boy_app/view/singleOrder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Orderhistory extends StatefulWidget {
  const Orderhistory({super.key});

  @override
  State<Orderhistory> createState() => _OrderhistoryState();
}

class _OrderhistoryState extends State<Orderhistory> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<OrderProvider>(context, listen: false).fetchOrder();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order History"),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Deliverd Order"),
            ),
            Consumer<OrderProvider>(builder: (context, orderData, _) {
              if (orderData.orders!.isEmpty) return Container();

              // List<OrderModel> orders = orderData.orders;
              final orders = orderData.orders
                  .where((order) => order.status == OrderStatus.delivered)
                  .toList();
              if (orders.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "No orders found for this status",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }
              return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.separated(
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                      itemCount: orders.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final dt = orders[index].deliveredAt!;
                        return InkWell(
                          onTap: () {
                            Provider.of<OrderProvider>(context, listen: false)
                                .getOrderById(orders[index].orderId);
                            // orderProvider.getOrderById(order.orderId);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SingleOrderDetails(
                                  orderId: orders[index].orderId,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(border: Border.all()),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("OrderId :${orders[index].orderId}"),
                                      Text(
                                        "Delivered Time: ${dt.day}-${dt.month}-${dt.year}  "
                                        "${dt.hour.toString().padLeft(2, '0')}:"
                                        "${dt.minute.toString().padLeft(2, '0')}",
                                      )
                                    ],
                                  ),
                                  Text(
                                      "Customer Name :${orders[index].customer.name}"),
                                  Text(
                                      "Customer Address ${orders[index].customer.address}")
                                ],
                              ),
                            ),
                          ),
                        );
                      }));
            }),
          ],
        ),
      ),
    );
  }
}
