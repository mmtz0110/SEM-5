import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/models/transaksi.dart';
import 'kas_view_model.dart';

class TambahTransaksiScreen extends StatefulWidget {
  const TambahTransaksiScreen({super.key, required this.viewModel});

  final KasViewModel viewModel;

  @override
  State<TambahTransaksiScreen> createState() => _TambahTransaksiScreenState();
}

class _TambahTransaksiScreenState extends State<TambahTransaksiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _keteranganController = TextEditingController();
  final _nominalController = TextEditingController();
  JenisTransaksi _jenis = JenisTransaksi.pemasukan;
  String? _pesanKesalahan;

  @override
  void dispose() {
    _keteranganController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  void _simpan() {
    setState(() => _pesanKesalahan = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final error = widget.viewModel.tambahTransaksi(
      keterangan: _keteranganController.text,
      nominal: int.parse(_nominalController.text),
      jenis: _jenis,
    );

    if (error != null) {
      setState(() => _pesanKesalahan = error);
      return;
    }

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              key: const Key('input_keterangan'),
              controller: _keteranganController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Keterangan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('input_nominal'),
              controller: _nominalController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nominal',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final nominal = int.tryParse(value ?? '');
                if (nominal == null) {
                  return 'Nominal wajib diisi';
                }
                if (nominal <= 0) {
                  return 'Nominal harus lebih besar dari nol';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<JenisTransaksi>(
              key: const Key('dropdown_jenis'),
              initialValue: _jenis,
              decoration: const InputDecoration(
                labelText: 'Jenis transaksi',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: JenisTransaksi.pemasukan,
                  child: Text('Pemasukan'),
                ),
                DropdownMenuItem(
                  value: JenisTransaksi.pengeluaran,
                  child: Text('Pengeluaran'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _jenis = value);
                }
              },
            ),
            if (_pesanKesalahan != null) ...[
              const SizedBox(height: 16),
              Text(
                _pesanKesalahan!,
                key: const Key('teks_error'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              key: const Key('tombol_simpan'),
              onPressed: _simpan,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
