import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdvancePaymentResultState {
  final String orderId;
  final String bannerTitle;
  final String deliveryPriority;
  final  String deliveryTime;
  final String method;
  final String status;
  final int total;
  final int paid;

  const AdvancePaymentResultState({
    required this.orderId,
    required this.bannerTitle,
    required this.deliveryPriority,
    required this.deliveryTime,
    this.method = 'UPI',
    this.status = 'Advance paid',
    required this.total,
    required this.paid
  });

  int get balance => total - paid;


}

class OrderResultNotifier extends Notifier<AdvancePaymentResultState?> {
  @override
  AdvancePaymentResultState? build() {
    return null;
  }

  void set(AdvancePaymentResultState pay) {
    state = pay;
  }
}

final orderResultProvider = NotifierProvider<OrderResultNotifier, AdvancePaymentResultState?>(OrderResultNotifier.new);