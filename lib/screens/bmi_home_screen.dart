import 'package:bmi/models/bmi_model_class.dart';
import 'package:bmi/routes/app_routes.dart';
import 'package:bmi/widget/custom_bottom_widget.dart';
import 'package:bmi/widget/gender_card_widget.dart';
import 'package:bmi/widget/user_info_widget.dart';
import 'package:flutter/material.dart';

class BmiHomeScreen extends StatefulWidget {
  const BmiHomeScreen({super.key});

  @override
  State<BmiHomeScreen> createState() => _BmiHomeScreenState();
}

class _BmiHomeScreenState extends State<BmiHomeScreen> {
  double height = 170;
  bool isMale = false;
  int age = 20;
  int weight = 70;
  @override
  Widget build(BuildContext context) {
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
          spacing: 20,
          children: [
            Row(
              spacing: 15,
              children: [
                Expanded(
                  child: GenderCard(
                    icon: Icons.male,
                    maleOrFemale: 'Male',
                    isSelected: isMale == true,
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: GenderCard(
                    icon: Icons.female,
                    maleOrFemale: 'Female',
                    isSelected: isMale == false,
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    Text(
                      'Height',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: .w300,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 40,
                          fontWeight: .w700,
                        ),
                        children: [
                          TextSpan(text: height.toStringAsFixed(0)),
                          TextSpan(
                            text: 'cm',
                            style: TextStyle(
                              color: Color(0xffffffff),
                              fontSize: 15,
                              fontWeight: .w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      activeColor: Color.fromARGB(255, 179, 49, 49),
                      min: 10,
                      max: 270,
                      value: height,
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: UserInfo(
                    weightOrHeight: 'Age',
                    infoValue: age,
                    onPressedPlus: () {
                      setState(() {
                        age += 1;
                      });
                    },
                    onPressedMinimize: () {
                      setState(() {
                        if (age > 0) {
                          age -= 1;
                        }
                      });
                    },
                  ),
                ),
                Expanded(
                  child: UserInfo(
                    weightOrHeight: 'Weight',
                    infoValue: weight,
                    onPressedMinimize: () {
                      setState(() {
                        if (weight > 0) {
                          weight -= 1;
                        }
                      });
                    },
                    onPressedPlus: () {
                      setState(() {
                        weight += 1;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottom(
        bottomText: 'Calculate',
        onPressed: () {
          Navigator.of(context).pushNamed(
            AppRoutes.bmiResultScreen,
            arguments: BmiModel(
              age: age,
              height: height,
              isMale: isMale,
              weight: weight,
            ),
          );
        },
      ),
    );
  }
}
