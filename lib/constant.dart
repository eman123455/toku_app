import 'dart:ui';

import 'package:toku_app/main_card.dart';
import 'package:toku_app/number_card.dart';

final List<MainCard> Cards = [
  MainCard(
      cardName: 'numbers',
      cardColor: const Color(0xffF59330),
      path: '/numbers'),
  MainCard(
      cardName: 'Family Members',
      cardColor: const Color(0xff517E31),
      path: '/familymembers'),
  MainCard(
      cardName: 'Colors', 
      cardColor: const Color(0xff7B3F9F)
      , path: '/colors'),
  MainCard(
      cardName: 'phrases',
      cardColor: const Color(0xff46A2C8),
      path: '/phrases'),
];

final List<NumberCard> numberedCardList = [
  NumberCard(photonumb: 'one', title: 'ichi'),
  NumberCard(photonumb: 'two', title: 'Ni'),
  NumberCard(photonumb: 'three', title: 'San'),
  NumberCard(photonumb: 'four', title: 'Yon'),
  NumberCard(photonumb: 'five', title: 'Go'),
  NumberCard(photonumb: 'six', title: 'Roku'),
  NumberCard(photonumb: 'seven', title: 'Shichi'),
  NumberCard(photonumb: 'eight', title: 'Hachi'),
  NumberCard(photonumb: 'nine', title: 'Ku'),
  NumberCard(photonumb: 'ten', title: 'Juu'),

];
