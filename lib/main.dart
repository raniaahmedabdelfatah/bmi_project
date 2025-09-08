import "package:bmi_project/value_card.dart";
import"package:flutter/material.dart";

import "ResultPage.dart";
import "gender_card.dart";
void main(){
  runApp(bmi_ss());
}

class bmi_ss extends StatelessWidget {
  const bmi_ss({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
      ),
      home: Inputpage(),
    );
  }
}
enum Gender {male,female}
class Inputpage extends StatefulWidget {
  const Inputpage({super.key});

  @override
  State<Inputpage> createState() => _InputpageState();
}

class _InputpageState extends State<Inputpage> {
  int height=170;
  int weight=70;
  int age=20;
  Gender? selectgender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI",style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: Color(0xFF0A0E21),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: Row(
            children: [
              Expanded(
                  child:GenderCard(
                    icon: Icons.male,
                    label: "Male",
                    isActive: selectgender == Gender.male,
                    onTap: () {
                      setState(() {
                        selectgender = Gender.male;
                      });
                    },

                  )

              ),
              Expanded(
                  child:GenderCard(
                    icon: Icons.female,
                    label: "Female",
                    isActive: selectgender == Gender.female,
                    onTap: () {
                      setState(() {
                        selectgender = Gender.female;
                      });
                    },

                  )

              )
            ],
          )),
          Expanded(child: Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFF1D1E33),
              borderRadius: BorderRadius.circular(10),

            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Height", style: TextStyle(fontSize: 18)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(height.toString(),
                    style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold),),
                  Text(("cm"))
                  
                ],
                ),
                Slider(
                  min: 120,
                    max: 220,
                    activeColor: Colors.pink,
                    value: height.toDouble(), onChanged: (double value ){
                  setState(() {
                  height=value.round();
                  });
                }),
              ],
            ),
          )),
          Expanded(child: Row(
            children: [
              Expanded(child: ValueCard(
                label: "Weight",
                value: weight,
                onIncrement: () {
                  setState(() {
                    weight++;
                  });
                },
                onDecrement: () {
                  setState(() {
                    if (weight > 1) weight--;
                  });
                },
    ),
              ),
              Expanded(
                child: ValueCard(
                  label: "Age",
                  value: age,
                  onIncrement: () {
                    setState(() {
                      age++;
                    });
                  },
                  onDecrement: () {
                    setState(() {
                      if (age > 1) age--;
                    });
                  },
                ),
    ),
            ],
          )),
          GestureDetector(
            onTap: () {
              double bmi = weight / ((height / 100) * (height / 100));

              String result;
              if (bmi < 18.5) {
                result = "Underweight";
              } else if (bmi < 25) {
                result = "Normal weight";
              } else if (bmi < 30) {
                result = "Class I Obesity";
              } else if (bmi < 40) {
                result = "Class II Obesity";
              } else {
                result = "Class III Obesity";
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(
                    bmi: bmi,
                    resultText: result,
                  ),
                ),
              );
            },
            child: Container(
              height: 60,
              color: Colors.pink,
              margin: const EdgeInsets.only(top: 10),
              child: const Center(
                child: Text(
                  "Calculate",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
