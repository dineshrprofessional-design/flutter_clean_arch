import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/color_helper.dart';

class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  const AppButton({super.key, required this.title, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll<Color>(ColorHelper.primaryButtonColor),
      ),
      child: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: Theme.of(context).buttonTheme.colorScheme?.onPrimary,
      ),),
    );
  }
}
