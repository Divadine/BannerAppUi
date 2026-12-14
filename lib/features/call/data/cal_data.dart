import 'package:banner_app/features/call/enum/status_call.dart';

import '../model/call_model.dart';

final current = const CallSchedule(
  status: CallStatus.callConfirmed,
  date: '09-09-2026',
  slot: '10 AM to 12 PM',
  confirmedTime: '11:00 AM',
  id: 'COR-001',
  details: 'Vijay photo change pannunga Name size konjam perusa venum Background same-ah irukkattum',
  fileName: 'photo .JPG',
);

final previous = const [
  CallSchedule(status: CallStatus.callCompleted, date: '09-09-2026', slot: '10 AM to 12 PM', id: 'COR-001', details: '...', fileName: 'photo .JPG', confirmedTime: '11:00 AM'),
  CallSchedule(status: CallStatus.callRejected,  date: '09-09-2026', slot: '10 AM to 12 PM', id: 'COR-001', details: '...', fileName: 'photo .JPG', confirmedTime: '11:00 AM'),
  CallSchedule(status: CallStatus.awaitingConfirmation,  date: '09-09-2026', slot: '10 AM to 12 PM', id: 'COR-001', details: '...', fileName: 'photo .JPG', confirmedTime: '11:00 AM'),

];