import 'package:flutter/material.dart';

class CountriesPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Text("- $index");
        },
      ),
    );
  }
}
