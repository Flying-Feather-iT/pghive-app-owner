import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  const RoundedButton({
    super.key,
    this.onPressed,
    this.icon = const Icon(CupertinoIcons.chevron_back),
  });
  final void Function()? onPressed;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return IconButton(splashRadius: 20, onPressed: onPressed, icon: icon);
  }
}
