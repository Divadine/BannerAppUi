import 'dart:io';

class FourthFormState {
  final String id;
  final String name;
  final String subName;
  final String description;
  final File? photo;

  const FourthFormState({
    required this.id,
    this.name = '',
    this.subName = '',
    this.description = '',
    this.photo,
  });

  FourthFormState copyWith({
    String? name,
    String? subName,
    String? description,
    File? photo,
    bool clearPhoto = false,
  }) {
    return FourthFormState(
      id: id,
      name: name ?? this.name,
      subName: subName ?? this.subName,
      description: description ?? this.description,
      photo: clearPhoto ? null : (photo ?? this.photo),
    );
  }

  bool get isValid =>name.trim().isNotEmpty && description.trim().isNotEmpty;

}