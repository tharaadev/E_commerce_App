import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotificationWidget extends StatefulWidget {
  const NotificationWidget({super.key});

  @override
  State<NotificationWidget> createState() => _NotificationWidgetState();
}

class _NotificationWidgetState extends State<NotificationWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
       padding: EdgeInsets.all(12),
        decoration: ShapeDecoration(shape: OvalBorder(),
        color: Color(0xFFEEF8ED)
        ),
        child: SvgPicture.asset('assets/images/notification.svg'),
      );
  }
}