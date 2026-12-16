enum QrType {
  phone('Phone Number', 'Enter your phone number', true),
  whatsapp('WhatsApp Number', 'Enter your WhatsApp number', true),
  location('Location', 'Paste your Google Maps link', false),
  link('Other Links', 'Paste your link', false);

  const QrType(this.label, this.hint, this.isNumber);

  final String label;
  final String hint;
  final bool isNumber;
}