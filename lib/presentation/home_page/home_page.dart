import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pmu_labs/presentation/details_page/details_page.dart';
import 'package:pmu_labs/repositories/potter_repository.dart';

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
    final data = PotterRepository().loadData();
    return Center(
      child: FutureBuilder<List<CardData>?>(
        future: data,
        builder: (context, snapshot) => SingleChildScrollView(
          child: snapshot.hasData
            ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: snapshot.data?.map((data) {
                return _Card.fromData(
                  data,
                  onLike: (String title, bool isLiked) =>
                      _showSnackBar(context, title, isLiked),
                  onTap: () => _navToDetails(context, data),
                );
              }).toList() ??
              [],
              )
            : const CircularProgressIndicator(),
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
