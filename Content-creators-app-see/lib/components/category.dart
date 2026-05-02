import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  Category({super.key, this.text, this.color, this.onTaped});
  String? text;
  Color? color;
  Function()? onTaped;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTaped,
      child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF461c68),
            borderRadius: BorderRadiusDirectional.circular(45.0),
          ),
          width: 260.0,
          height: 70.0,
          constraints: const BoxConstraints.tightFor(
            width: 260.0,
            height: 70.0,
          ),
          padding:
              const EdgeInsets.only(left: 70, right: 70, top: 20, bottom: 20),
          child: const Column(children: [
            Text(
              'Login & Subscribe',
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ])),
    );
  }
}
