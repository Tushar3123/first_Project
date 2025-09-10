import 'package:aidemo/ai_demo.dart';
import 'package:aidemo/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

void main() {
  runApp(const myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    Gemini.init(apiKey: "AIzaSyBYFYKVT1jrzcwrmKfr7as9lEMyE3DG58s");

    return const MaterialApp(
      home: AIdemo(),
    );
  }
}
