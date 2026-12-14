import 'package:banner_app/features/call/enum/status_call.dart';

class CallSchedule {
  final CallStatus status;
  final String date, slot, id, details, fileName, confirmedTime;


  const CallSchedule({
    required this.status,
    required this.date,
    required this.slot,
    required this.id,
    required this.details,
    required this.fileName,
    this.confirmedTime = '',
  });
}