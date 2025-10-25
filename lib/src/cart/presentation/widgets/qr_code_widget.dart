import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrCodeWidget extends StatelessWidget {
  final String text;
  const QrCodeWidget({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return PrettyQrView.data(
      data: text,
      decoration: const PrettyQrDecoration(
        shape: PrettyQrSmoothSymbol(
          roundFactor: 0.5,
        ),
        image: PrettyQrDecorationImage(
          image: AssetImage('assets/launcher_icon/app_launcher_icon.png'),
        ),
        quietZone: PrettyQrQuietZone.modules(2),
      ),
    );
  }
}
