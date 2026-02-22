import 'package:bmi_calculator/bmBrain.dart';
import 'package:bmi_calculator/components/bottom_button.dart';
import 'package:bmi_calculator/components/custom_icon.dart';
import 'package:bmi_calculator/components/custom_rounded_button.dart';
import 'package:bmi_calculator/components/my_button.dart';
import 'package:bmi_calculator/screen/result_page.dart';
import 'package:bmi_calculator/reusable_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../components/constant.dart';

bool isMaleActive = false;
bool isFemaleActive = false;
int height = 120;
int age = 18;
int weight = 0;

enum Gender { male, female }

Gender? selectedGender;

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('BMI CALCULATOR'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: ReusableCard(
                    onButtonPressed: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    childCard: CustomIcon(
                      icon: FontAwesomeIcons.mars,
                      iconSize: defaultSize,
                      gender: 'MALE',
                    ),
                    color:
                        selectedGender == Gender.male ? activeColor : greyColor,
                  )),
                  Expanded(
                    child: ReusableCard(
                      onButtonPressed: () {
                        setState(() {
                          selectedGender = Gender.female;
                        });
                      },
                      color: selectedGender == Gender.female
                          ? activeColor
                          : greyColor,
                      childCard: CustomIcon(
                        icon: FontAwesomeIcons.mars,
                        iconSize: defaultSize,
                        gender: 'FEMALE',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
                child: ReusableCard(
              childCard: Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    child: Text(
                      'HEIGHT',
                      style: titleTextStyle,
                    ),
                  ),
                  Center(
                      child: Text(
                    '$height cm',
                    style: numberTextStyle,
                  )),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      overlayColor: overlayColor,
                      activeTrackColor: activeColor,
                      thumbColor: primaryColor,
                      inactiveTickMarkColor: Colors.black,
                    ),
                    child: Slider(
                      value: height.toDouble(),
                      min: minHeight.toDouble(),
                      max: maxHeight.toDouble(),
                      label: height.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          height = value.round();
                        });
                      },
                    ),
                  ),
                ],
              ),
              color: greyColor,
            )),
            Expanded(
                child: Row(
              children: [
                Expanded(
                    child: ReusableCard(
                  childCard: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 10.0, bottom: 10.0),
                        child: Text(
                          'Weight',
                          style: titleTextStyle,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomRoundedButton(
                            icon: FontAwesomeIcons.minus,
                            width: 30,
                            height: 30,
                            onPressed: () {
                              setState(() {
                                if (weight > 0) {
                                  weight--;
                                }
                              });
                            },
                          ),
                          Text(
                            '$weight',
                            style: numberTextStyle,
                          ),
                          CustomRoundedButton(
                            icon: FontAwesomeIcons.plus,
                            width: 30,
                            height: 30,
                            onPressed: () {
                              print('klick');
                              setState(() {
                                weight++;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  color: greyColor,
                )),
                Expanded(
                    child: ReusableCard(
                  childCard: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 10.0, bottom: 10.0),
                        child: Text(
                          'Age',
                          style: titleTextStyle,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomRoundedButton(
                            icon: FontAwesomeIcons.minus,
                            width: 30,
                            height: 30,
                            onPressed: () {
                              setState(() {
                                if (age > 0) {
                                  age--;
                                }
                              });
                            },
                          ),
                          Text(
                            '$age',
                            style: numberTextStyle,
                          ),
                          CustomRoundedButton(
                            icon: FontAwesomeIcons.plus,
                            width: 30,
                            height: 30,
                            onPressed: () {
                              setState(() {
                                age++;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  color: greyColor,
                ))
              ],
            )),
            BottomButton(
                title: 'Calcuelate',
                onTap: () {
                  BMIBrain calc = BMIBrain(weight: weight, height: height);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ResultPage(
                              currentSliderValue: height,
                              bmiResult: calc.CalcuelateBMI(),
                              resultText: calc.getResult(),
                              interpreter: calc.getInterpreter())));
                }),
          ],
        ));
  }
}
