import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pmu_labs/presentation/details_page/details_page.dart';

part '../../domain/models/card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Color _color = Colors.blueAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: _color, title: Text(widget.title)),
      body: const Body(),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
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
        imageUrl:
            'https://i.pinimg.com/originals/59/ee/34/59ee347f8c614775178b99cd44a1c01e.jpg',
      ),
      CardData(
        'SWEETY',
        descriptionText: 'mua',
        imageUrl:
            'https://i.pinimg.com/originals/d2/ca/fd/d2cafdaae8f6987535fe67f7b16da391.jpg',
      ),
    ];

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: data.map((data) {
            return _Card.fromData(
              data,
              onLike: (String title, bool isLiked) =>
                  _showSnackBar(context, title, isLiked),
              onTap: () => _navToDetails(context, data),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => DetailsPage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pussy $title ${isLiked ? 'liked ^^З' : ' disliked ><('}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          backgroundColor: Colors.blueAccent,
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }
}
