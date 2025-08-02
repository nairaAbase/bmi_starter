import 'dart:math';
import 'package:bmi_starter/constants/app_colors.dart';
import 'package:bmi_starter/screens/result_screen.dart';
import 'package:bmi_starter/widgets/reusable_card.dart';
import 'package:bmi_starter/widgets/titled_icon.dart';
import 'package:flutter/material.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  double height = 120;
  bool isMale = false;
  int weight = 65;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BMI Calculator"),),
        body: Column(
          children: [
            Row(
              spacing: 15,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      isMale = true;
                      setState(() {
                        
                      });
                    },
                    child: ReusableCard(
                      isSelected: isMale,
                      child: TitledIcon(icon: Icons.male, title: "MALE")
                    ),
                  )
                
                ),
                
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      isMale = false;
                      setState(() {
                        
                      });
                    },
                    child: ReusableCard(
                      isSelected: !isMale,
                     child: TitledIcon(icon: Icons.female, title: "FEMALE")
                    ),
                  )
                  
                ),
              ],
            ),
            const SizedBox(height: 50,),
          Expanded(
            child: ReusableCard(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("HEIGHT",style: TextStyle(fontWeight: FontWeight.w300,fontSize: 15),),
                    // Text("180cm",style: TextStyle(fontSize: 25),)
                    const SizedBox(height: 12,),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(),
                        children: [
                          TextSpan(text: height.toStringAsFixed(0),style: const TextStyle(fontSize: 40,fontWeight: FontWeight.bold)),
                          TextSpan(text: 'cm'),
                        ]
                      )
                      ),
                      Slider(
                        min: 80,
                        max: 250,
                        value: height,
                        activeColor: kButtonColor,
                        onChanged:(value) {
                          print("changing");
                          setState(() {
                            height = value;
                          });
                          
                        },
                         )
                  ],
                ),
              )
              )
            )
          ,
          const SizedBox(
            height: 50,
          ),
          Row(
            spacing: 20,
            children: [
              Expanded(
                child: ReusableCard(
                  child: Column(
                    children: [
                      Text("WEIGHT",style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w300),),
                      Text(weight.toString(),style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          FloatingActionButton(
                            heroTag: '4',
                            onPressed: (){
                              weight++;
                              setState(() {
                                
                              });
                            },
                            backgroundColor: kFloatingActionButtonColor,
                            child: Icon(Icons.add),
                            shape: CircleBorder(),
                            ),
                            FloatingActionButton(
                              heroTag: '3',
                            onPressed: (){
                              weight--;
                              setState(() {
                                
                              });
                            },
                            backgroundColor: kFloatingActionButtonColor,
                            child: Icon(Icons.remove),
                            shape: CircleBorder(),
                            )
                        ],
                      )
                    ],
                  ),
                  ),
              ),
               Expanded(
                child: ReusableCard(
                  child: Column(
                    children: [
                      Text("AGE",style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w300),),
                      Text(age.toString(),style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          FloatingActionButton(
                            heroTag: '1',
                            onPressed: (){
                              age++;
                              setState(() {
                              });
                            },
                            backgroundColor: kFloatingActionButtonColor,
                            child: Icon(Icons.add),
                            shape: CircleBorder(),
                            ),
                            FloatingActionButton(
                              heroTag: '2',
                            onPressed: (){
                              age--;
                              setState(() {
                              });
                            },
                            backgroundColor: kFloatingActionButtonColor,
                            child: Icon(Icons.remove),
                            shape: CircleBorder(),
                            )
                        ],
                      )
                    ],
                  ),
                  ),
              ),
              
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top:  20.0),
            child: GestureDetector(
              onTap: () {
                // Navigator.push(
                //   context,
                //  MaterialPageRoute(builder:(context) {
                   
                //  },)
                //  );
              },
              child: GestureDetector(
                onTap: () {
                  //navigation logic
                  double bmi = weight / pow(height / 100,2);
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder:(context) => ResultScreen(bmi: bmi,),)
                    );
                },
                child: Container(
                      height: 70,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: kButtonColor,
                      ),
                      child: Center(child: Text("CALCULATE",style: const TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)),
                    ),
              ),
            ),
          )
          ],
        )
      );
  }
}