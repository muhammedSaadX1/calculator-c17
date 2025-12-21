import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CalculatorBtn extends StatelessWidget {
  String title;
  Color textColor;
  Color backColor;
  int flex;
  void Function(String) onClicked;
  CalculatorBtn(
      {required this.title,
      this.textColor = const Color(0xff29A8FF),
      this.backColor = const Color(0xff303136),
      this.flex = 1,
      required this.onClicked
      });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: InkWell(
        onTap: (){
          onClicked(title);
        },
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 11
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            vertical: 13,
          ),
          decoration: BoxDecoration(
              color: backColor, borderRadius: BorderRadius.circular(16)),
          child:title.isEmpty
              ? SvgPicture.asset('assets/images/delete.svg')
              :Text(
            title,
            style: TextStyle(
                color: textColor, fontWeight: FontWeight.w400, fontSize: 24),
          )
        ),
      ),
    );
  }
}
