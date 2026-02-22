import 'package:bmi_calculator/components/bottom_button.dart';
import 'package:bmi_calculator/components/constant.dart';
import 'package:bmi_calculator/reusable_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ResultPage extends StatelessWidget {
  ResultPage(
      {required this.bmiResult,
      required this.resultText,
      required this.interpreter,
      required this.currentSliderValue});
  String resultText;
  String bmiResult;
  String interpreter;

  int currentSliderValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Result Page'),
      ),
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            margin: EdgeInsets.all(10.0),
            child: Text(
              'Result',
              style: titleTextStyle,
            ),
          ),
          Expanded(
            child: ReusableCard(
              childCard: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 10.0),
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                          'Your BMI is: ${bmiResult}',
                          style: titleTextStyle,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 10.0),
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                          '${resultText}',
                          style: titleTextStyle,
                        ),
                      ),
                    ],
                  ),
                  Center(
                      child: Text(
                    '$currentSliderValue cm',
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
                      value: currentSliderValue.toDouble(),
                      max: maxHeight.toDouble(),
                      label: currentSliderValue.round().toString(),
                      onChanged: (double value) {},
                    ),
                  ),
                ],
              ),
              color: greyColor,
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10.0),
              child: Text('Categori BMI ${interpreter}'),
            ),
          ),
          BottomButton(
            title: 'Re-Calcuelate',
            onTap: () {
              Navigator.pop(context);
            },
          )
        ],
      )),
    );
  }
}
