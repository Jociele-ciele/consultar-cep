import 'package:flutter/material.dart';

class EmptySearchWidget extends StatelessWidget {
  final String message;
  const EmptySearchWidget({super.key, this.message = 'Nenhum endereço encontrado.'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: const TextStyle(fontSize: 16, color: Colors.grey),
        textAlign: TextAlign.center,
      ),
    );
  }
}
