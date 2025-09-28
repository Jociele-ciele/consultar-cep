import 'package:flutter/material.dart';
import '../model/address_model.dart';

class AddressListWidget extends StatelessWidget {
  final List<AddressModel> addresses;
  const AddressListWidget({super.key, required this.addresses});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: addresses.length,
      itemBuilder: (context, index) {
        final address = addresses[index];
        return ListTile(
          title: Text(address.logradouro),
          subtitle: Text('${address.bairro}, ${address.localidade} - ${address.uf}'),
          trailing: Text(address.cep),
        );
      },
    );
  }
}
