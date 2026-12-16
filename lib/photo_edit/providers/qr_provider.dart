import 'dart:math';
import 'package:banner_app/photo_edit/models/qr_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedQrProvider = NotifierProvider<SelectedQrNotifier,String?>(SelectedQrNotifier.new);
final qrProvider = NotifierProvider<QrNotifier,List<QrModel>>(QrNotifier.new);

class SelectedQrNotifier extends Notifier<String?>{
  @override
  String? build(){
    return null;
  }

  void selectedQr(String? qr){
    state = qr;
  }
}
class QrNotifier extends Notifier<List<QrModel>>{

  @override
  List<QrModel> build(){
    return [] ;
  }

  static const double canvasW = 300;
  static const double canvasH = 600;


  double bound(QrModel q){
    return q.size * (cos(q.rotation).abs() + sin(q.rotation).abs());
  }

  bool fits(QrModel q){
    final b = bound(q);
    return b  <= canvasW ;
  }

  QrModel clamp(QrModel q){
    final b = bound(q);
    final cx = (q.left + q.size / 2).clamp(b / 2, canvasW - b / 2).toDouble();
    final cy = (q.top + q.size / 2).clamp(b / 2, canvasH - b / 2).toDouble();
    return q.copyWith(left: cx - q.size / 2, top: cy - q.size / 2);
  }

  void addQr(String data){
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    state = [...state, QrModel(id: id, data: data)];
    ref.read(selectedQrProvider.notifier).selectedQr(id);
  }

  void deleteQr(String id){
    state = state.where((e) => e.id != id).toList();
    if(ref.read(selectedQrProvider) == id) {
      ref.read(selectedQrProvider.notifier).selectedQr(null);
    }
  }

  void moveQr(String id, double left, double top){
    state = state.map((q) =>
        q.id == id ? clamp(q.copyWith(left: left,top: top)): q
    ).toList();

  }

  void rotateQr(String id, double angle){
    state = state.map((q) {
      if (q.id != id) return q;
      return fits(q.copyWith(rotation: angle)) ? clamp(q.copyWith(rotation: angle)) : q;
    }
    ).toList();
  }

  void reSizeQr(String id, double size){

    state = state.map((q) {
      if (q.id != id) return q;
      final n = q.copyWith(size: size);
      return fits(n) ? clamp(n) : q;
    }
    ).toList();

  }

  void clear() => state = [];

  void restore(dynamic s) => state = s;
}