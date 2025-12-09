import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "CW2",home: MyHomePage());
  }
}

class MyHomePage  extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>{
  int num = 0;
  String NumText = "";
  String NumText2 = "";
  String Value_num = "0";
  String Operator = "";
  String ShowValue = "0";
  double result = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Calculator")),
      body: Center(
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(Value_num,style: TextStyle(fontSize:40)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "7";
                      Value_num = NumText;
                     } else {
                      NumText2 += "7";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("7",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,),                  
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "8";
                      Value_num = NumText;
                     } else {
                      NumText2 += "8";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("8",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "9";
                      Value_num = NumText;
                     } else {
                      NumText2 += "9";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("9",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     Operator = "+";
                    });
                  },
                  child: Text("+",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "4";
                      Value_num = NumText;
                     } else {
                      NumText2 += "4";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("4",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,),                  
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "5";
                      Value_num = NumText;
                     } else {
                      NumText2 += "5";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("5",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "6";
                      Value_num = NumText;
                     } else {
                      NumText2 += "6";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("6",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     Operator = "-";
                    });
                  },
                  child: Text("-",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "1";
                      Value_num = NumText;
                     } else {
                      NumText2 += "1";
                      Value_num = NumText2;
                     }
                    });
                    },
                  child: Text("1",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,),                  
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "2";
                      Value_num = NumText;
                     } else {
                      NumText2 += "2";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("2",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "3";
                      Value_num = NumText;
                     } else {
                      NumText2 += "3";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("3",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     Operator = "*";
                    });
                  },
                  child: Text("×",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     NumText = "";
                     NumText2 = "";
                     Operator = "";
                     Value_num = "0";
                    });
                  },
                  child: Text("C",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,),                  
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(Operator.isEmpty){
                      NumText += "0";
                      Value_num = NumText;
                     } else {
                      NumText2 += "0";
                      Value_num = NumText2;
                     }
                    });
                  },
                  child: Text("0",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     if(NumText == "" || NumText2 == "")return;
                     if(Operator == "/"){
                      result = double.parse(NumText)/double.parse(NumText2);
                     }
                     else if(Operator == "*"){
                      result = double.parse(NumText)*double.parse(NumText2);
                     }
                     else if(Operator == "+"){
                      result = double.parse(NumText)+double.parse(NumText2);
                     }
                     else if(Operator == "-"){
                      result = double.parse(NumText)-double.parse(NumText2);
                     }
                    Value_num = result.toString();
                    NumText = result.toString();
                    NumText2 = "";
                    });
                  },
                  child: Text("=",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                     Operator = "/";
                    });
                  },
                  child: Text("÷",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
              ],
            )
          ],
        ),
      ),
    );
  }
}