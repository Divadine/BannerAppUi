class OrderStepModel {
  final String title;
  final String subtitle;
  const OrderStepModel(this.title, this.subtitle);
}

const orderSteps = [
  OrderStepModel('Ordered', 'Your order is confirmed.'),
  OrderStepModel('Designing', 'Your banner is being designed.'),
  OrderStepModel('Preview & Approval', 'Review and approve your banner.'),
  OrderStepModel('Completed', 'Your final banner is ready.'),
];

enum StepStatus { done, current, pending }