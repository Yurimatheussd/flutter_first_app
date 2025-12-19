import 'package:flutter/material.dart';

class PageButton extends StatelessWidget {
  final Widget page; // a página que vai abrir
  final String text; // texto do botão

  const PageButton({super.key, required this.page, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Text(text),
    );
  }
}
