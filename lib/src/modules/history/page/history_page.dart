import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../controller/history_controller.dart';
import '../../home/components/address_list_widget.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final HistoryController controller = HistoryController();

  @override
  void initState() {
    super.initState();
    controller.loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Endereços')),
      body: Observer(
        builder: (_) {
          if (controller.history.isEmpty) {
            return const Center(child: Text('Nenhum histórico encontrado.'));
          }
          return AddressListWidget(addresses: controller.history);
        },
      ),
    );
  }
}
