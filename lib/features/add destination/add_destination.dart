import 'package:flutter/material.dart';

import '../../core/data/destinations.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/theme/app_theme.dart';

import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AddDestinationScreen extends StatefulWidget {
  const AddDestinationScreen({super.key});

  @override
  State<AddDestinationScreen> createState() => _AddDestinationScreenState();
}

class _AddDestinationScreenState extends State<AddDestinationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();
  final _budgetController = TextEditingController();
  String _imagePath = '';

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _imagePath = picked.path);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final budget = double.parse(_budgetController.text.trim());

    final d = Destination(
      _nameController.text.trim(),
      _locationController.text.trim(),
      'Other',
      _imagePath,
      budget.round(),
    );
    d.estimated = budget;
    d.notes = _notesController.text.trim();

    bucketList.add(d);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add destination to your bucket list',
                style: text.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                "Enter information about a destination you'd love to visit next",
                style: text.bodyMedium,
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.mist.withAlpha(110),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _imagePath.isEmpty
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, size: 36),
                            SizedBox(height: 8),
                            Text('Tap to upload a photo'),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.file(
                            File(_imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _nameController,
                label: 'Name',
                icon: Icons.flag_outlined,
                validator: (v) => Validators.required(v, 'Name'),
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _locationController,
                label: 'Location',
                icon: Icons.location_on_outlined,
                keyboardType: TextInputType.streetAddress,
                validator: (v) => Validators.required(v, 'Location'),
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _notesController,
                label: 'Personal notes (optional)',
                icon: Icons.format_quote_rounded,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _budgetController,
                label: 'Estimated budget',
                icon: Icons.payments_outlined,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                validator: Validators.budget,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Add to bucket list'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
