import 'package:flutter/material.dart';
import '../model/address_model.dart';

class LastAddressWidget extends StatelessWidget {
  final AddressModel? address;
  const LastAddressWidget({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    if (address == null) {
      return const SizedBox.shrink();
    }
    return Card(
      margin: const EdgeInsets.all(16),
      child: ListTile(
        title: Text(address!.logradouro),
        subtitle: Text('${address!.bairro}, ${address!.localidade} - ${address!.uf}'),
        trailing: Text(address!.cep),
      ),
    );
  }
}
