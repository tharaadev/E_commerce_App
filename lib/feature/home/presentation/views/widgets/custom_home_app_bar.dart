import 'package:e_commerce/core/helper_function/get_user.dart';
import 'package:e_commerce/core/widgets/notification_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: NotificationWidget(),
      //******************************** */
      leading: SvgPicture.asset('assets/images/boy.svg'),
      title: Text("صباح الخير...!",style: TextStyle(
           fontWeight: FontWeight.normal,
    fontSize: 16,
    color: Color(0xFF949D9E)
      ),),
      subtitle: Text(getUser().name,textAlign: TextAlign.right,
      style: TextStyle(
          fontWeight: FontWeight.bold,
    fontSize: 16,
      ),),

    );
  }
}