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
  String Operator = "";
  String ShowVal = "0";
  String Value_num = "";
  int result = 0;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "7";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "8";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "9";
                      ShowVal = NumText2;
                     }
                    });
                  },
                  child: Text("9",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    Operator = "+";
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "4";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "5";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "6";
                      ShowVal = NumText2;
                     }
                    });
                  },
                  child: Text("6",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    Operator = "-";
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "1";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "2";
                      ShowVal = NumText2;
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "3";
                      ShowVal = NumText2;
                     }
                    });
                  },
                  child: Text("3",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    Operator = "*";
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
                     ShowVal = "0";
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
                      ShowVal = NumText;
                     } else {
                      NumText2 += "0";
                      ShowVal = NumText2;
                     }
                    });
                  },
                  child: Text("0",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    if(NumText == "" || NumText2 == "")return;
                    if(Operator == "+"){
                      result = int.parse(NumText) + int.parse(NumText2);
                    }
                    ShowVal = result.toString();
                  },
                  child: Text("=",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
                FloatingActionButton(
                  onPressed: () {
                    Operator = "/";
                  },
                  child: Text("÷",style: TextStyle(fontSize: 30))
                  ),
                SizedBox(width: 20,), 
              ],
            )
          ],
      ),),
    );
  }
}