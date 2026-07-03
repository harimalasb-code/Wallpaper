import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget {
   MyApp({super.key});

  @override
  State<MyApp> createState() => _MainAppState();
}

class _MainAppState extends State<MyApp> {
   double size =0;

   String inputvalue = "";
   String Calculatedvalue = "";
   String operator = "";

  @override
  Widget build(BuildContext context) {

     size =MediaQuery.of(context).size.width / 15;


   



    return  MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                inputvalue,
                style: TextStyle(color: Colors.white,fontSize: 100),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton("7",Colors.white38),
                    calcButton("8",Colors.white38),
                    calcButton("9",Colors.white38),
                    calcButton("/",Colors.orange),
                    

                  ],
                ),
                Row(
                  children: [
                    calcButton("4",Colors.white38),
                    calcButton("5",Colors.white38),
                    calcButton("6",Colors.white38),
                    calcButton("*",Colors.orange),
                    

                  ],
                ),
                Row(
                  children: [
                    calcButton("1",Colors.white38),
                    calcButton("2",Colors.white38),
                    calcButton("3",Colors.white38),
                    calcButton("-",Colors.orange),
                    

                  ],
                ),
                Row(
                  children: [
                    calcButton("0",Colors.white38),
                    calcButton(".",Colors.white38),
                    calcButton("=",Colors.orange),
                    calcButton("+",Colors.orange),
                    

                  ],
                )
              ],
            ),
            calcButton("Clear",Colors.black)
          ],
        ),
      ),
    );
  }

  Widget calcButton(String text,Color bgColor){
    return InkWell(
      onTap: (){
        if(text == "Clear"){
          setState(() {
            inputvalue ="";
            Calculatedvalue ="";
            operator ="";
          });
        }
        else if(text == "+" || text == "-" || text == "*" || text == "/"){
          setState(() {
            operator = text;
            Calculatedvalue = inputvalue;
            inputvalue = "";
          });
        }
        else if(text == "="){
          setState(() {

            double calc =double.parse(Calculatedvalue);
            double input =double.parse(inputvalue);

            if (operator == "+"){
              inputvalue = (calc +input).toString();
            }
            else if (operator == "-"){
              inputvalue = (calc -input).toString();
            }
            else if (operator == "*"){
              inputvalue = (calc *input).toString();
            }
            else if (operator == "/"){
              inputvalue = (calc /input).toString();
            }
          });
        }
        else{
          setState(() {
          inputvalue = inputvalue + text;
          
        });

        }
        
      },
      child: Container(
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        margin: EdgeInsets.all(10),
                        height: size,
                        width: size,
                        alignment: Alignment.center,
                        child:  Text(
                          text, 
                          style: TextStyle(color: Colors.white,fontSize: 30),
                          ),
                      ),
    );
  }
}
