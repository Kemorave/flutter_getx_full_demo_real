import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({this.title,this.body, super.key});
  final String? title;
  final String? body;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('details'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Title: ${title ?? '...'}', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Body: ${body ?? '...'}'),
        ]),
      ),
    );
  }
}