class QrModel {
  final String id;
  final String data;
  final double left;
  final double top;
  final double size;
  final double rotation;

  const QrModel({
     this.left = 100,
     this.top = 250,
     this.size = 100,
     this.rotation = 0,
    required this.id,
    required this.data
  });

  QrModel copyWith({double? left, double? top, double? size, double? rotation}){
    return QrModel(
        id: id,
        data: data,
        left: left ?? this.left,
        top: top ?? this.top,
        size: size ?? this.size,
        rotation: rotation ?? this.rotation
    );
  }

}