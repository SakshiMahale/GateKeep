import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_input_field.dart';

import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../services/storage_service.dart';

class NewVisitorPage extends StatefulWidget {
  const NewVisitorPage({super.key});

  @override
  State<NewVisitorPage> createState() => _NewVisitorPageState();
}

class _NewVisitorPageState extends State<NewVisitorPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _purposeController = TextEditingController();

  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  final StorageService _storageService = StorageService();

  String? _selectedFlat;
  String? _selectedWing;
  bool _isLoading = false;

  File? _visitorPhoto;

  final List<String> _wings = ['A', 'B', 'C', 'D'];
  final List<String> _flats =
      List.generate(20, (i) => '${(i ~/ 4) + 1}0${(i % 4) + 1}');

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _purposeController.dispose();
    super.dispose();
  }

  // ================= SUBMIT VISITOR =================
  Future<void> _submitVisitor() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedWing == null || _selectedFlat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select wing and flat number'),
          backgroundColor: AppTheme.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      String? photoUrl;

      // Upload photo if selected
      if (_visitorPhoto != null) {
        photoUrl = await _storageService.uploadVisitorPhoto(
          _visitorPhoto!,
          _phoneController.text.trim(),
        );
      }

      // Get logged-in guard
      final currentUser = _authService.currentUser;
      if (currentUser == null) {
        throw Exception('User not logged in');
      }

      final userData = await _authService.getUserData(currentUser.uid);
      if (userData == null) {
        throw Exception('Guard data not found');
      }

      // Create visit entry
      await _firestoreService.createVisit(
        visitorName: _nameController.text.trim(),
        visitorPhone: _phoneController.text.trim(),
        flatNumber: _selectedFlat!,
        wing: _selectedWing!,
        purpose: _purposeController.text.trim(),
        guardId: currentUser.uid,
        guardName: userData.name,
        visitorPhoto: photoUrl,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visitor entry created successfully'),
          backgroundColor: AppTheme.success,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }

    if (!_formKey.currentState!.validate()) return;

    if (_selectedWing == null || _selectedFlat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select wing and flat number'),
          backgroundColor: AppTheme.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Upload photo if selected
      String? photoUrl; // keep null
// Photo upload skipped because Firebase Storage is not enabled

      // Get logged-in guard
      final currentUser = _authService.currentUser;
      if (currentUser == null) {
        throw Exception('User not logged in');
      }

      final userData = await _authService.getUserData(currentUser.uid);
      if (userData == null) {
        throw Exception('Guard data not found');
      }

      // Create visit entry
      await _firestoreService.createVisit(
        visitorName: _nameController.text.trim(),
        visitorPhone: _phoneController.text.trim(),
        flatNumber: _selectedFlat!,
        wing: _selectedWing!,
        purpose: _purposeController.text.trim(),
        guardId: currentUser.uid,
        guardName: userData.name,
        visitorPhoto: photoUrl,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visitor entry created successfully'),
          backgroundColor: AppTheme.success,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ================= PHOTO =================
  Future<void> _capturePhoto() async {
    try {
      final photo = await _storageService.pickImageFromCamera();
      if (photo != null) {
        setState(() => _visitorPhoto = photo);
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final photo = await _storageService.pickImageFromGallery();
      if (photo != null) {
        setState(() => _visitorPhoto = photo);
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Visitor Entry')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildPhotoSection(),
                const SizedBox(height: AppConstants.spacingL),

                // Visitor Details
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingM),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Visitor Details',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: AppConstants.spacingM),
                        CustomInputField(
                          label: 'Visitor Name',
                          controller: _nameController,
                          prefixIcon: Icons.person,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Required' : null,
                        ),
                        const SizedBox(height: AppConstants.spacingM),
                        CustomInputField(
                          label: 'Mobile Number',
                          controller: _phoneController,
                          prefixIcon: Icons.phone,
                          keyboardType: TextInputType.phone,
                          maxLength: AppConstants.phoneNumberLength,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          validator: (v) => v == null || v.length != 10
                              ? 'Invalid number'
                              : null,
                        ),
                        const SizedBox(height: AppConstants.spacingM),
                        CustomInputField(
                          label: 'Purpose of Visit',
                          controller: _purposeController,
                          prefixIcon: Icons.description,
                          maxLines: 3,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.spacingM),

                // Destination
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingM),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Destination',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: AppConstants.spacingM),
                        DropdownButtonFormField<String>(
                          value: _selectedWing,
                          decoration: const InputDecoration(
                            labelText: 'Select Wing',
                            prefixIcon: Icon(Icons.apartment),
                          ),
                          items: _wings
                              .map((w) => DropdownMenuItem(
                                    value: w,
                                    child: Text('Wing $w'),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            setState(() {
                              _selectedWing = v;
                              _selectedFlat = null;
                            });
                          },
                        ),
                        const SizedBox(height: AppConstants.spacingM),
                        DropdownButtonFormField<String>(
                          value: _selectedFlat,
                          decoration: const InputDecoration(
                            labelText: 'Select Flat',
                            prefixIcon: Icon(Icons.home),
                          ),
                          items: _flats
                              .map((f) => DropdownMenuItem(
                                    value: f,
                                    child: Text('Flat $f'),
                                  ))
                              .toList(),
                          onChanged: _selectedWing == null
                              ? null
                              : (v) => setState(() => _selectedFlat = v),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.spacingXL),

                CustomButton(
                  text: 'Submit Entry',
                  icon: Icons.send,
                  isLoading: _isLoading,
                  onPressed: _submitVisitor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= PHOTO UI =================
  Widget _buildPhotoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Column(
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: AppTheme.lightGray,
                borderRadius: BorderRadius.circular(AppConstants.radiusL),
                border: Border.all(color: AppTheme.mediumGray, width: 2),
              ),

              // 👇 THIS IS THE EXACT PLACE
              child: _visitorPhoto != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.radiusL),
                      child: Image.file(
                        _visitorPhoto!, // ✅ THIS LINE
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Icon(
                      Icons.person,
                      size: 80,
                      color: AppTheme.mediumGray,
                    ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: _capturePhoto,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Capture'),
                ),
                const SizedBox(width: AppConstants.spacingM),
                OutlinedButton.icon(
                  onPressed: _pickFromGallery,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
