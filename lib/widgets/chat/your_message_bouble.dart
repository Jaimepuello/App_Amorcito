import 'package:flutter/material.dart';

class YourMessageBubble extends StatelessWidget {
  const YourMessageBubble({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Text(
              'Donde estassssssssssssssssssssssssssssssssssssss!!!!!!!!!!!!!!!!!!!!!',
            ),
          ),
        ),
        SizedBox(height: 10),
        _image_priv(),
      ],
    );
  }
}

class _image_priv extends StatelessWidget {
  const _image_priv({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        'https://yesno.wtf/assets/yes/11-a23cbde4ae018bbda812d2d8b2b8fc6c.gif',
        width: deviceSize.width * 0.7,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: deviceSize.width * 0.7,
            height: 150,
            padding: EdgeInsets.all(2),
            alignment: Alignment.center,
            child: const Text('Te estan enviando un mensaje...'),
          );
        },
      ),
    );
  }
}
