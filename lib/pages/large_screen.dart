import 'package:flutter/material.dart';
import 'package:homework/design/colors/colors.dart';
import 'package:homework/mocks/characters_mock.dart';

class LargeScreen extends StatelessWidget {
  const LargeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyColor,
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: AppColors.appBarColor,
        title: Center(
          child: Text(
            'Metallica Members',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: MusitianMock.metallicaMembers.length,
          itemBuilder: (BuildContext context, int index) {
            final musitian = MusitianMock.metallicaMembers[index];
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 60, bottom: 30),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        fit: BoxFit.cover,
                        musitian.img,
                        width: 250,
                      )),
                ),
                Expanded(
                  child: Container(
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
