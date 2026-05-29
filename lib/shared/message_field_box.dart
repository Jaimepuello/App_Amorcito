import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  const MessageFieldBox({super.key});

  @override
  Widget build(BuildContext context) {
    final colorTheme = Theme.of(context).colorScheme;
    final inputDecoration = InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: colorTheme.tertiary),
        borderRadius: BorderRadius.circular(20),
      ),
      suffix: IconButton(onPressed: (() {}), icon: Icon(Icons.send_outlined)),
    );
    return TextFormField(decoration: inputDecoration);
  }
}
