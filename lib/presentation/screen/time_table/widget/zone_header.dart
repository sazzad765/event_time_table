import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/presentation/utils/constant/app_constant.dart';
import 'package:flutter/material.dart';

class ZoneHeader extends StatelessWidget {
  final Zone zone;

  const ZoneHeader({super.key, required this.zone});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        color: Colors.grey,
        width: AppConstant.slotWidth,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          zone.name,
          style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
