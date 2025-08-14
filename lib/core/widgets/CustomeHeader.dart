import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign align;

  const CustomHeader({
    Key? key,
    required this.title,
    this.fontSize = 30.0,
    this.color = Colors.white,
    this.fontWeight = FontWeight.bold,
    this.align = TextAlign.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: align,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }
}

// Widget header({
//   required String title,
//   double fontsize = 30,
//   Color color = Colors.white,
//   FontWeight fontWeight = FontWeight.bold,
//   TextAlign align = TextAlign.center,
//   FontStyle fontstyle = FontStyle.normal,
// }) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 20.0),
//     child: Text(
//       title,
//       textAlign: align,
//       style: TextStyle(
//         fontSize: fontsize,
//         fontWeight: fontWeight,
//         color: color,
//         fontStyle: fontstyle,
//       ),
//     ),
//   );
// }
