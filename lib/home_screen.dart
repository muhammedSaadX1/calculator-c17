import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'CalculatorBtn.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";

  @override
  State<StatefulWidget> createState() {
   return HomeScreenState();
  }

}

class HomeScreenState extends State<HomeScreen>{
  String resultText = '';
  @override
  Widget build(BuildContext context) {
    print('rebuild');
    return Scaffold(
      backgroundColor: Color(0xff17181A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    children: [
                      Text("$savedNumber $savedOperator",style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                          color: Colors.grey
                      ),),
                      SizedBox(height: 5,),
                      Text(resultText,style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 48,
                          color: Colors.white
                      ),),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(children: [
                  Expanded(
                    child: Row(
                      children: [
                        CalculatorBtn(title: "Ac",backColor: Color(0xff616161),textColor: Colors.white,onClicked: clearCalculator,),
                        CalculatorBtn(title: "",textColor: Colors.white,backColor:Color(0xff616161,),onClicked: onDigitClick,),
                        CalculatorBtn(textColor: Colors.white,title: "/",backColor: Color(0xff005DB2),onClicked: onOperatorClick,),
                        CalculatorBtn(textColor: Colors.white,title: "*",backColor: Color(0xff005DB2),onClicked: onOperatorClick,),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        CalculatorBtn(title: "7",onClicked: onDigitClick,),
                        CalculatorBtn(title: "8",onClicked: onDigitClick,),
                        CalculatorBtn(title: "9",onClicked: onDigitClick,),
                        CalculatorBtn(textColor: Colors.white,title: "-",backColor: Color(0xff005DB2),onClicked: onOperatorClick,),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(children: [
                            Expanded(
                              child: Row(
                                children: [
                                  CalculatorBtn(title: "4",onClicked: onDigitClick,),
                                  CalculatorBtn(title: "5",onClicked: onDigitClick,),
                                  CalculatorBtn(title: "6",onClicked: onDigitClick,),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  CalculatorBtn(title: "1",onClicked: onDigitClick,),
                                  CalculatorBtn(title: "2",onClicked: onDigitClick,),
                                  CalculatorBtn(title: "3",onClicked: onDigitClick,),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  CalculatorBtn(title: "0",flex: 2,onClicked: onDigitClick,),
                                  CalculatorBtn(title: ".",onClicked: onDigitClick,),
                                ],
                              ),
                            ),
                          ],),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              CalculatorBtn(title: "+",textColor: Colors.white,backColor: Color(0xff005DB2),onClicked: onOperatorClick,),
                              CalculatorBtn(title: "=",textColor: Colors.white,backColor: Color(0xff29A8FF),onClicked: onEqualClick,),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],),
              )
            ],
          ),
        ),
      ),
    );
  }
  // lhs operator rhs
  String savedNumber = "";
  String savedOperator = "";
  //
  // savednumber 13
  // savedoperator -

  double calculate(double lhs,double rhs,String operator){
    if(operator =="+"){
      return lhs + rhs;
    } else if(operator =="-"){
      return lhs - rhs;
    }else if(operator =="*"){
      return lhs * rhs;
    }else{
      return lhs / rhs;
    }
  }
  void onEqualClick(String equalOperator){
    if(savedNumber.isNotEmpty){
      if(resultText.isEmpty){
        setState(() {
          resultText = savedNumber;
          savedNumber = '';
          savedOperator = '';
        });
      }else{
        double result = calculate(double.parse(savedNumber), double.parse(resultText), savedOperator);
        setState(() {
          resultText = result.toInt().toString();
          savedNumber = '';
          savedOperator = '';
        });
      }
    }
  }
  void clearCalculator(String clear){
    resultText = '';
    savedNumber = '';
    savedOperator = '';
    setState(() {

    });
  }
  void onOperatorClick(String operator){
    if(savedOperator.isEmpty){
      setState(() {
        savedNumber = resultText;
        savedOperator = operator;
        resultText = "";
      });
    }else{
      double result = calculate(double.parse(savedNumber), double.parse(resultText), savedOperator);
      setState(() {
        savedOperator = operator;
        savedNumber = result.toString();
        resultText = "";
      });
    }
  }
  void onDigitClick(String title){
    setState(() {
      resultText+=title;
    });
  }
}
