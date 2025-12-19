import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/presentation/enum/button_type.dart';
import 'package:event_time_table/presentation/screen/time_table/provider/time_table_notifier.dart';
import 'package:event_time_table/presentation/utils/constant/app_constant.dart';
import 'package:event_time_table/presentation/utils/extension/date_extension.dart';
import 'package:event_time_table/presentation/utils/theme/app_color.dart';
import 'package:event_time_table/presentation/widget/custom_button.dart';
import 'package:event_time_table/presentation/widget/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.item});

  final Event item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = AppConstant.slotHeight * (item.durationInMinutes / 30);
    final now = DateTime.now();
    final isCurrent = now.isAfter(item.startTime) && now.isBefore(item.endTime);

    return SizedBox(
      height: height,
      child: CustomCard(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(bottom: 8),
        child: Column(
          children: [
            Row(
              children: [
                if (isCurrent)
                  CustomCard(
                    margin: EdgeInsets.only(right: 8),
                    backgroundColor: AppColors.error,
                    borderRadius: 4,
                    padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                    child: Text(
                      'Now',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        item.startTime.format('HH:mm'),
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(' - '),
                      Text(
                        item.endTime.format('HH:mm'),
                        style: theme.textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
                Consumer(
                  builder: (context, ref, child) {
                    return InkWell(
                      onTap: () {
                        ref
                            .read(timeTableProvider.notifier)
                            .setBookmarked(id: item.id);
                      },
                      child: item.isBookmarked
                          ? Icon(Icons.bookmark, color: AppColors.primary)
                          : Icon(Icons.bookmark_border),
                    );
                  },
                ),
              ],
            ),
            Divider(color: AppColors.outline.withValues(alpha: .4)),
            Expanded(
              child: Text(item.title, style: theme.textTheme.titleMedium),
            ),
            CustomButton.small(
              type: ButtonType.outlined,
              label: 'Details',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
