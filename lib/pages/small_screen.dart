import 'package:flutter/material.dart';
import 'package:homework/design/colors/colors.dart';
import 'package:homework/mocks/characters_mock.dart';

class SmallScreen extends StatelessWidget {
  const SmallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyColor,
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: AppColors.appBarColor,
        title: Center(
          child: Text(
            'Metallica',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(30),
        child: ListView.builder(
          itemCount: MusitianMock.metallicaMembers.length,
          itemBuilder: (BuildContext context, int index) {
            final musitian = MusitianMock.metallicaMembers[index];
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        fit: BoxFit.cover,
                        musitian.img,
                        width: 253,
                      )),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 30),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: AppColors.boxColor,
                      border:
                          Border.all(color: AppColors.borderColor, width: 2),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: Text(
                    musitian.biography,
                    style: TextStyle(fontSize: 15),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
