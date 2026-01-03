import 'package:delivery_boy_app/model/orderModel.dart';
import 'package:delivery_boy_app/provider/authProvider.dart';
import 'package:delivery_boy_app/provider/orderProvider.dart';
import 'package:delivery_boy_app/view/authScreen.dart';
import 'package:delivery_boy_app/view/orderHistory.dart';
import 'package:delivery_boy_app/view/profile.dart';
import 'package:delivery_boy_app/view/singleOrder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Dashboardscreen extends StatefulWidget {
  const Dashboardscreen({super.key});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}

class _DashboardscreenState extends State<Dashboardscreen> {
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
        title: Text("Dashboard"),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()));
            },
            child: Icon(Icons.person),
          ),
          SizedBox(width: 20),
          InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (ctx) {
                    return AlertDialog(
                      title: const Text("Logout"),
                      content: const Text("Are you sure you want to logout?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(ctx).pop(); // close dialog
                          },
                          child: const Text("Cancel"),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          onPressed: () {
                            Provider.of<AuthProvider>(context, listen: false)
                                .logout();
                            Navigator.of(ctx).pop();

                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => AuthScreen()));
                          },
                          child: const Text("Logout"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Icon(Icons.logout))
        ],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Orderhistory(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Order History"),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Your Order"),
            ),
            Consumer<OrderProvider>(builder: (context, orderData, _) {
              if (orderData.orders!.isEmpty) return Container();

              List<OrderModel> orders = orderData.orders;

              return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.separated(
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                      itemCount: orders.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final dt = orders[index].deliveryInfo!.expectedTime;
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

                            //   Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => SingleOrderDetails(
                            //       order: orders[index],
                            //     ),
                            //   ),
                            // );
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
                                        "Time: ${dt.day}-${dt.month}-${dt.year}  "
                                        "${dt.hour.toString().padLeft(2, '0')}:"
                                        "${dt.minute.toString().padLeft(2, '0')}",
                                      )
                                    ],
                                  ),
                                  Text(
                                      "Customer Name :${orders[index].customer.name}"),
                                  Text(
                                      "Customer Address ${orders[index].customer.address}"),
                                  Text(
                                      "Order Status ${orderStatusText(orders[index].status)}")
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
