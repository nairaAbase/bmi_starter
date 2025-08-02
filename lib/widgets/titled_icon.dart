import 'package:flutter/material.dart';

class TitledIcon extends StatelessWidget {
  const TitledIcon({super.key, required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
                        children: [
                          Icon(icon,size: 100,),
                          Text(title,style: TextStyle(fontWeight: FontWeight.w300,fontSize: 15),)
                        ],
                      );
  }
}