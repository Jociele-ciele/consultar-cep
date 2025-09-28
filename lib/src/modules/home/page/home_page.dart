import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../controller/home_controller.dart';
import '../components/last_address_widget.dart';
import '../components/empty_search_widget.dart';
import '../../../shared/components/loading_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = HomeController();
  final TextEditingController cepController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de CEP'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // Navegar para histórico (implementar)
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: cepController,
              decoration: const InputDecoration(
                labelText: 'Digite o CEP',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              maxLength: 8,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                controller.searchCep(cepController.text);
              },
              child: const Text('Buscar Endereço'),
            ),
            const SizedBox(height: 16),
            Observer(
              builder: (_) {
                if (controller.isLoading) {
                  return const LoadingWidget();
                }
                if (controller.errorMessage.isNotEmpty) {
                  return EmptySearchWidget(message: controller.errorMessage);
                }
                if (controller.address != null) {
                  return LastAddressWidget(address: controller.address);
                }
                return const EmptySearchWidget();
              },
            ),
          ],
        ),
      ),
    );
  }
}
