import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;

  String inputvalue = "";
  String calculatedvalue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.bottomRight,
                  child: Text(
                    inputvalue.isEmpty ? "0" : inputvalue,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                    ),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calcButton("7", Colors.white38),
                  calcButton("8", Colors.white38),
                  calcButton("9", Colors.white38),
                  calcButton("/", Colors.orange),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calcButton("4", Colors.white38),
                  calcButton("5", Colors.white38),
                  calcButton("6", Colors.white38),
                  calcButton("*", Colors.orange),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calcButton("1", Colors.white38),
                  calcButton("2", Colors.white38),
                  calcButton("3", Colors.white38),
                  calcButton("-", Colors.orange),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calcButton("0", Colors.white38),
                  calcButton(".", Colors.white38),
                  calcButton("=", Colors.orange),
                  calcButton("+", Colors.orange),
                ],
              ),

              const SizedBox(height: 15),

              calcButton("Clear", Colors.red),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget calcButton(String text, Color bgColor) {
    return InkWell(
      onTap: () {
        if (text == "Clear") {
          setState(() {
            inputvalue = "";
            calculatedvalue = "";
            operator = "";
          });
        } else if (text == "+" ||
            text == "-" ||
            text == "*" ||
            text == "/") {
          setState(() {
            operator = text;
            calculatedvalue = inputvalue;
            inputvalue = "";
          });
        } else if (text == "=") {
          if (calculatedvalue.isNotEmpty && inputvalue.isNotEmpty) {
            double first = double.parse(calculatedvalue);
            double second = double.parse(inputvalue);

            setState(() {
              if (operator == "+") {
                inputvalue = (first + second).toString();
              } else if (operator == "-") {
                inputvalue = (first - second).toString();
              } else if (operator == "*") {
                inputvalue = (first * second).toString();
              } else if (operator == "/") {
                inputvalue = (first / second).toString();
              }
            });
          }
        } else {
          setState(() {
            inputvalue += text;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        height: text == "Clear" ? 60 : size,
        width: text == "Clear"
            ? MediaQuery.of(context).size.width - 30
            : size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
          ),
        ),
      ),
    );
  }
}