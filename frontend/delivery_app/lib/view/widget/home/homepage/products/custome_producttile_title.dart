import 'package:flutter/material.dart';

class CustomeProductTileTitle extends StatelessWidget {
  final String name;
  const CustomeProductTileTitle({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(
        maxHeight: 50,
      ),
      margin: const EdgeInsets.only(bottom: 7),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Text(
          name,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
