import 'package:delivery_boy_app/provider/authProvider.dart';
import 'package:delivery_boy_app/provider/orderProvider.dart';
import 'package:delivery_boy_app/view/dashBoardScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  TextEditingController phoneCntrl = TextEditingController();
  TextEditingController otpCntrl = TextEditingController();
  bool isSubmit = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Delivery App"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              Text("Login"),
              SizedBox(height: 20),
              Text("Phone Number"),
              TextField(
                controller: phoneCntrl,
              ),
              SizedBox(height: 20),
              Text("OTP"),
              TextField(
                controller: otpCntrl,
              ),
              SizedBox(height: 20),
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return ElevatedButton(
                    onPressed: auth.isLoading
                        ? null
                        : () async {
                            await auth.deliveryBoyLogin(
                              phoneCntrl.text.trim(),
                              otpCntrl.text.trim(),
                            );

                            if (auth.errorMessage != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(auth.errorMessage!),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              auth.clearError();
                            }

                            if (auth.isLogged) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => Dashboardscreen(),
                                ),
                              );
                              Provider.of<OrderProvider>(context, listen: false)
                                  .setOrders(auth.authUser!.assignedOrders);
                            }
                          },
                    child: auth.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text("Login"),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
