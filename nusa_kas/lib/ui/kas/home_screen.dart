import 'package:flutter/material.dart';

import 'kas_view_model.dart';
import 'tambah_transaksi_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final KasViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NusaKas')),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (context, _) {
          return Column(
            children: [
              _RingkasanKas(viewModel: viewModel),
              Expanded(
                child: viewModel.daftarTransaksi.isEmpty
                    ? const Center(
                        child: Text(
                          'Belum ada transaksi',
                          key: Key('teks_kosong'),
                        ),
                      )
                    : ListView.builder(
                        key: const Key('daftar_transaksi'),
                        itemCount: viewModel.daftarTransaksi.length,
                        itemBuilder: (context, index) {
                          final transaksi = viewModel.daftarTransaksi[index];
                          return Dismissible(
                            key: ValueKey('transaksi_${transaksi.id}'),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 16),
                              child: const Icon(Icons.delete, color: Colors.white),
                            ),
                            onDismissed: (_) {
                              viewModel.hapusTransaksi(transaksi.id);
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${transaksi.keterangan} dihapus',
                                    ),
                                  ),
                                );
                            },
                            child: ListTile(
                              leading: Icon(
                                transaksi.isPemasukan
                                    ? Icons.arrow_downward
                                    : Icons.arrow_upward,
                                color: transaksi.isPemasukan
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              title: Text(transaksi.keterangan),
                              subtitle: Text(
                                transaksi.isPemasukan ? 'Pemasukan' : 'Pengeluaran',
                              ),
                              trailing: Text(
                                '${transaksi.isPemasukan ? '+' : '-'}'
                                '${formatRupiah(transaksi.nominal)}',
                                style: TextStyle(
                                  color: transaksi.isPemasukan
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('tombol_tambah'),
        tooltip: 'Tambah transaksi',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => TambahTransaksiScreen(viewModel: viewModel),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _RingkasanKas extends StatelessWidget {
  const _RingkasanKas({required this.viewModel});

  final KasViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Saldo kas'),
            Text(
              formatRupiah(viewModel.saldo),
              key: const Key('teks_saldo'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _Angka(
                    label: 'Pemasukan',
                    nilai: viewModel.totalPemasukan,
                    valueKey: const Key('teks_total_pemasukan'),
                    warna: Colors.green,
                  ),
                ),
                Expanded(
                  child: _Angka(
                    label: 'Pengeluaran',
                    nilai: viewModel.totalPengeluaran,
                    valueKey: const Key('teks_total_pengeluaran'),
                    warna: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Angka extends StatelessWidget {
  const _Angka({
    required this.label,
    required this.nilai,
    required this.valueKey,
    required this.warna,
  });

  final String label;
  final int nilai;
  final Key valueKey;
  final Color warna;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        Text(
          formatRupiah(nilai),
          key: valueKey,
          style: TextStyle(color: warna, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
