import 'package:delivery_boy_app/provider/authProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProfile();
  }

  getProfile() {
    Provider.of<AuthProvider>(context, listen: false).getProfile();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context, listen: false);
    final user = provider.authUser;
    return Scaffold(
      appBar: AppBar(
        title: Text(user!.name),
      ),
      body: Container(
        decoration: BoxDecoration(border: Border.all()),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("User Id :${user.id}"),
              Text("User Name :${user.name}"),
              Text("User Phone Number :${user.phone}"),
            ],
          ),
        ),
      ),
    );
  }
}
