import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class SampleCollectionScreen extends ConsumerStatefulWidget {
  const SampleCollectionScreen({super.key});

  @override
  ConsumerState<SampleCollectionScreen> createState() => _SampleCollectionScreenState();
}

class _SampleCollectionScreenState extends ConsumerState<SampleCollectionScreen> {
  String? _sampleType;
  DateTime _collectionDate = DateTime.now();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(context: context, initialDate: _collectionDate, firstDate: DateTime(2020), lastDate: DateTime.now());
    if (picked != null) setState(() => _collectionDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final types = [l10n.blood, l10n.swab, l10n.tissue, l10n.fecal, l10n.feedWaterSample, l10n.other];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sampleCollection),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: _sampleType,
            decoration: InputDecoration(labelText: l10n.sampleType),
            items: types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _sampleType = v),
          ),
          const SizedBox(height: 16),
          ListTile(
            title: Text('${l10n.eventDate}: ${_collectionDate.toLocal()}'.split('.')[0]),
            trailing: const Icon(Icons.calendar_today),
            onTap: _pickDate,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
            label: Text(l10n.attachPhoto),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _sampleType == null ? null : () {},
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: Text(l10n.collectSample),
            ),
          ),
        ],
      ),
    );
  }
}
