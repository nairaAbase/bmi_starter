import 'package:bmi_starter/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ReusableCard extends StatelessWidget {
  const ReusableCard({super.key,required this.child,this.isSelected = false});

  final Widget child;
  // final Color? backgroundColor;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
                    decoration: BoxDecoration(
                      color: isSelected ? kAciveColor : kCardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected ? Border.all(color: Colors.white,width: 1) : null
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: child,
                    ),
                  );
  }
}