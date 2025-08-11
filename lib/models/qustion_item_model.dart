
import 'package:flutter/material.dart';
import 'package:one_jj/models/answer_item_model.dart';

class QustionItemModel {
  final String title;
  final List<AnswerItemModel> avilableAnswer;
  QustionItemModel({required this.title, required this.avilableAnswer});
}

final List<QustionItemModel> qustions = [
  QustionItemModel(title: 'What is your favourite sport', avilableAnswer: [
    AnswerItemModel(
      title: ' Football',
      onPressed: () => debugPrint("✅ Selected: Football"),
    ),
    AnswerItemModel(
      title: 'Basketball',
      onPressed: () => debugPrint("✅ Selected: Basketball"),
    ),
    AnswerItemModel(
      title: 'vollyball',
      onPressed: () => debugPrint("✅ Selected: Volleyball"),
    ),
    AnswerItemModel(
      title: 'KikBox',
      onPressed: () => debugPrint("✅ Selected: KickBox"),
    ),
  ]),
  QustionItemModel(title: 'what is your favourite color', avilableAnswer: [
    AnswerItemModel(
      title: ' red',
      onPressed: () => debugPrint("🎨 Chosen Color: Red"),
    ),
    AnswerItemModel(
      title: 'white',
      onPressed: () => debugPrint("🎨 Chosen Color: White"),
    ),
    AnswerItemModel(
      title: 'blue',
      onPressed: () => debugPrint("🎨 Chosen Color: Blue"),
    ),
    AnswerItemModel(
      title: 'orange',
      onPressed: () => debugPrint("🎨 Chosen Color: Orange"),
    ),
  ]),
  QustionItemModel(title: 'what is your favourite brid', avilableAnswer: [
    AnswerItemModel(
      title: ' pigeon',
      onPressed: () => debugPrint("🕊️ Favourite Bird: Pigeon"),
    ),
    AnswerItemModel(
      title: 'seagull',
      onPressed: () => debugPrint("🕊️ Favourite Bird: Seagull"),
    ),
    AnswerItemModel(
      title: 'Eagle',
      onPressed: () => debugPrint("🦅 Favourite Bird: Eagle"),
    ),
    AnswerItemModel(
      title: 'Abride',
      onPressed: () => debugPrint("🕊️ Favourite Bird: Abride"),
    ),
  ]),
  QustionItemModel(title: 'what is your favourite animal', avilableAnswer: [
    AnswerItemModel(
      title: ' cat',
      onPressed: () => debugPrint("🐱 Animal Picked: Cat"),
    ),
    AnswerItemModel(
      title: 'Dog',
      onPressed: () => debugPrint("🐶 Animal Picked: Dog"),
    ),
    AnswerItemModel(
      title: 'donky',
      onPressed: () => debugPrint("🐴 Animal Picked: Donkey"),
    ),
    AnswerItemModel(
      title: 'Lione',
      onPressed: () => debugPrint("🦁 Animal Picked: Lion"),
    ),
  ])
];
