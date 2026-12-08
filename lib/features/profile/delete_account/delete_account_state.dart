class DeleteAccountState {
  final String? reason;
  final bool checked;

  DeleteAccountState({ this.reason = '',  this.checked = false});

  DeleteAccountState copyWith({
    String? reason, bool clearReason = false, bool checked = false,
  }) {
    return DeleteAccountState(
      reason: clearReason ? null : ( reason ?? this.reason),
      checked: checked,
    );
  }


}