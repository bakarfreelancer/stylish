import 'package:flutter/material.dart';

class DealCard extends StatelessWidget {
  final Color color;

  DealCard({super.key, Color? color}) : color = color ?? Color(0xFF4392F9);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Deal of the Day",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    textColor: Colors.white,
                    iconColor: Colors.white,
                    leading: Icon(Icons.alarm),
                    title: Text(
                      "22h 55m 20s remaining",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () {},
              child: Row(
                children: [Text("View All"), Icon(Icons.arrow_forward)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
