import 'package:flutter/material.dart';
import 'package:yes_no_app/presentation/widgets/shared/mensaje.dart';

class BurbujaMensaje extends StatelessWidget {
  final Mensaje mensaje;
  final TextStyle? estilo;
  final VoidCallback? onLongPress;

  const BurbujaMensaje({super.key, required this.mensaje, this.estilo, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: mensaje.esMio ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onLongPress: onLongPress,
          child: Container(
            width: size.width*0.4,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: mensaje.esMio ? colors.primary : Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
              child: Text(
                mensaje.texto,
                style: TextStyle(color: mensaje.esMio ? Colors.white : Colors.black87,
                  fontFamily: estilo?.fontFamily,
                  fontSize: estilo?.fontSize,
                  fontWeight: estilo?.fontWeight
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10)
      ],
    );
  }
}