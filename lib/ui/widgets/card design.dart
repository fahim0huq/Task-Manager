import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class card_counting extends StatelessWidget {
  const card_counting({
    super.key, required this.task, required this.title,
  });

  final int task;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$task',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(title,style: TextStyle(
              fontSize: 12,
            ),)
          ],
        ),
      ),
    );
  }
}
