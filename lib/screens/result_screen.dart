import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key, required this.bmi});

  final double bmi;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {

  String resultString = '';
  String resultDescription = '';

  @override
  void initState() {
    bmiResult(widget.bmi);
    print(resultString);
    print("bmi: ${widget.bmi}");
    super.initState();
  }

  void bmiResult(double bmi){
    if (bmi < 18.5){
      resultString = 'Underweight';
      resultDescription = 'You have a lower weight than normal. Try to eat more.';
    }else if(bmi <= 24.99){
      resultString = 'Healthyweight';
      resultDescription = 'You have a normal weight. Good job!';
    }
    else if(bmi <= 29.99){
      resultString = 'Overweight';
      resultDescription = 'You have a higher weight than normal. Try to exercise more.';
    }
    else{
      resultString = 'Obeseweight';
      resultDescription = 'You have a higher weight than normal. Try to exercise more.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Results Screen"),
      ),
    );
  }
}