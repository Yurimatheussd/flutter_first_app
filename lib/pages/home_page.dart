import 'package:flutter/material.dart';
import '../widgets/counter_widget.dart'; // nosso widget de contador
import '../widgets/page_button.dart'; // botão genérico
import '../pages/second_page.dart';
import '../pages/third_page.dart';
import '../pages/fourth_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            const SizedBox(height: 20),
            const CounterWidget(), // nosso widget encapsulado
            const SizedBox(height: 30),
            // Botão para a segunda página
            PageButton(
              page: const SecondPage(title: 'Segunda Página'),
              text: 'Ir para a segunda página',
            ),
            const SizedBox(height: 20),
            // Botão para a terceira página
            PageButton(
              page: const ThirdPage(title: 'Terceira Página'),
              text: 'Ir para a terceira página',
            ),
            const SizedBox(height: 20),
            // Botão para a Quarta página
            PageButton(
              page: const FourthPage(title: 'Quarta Página'),
              text: 'Ir para a quarta página',
            ),
          ],
        ),
      ),
    );
  }
}
