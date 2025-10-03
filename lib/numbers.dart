import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku_app/constant.dart';
import 'package:toku_app/number_card.dart';

class Members extends StatelessWidget {
  const Members({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff453025),
        title: const Text(
          'Numbers',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.builder(
        itemCount: numberedCardList.length,
        itemBuilder: (context, index) => CustomNumberCard(
            photoNumb: numberedCardList[index].photonumb,
            title: numberedCardList[index].title,
            trailIcon: NumberCard.icon),
      ),
    );
  }
}

class CustomNumberCard extends StatelessWidget {
  CustomNumberCard(
      {super.key,
      required this.photoNumb,
      required this.title,
      required this.trailIcon});
  String photoNumb;
  String title;
  Icon trailIcon;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffF5932E),
      child: Row(
        children: [
          Container(
              color: Color(0xffFBEFD8),
              child: Image.asset(
                'assets/images/numbers/number_${photoNumb}.png',
              )),
          Text(
            '   ${title}\n   $photoNumb',
            style: const TextStyle(color: Colors.white, fontSize: 20),
            maxLines: 5,
          ),
          const Spacer(
            flex: 2,
          ),
          IconButton(
            onPressed: () async{
              final player = AudioPlayer();
              await player.play(AssetSource('sounds/numbers/number_${photoNumb}_sound.mp3'));
            },
            icon: trailIcon,
          ),
        ],
      ),
    );
  }
}


// ListTile(
//       tileColor: Color(0xffF5932E),
//       leading: Image.asset('assets/images/numbers/number_${photoNumb}.png',),
//       title: Text(
//         '${title}',
//         style: TextStyle(color: Colors.white),
//       ),
//       subtitle: Text(photoNumb),
//       trailing: IconButton(
//         onPressed: () {},
//          icon: trailIcon,
//          ),
//     );