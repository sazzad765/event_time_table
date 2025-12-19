import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/presentation/utils/constant/app_constant.dart';
import 'package:event_time_table/presentation/utils/extension/date_extension.dart';
import 'package:flutter/material.dart';

class TimeColumn extends StatelessWidget {
  final ScrollController scrollController;
  final List<TimeSlot> timeSlots;

  const TimeColumn({
    super.key,
    required this.scrollController,
    required this.timeSlots,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          SizedBox(
            height: 35,
            width: 35,
            child: ColoredBox(color: Colors.white),
          ),
          for (var timeSlot in timeSlots)
            Container(
              width: 35,
              color: Colors.white,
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
                        child: Text(timeSlot.name.format('HH:mm')),
                      ),
                    ),
                  ),
                  Text('_'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
