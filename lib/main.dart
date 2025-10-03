import 'package:flutter/material.dart';
import 'package:toku_app/colors.dart';
import 'package:toku_app/constant.dart';
import 'package:toku_app/family_members.dart';
import 'package:toku_app/main_card.dart';
import 'package:toku_app/numbers.dart';
import 'package:toku_app/phrases.dart';

void main() {
  runApp(TokuAPP());
}

class TokuAPP extends StatelessWidget {
  TokuAPP({super.key});

  // final Map<String, Color> sectionInfo = {
  //   'Members': const Color(0xffF59330),
  //   'Family Members': const Color(0xff517E31),
  //   'Colors': const Color(0xff7B3F9F),
  //   'phrases': const Color(0xff46A2C8),
  // };
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/numbers': (context) => Members(),
        '/colors': (context) => Colorss(),
        '/familymembers': (context) => FamilyMembers(),
        '/phrases': (context) => Phrases(),
      },
      home: Scaffold(
        backgroundColor: const Color(0xffFBF0D6),
        appBar: AppBar(
          title: const Text(
            'Toku',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color(0xff483229),
        ),
        body: Column(
          children: [
            for (var card in Cards)
              MCard(
                  McardName: card.cardName,
                  McardColor: card.cardColor,
                  Mcardpath: card.path)
          ],
        ),
      ),
    );
  }
}

class MCard extends StatelessWidget {
  const MCard(
      {super.key,
      required this.McardName,
      required this.McardColor,
      required this.Mcardpath});
  final String McardName;
  final Color McardColor;
  final String Mcardpath;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(Mcardpath);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        color: McardColor,
        width: double.infinity,
        child: Text(
          McardName,
          style: const TextStyle(color: Colors.white, fontSize: 22),
        ),
      ),
    );
  }
}

//list of widget that appear in col or row 

// List<Widget> mainCards(List<MainCard> maincards) {
//   return maincards.map((card) {
//     return MCard(
//         McardName: card.cardName,
//         McardColor: card.cardColor,
//         Mcardpath: card.path);
//   }).toList();
// }
