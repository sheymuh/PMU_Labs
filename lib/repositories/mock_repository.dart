import 'package:flutter/material.dart';
import 'package:pmu_labs/domain/models/home.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';
import 'package:pmu_labs/repositories/api_interface.dart';

class MockRepository extends ApiInterface {
  @override
  Future<HomeData?> loadData({OnErrorCallback? onError}) async {
    return HomeData(
      data: [
        CardData(
            'SLEEPY',
            descriptionText: 'mimir',
            icon: Icons.accessible_forward_rounded,
            imageUrl: 'https://static.baza.farpost.ru/v/1506205073469_bulletin',
        ),
        CardData(
          'RELAX',
          descriptionText: 'hehe',
          icon: Icons.accessibility_outlined,
          imageUrl: 'https://i.pinimg.com/originals/59/ee/34/59ee347f8c614775178b99cd44a1c01e.jpg',
        ),
        CardData(
          'SWEETY',
          descriptionText: 'mua',
          imageUrl: 'https://i.pinimg.com/originals/d2/ca/fd/d2cafdaae8f6987535fe67f7b16da391.jpg',
        ),
      ],
    );
  }

}