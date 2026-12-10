import '../../domain/models/transaksi.dart';

/// Penyimpanan transaksi di memori.
class TransaksiRepository {
  final List<Transaksi> _data = [];

  List<Transaksi> ambilSemua() => List.unmodifiable(_data);

  void simpan(Transaksi transaksi) {
    _data.add(transaksi);
  }

  void hapus(String id) {
    _data.removeWhere((t) => t.id == id);
  }
}
