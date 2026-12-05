class PreferenceState {

  final Set<String> selectedIds;
  const PreferenceState({this.selectedIds = const {}});

  bool canContinue(){
    return selectedIds.isNotEmpty;
  }
  bool isSelected(String id){
    return selectedIds.contains(id);
  }
  PreferenceState copyWith({Set<String>? selectedIds}){
    return PreferenceState(
      selectedIds: selectedIds ?? this.selectedIds,
    );
  }
}