import 'package:bmi/models/bmi_model_class.dart';
import 'package:bmi/widget/custom_bottom_widget.dart';
import 'package:flutter/material.dart';

class BmiResultScreen extends StatelessWidget {
  const BmiResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BmiModel arg = ModalRoute.of(context)?.settings.arguments as BmiModel;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'BMI Calculator',
          style: TextStyle(
            color: Color(0xffffffff),
            fontSize: 25,
            fontWeight: .bold,
          ),
        ),
        backgroundColor: Color(0xff333244),
      ),
      backgroundColor: Color.fromARGB(255, 33, 41, 71),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 15,
          crossAxisAlignment: .start,
          children: [
            Text(
              'Your Result',
              style: TextStyle(
                color: Color(0xffffffff),
                fontWeight: .bold,
                fontSize: 50,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: .infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xff333244),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    spacing: 30,
                    crossAxisAlignment: .center,
                    children: [
                      SizedBox(height: 20),
                      Text(
                        arg.resultBmi,
                        style: TextStyle(
                          color: arg.categoryColor,
                          fontSize: 25,
                          fontWeight: .bold,
                        ),
                      ),
                      Text(
                        arg.calculateBmi.toStringAsFixed(1),
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 60,
                          fontWeight: .bold,
                        ),
                      ),
                      Text(
                        arg.healthAdvice,
                        textAlign: .center,
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 20,
                          fontWeight: .w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottom(
        onPressed: () {
          Navigator.of(context).pop();
        },
        bottomText: 'Re-Calculate',
      ),
    );
  }
}
