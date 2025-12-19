import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/presentation/utils/constant/app_constant.dart';
import 'package:event_time_table/presentation/utils/extension/date_extension.dart';
import 'package:flutter/material.dart';

class TimeSlotColumn extends StatelessWidget {
  final ScrollController scrollController;
  final List<TimeSlot> timeSlots;

  const TimeSlotColumn({
    super.key,
    required this.scrollController,
    required this.timeSlots,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: 35,
      child: ListView.builder(
        padding: EdgeInsets.only(top: 35),
        controller: scrollController,
        itemCount: timeSlots.length,
        itemBuilder: (context, index) {
          final item = timeSlots[index];
          return SizedBox(
            height: AppConstant.slotHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentGeometry.topCenter,
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Text(item.name.format('HH:mm')),
                    ),
                  ),
                ),
                Text('_'),
              ],
            ),
          );
        },
      ),
    );
  }
}
