import 'package:flutter/material.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_typography.dart';

class AppMoneyText extends StatelessWidget {
  const AppMoneyText(this.money, {this.style, super.key});

  final Money money;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      money.formatted,
      style: (style ?? AppTypography.textTheme.bodyLarge)?.copyWith(
        fontFamily: AppTypography.fontMono,
        color: style?.color ?? AppColors.ink,
      ),
    );
  }
}
