import 'package:bmi_calculator/custom_icon.dart';
import 'package:bmi_calculator/reusable_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'constant.dart';

bool isMaleActive = false;
bool isFemaleActive = false;
int _currentSliderValue = 120;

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
                    '$_currentSliderValue cm',
                    style: numberTextStyle,
                  )),
                  Slider(
                    value: _currentSliderValue.toDouble(),
                    min: minHeight.toDouble(),
                    max: maxHeight.toDouble(),
                    label: _currentSliderValue.round().toString(),
                    activeColor: activeColor,
                    inactiveColor: Colors.black,
                    thumbColor: primaryColor,
                    onChanged: (double value) {
                      setState(() {
                        _currentSliderValue = value.round();
                      });
                    },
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
                  childCard: Row(
                    children: [
                      TextButton(onPressed: () {}, child: Text('+')),
                      Text(
                        '1',
                        style: numberTextStyle,
                      ),
                      TextButton(onPressed: () {}, child: Text('+'))
                    ],
                  ),
                  color: greyColor,
                )),
                Expanded(
                    child: ReusableCard(
                  color: greyColor,
                ))
              ],
            )),
            Container(
              height: 80.0,
              width: double.infinity,
              color: primaryColor,
            )
          ],
        ));
  }
}
