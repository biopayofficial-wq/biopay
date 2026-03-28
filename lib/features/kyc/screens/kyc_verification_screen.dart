import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/kyc_provider.dart';

class KycVerificationScreen extends StatefulWidget {
  const KycVerificationScreen({super.key});

  @override
  State<KycVerificationScreen> createState() => _KycVerificationScreenState();
}

class _KycVerificationScreenState extends State<KycVerificationScreen> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  String _fullName = '';
  DateTime? _dob;
  String _aadhaar = '';
  File? _idProof;
  File? _selfie;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KycProvider>().loadKycStatus();
    });
  }

  Future<void> _pickImage(bool isSelfie) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: isSelfie ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedFile != null) {
      setState(() {
        if (isSelfie) {
          _selfie = File(pickedFile.path);
        } else {
          _idProof = File(pickedFile.path);
        }
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 18 * 365)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _dob) {
      setState(() {
        _dob = picked;
      });
    }
  }

  void _submit() async {
    if (_idProof == null || _selfie == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload both ID Proof and Selfie')),
      );
      return;
    }

    final provider = context.read<KycProvider>();
    final success = await provider.submitApplication(
      fullName: _fullName,
      dob: _dob!,
      aadhaarFull: _aadhaar,
      idProof: _idProof!,
      selfie: _selfie!,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success ? 'KYC Submitted successfully!' : 'Failed to submit KYC',
          ),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    }
  }

  Widget _buildStatusView(String status) {
    Color color;
    IconData icon;
    String title;
    String description;

    switch (status) {
      case 'verified':
        color = Colors.green;
        icon = Icons.verified;
        title = 'Verification Complete';
        description = 'Your identity has been verified. You can now use all features.';
        break;
      case 'pending':
        color = Colors.orange;
        icon = Icons.hourglass_empty;
        title = 'Verification Pending';
        description = 'Your documents are under review. Please wait.';
        break;
      case 'rejected':
      default:
        color = Colors.red;
        icon = Icons.cancel;
        title = 'Verification Rejected';
        description = 'Your KYC was rejected. Please resubmit your details.';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: color),
            const SizedBox(height: 24),
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            if (status == 'rejected')
              ElevatedButton(
                onPressed: () {
                   // reset logic or just allow re-filling
                   setState(() {
                     _currentStep = 0;
                     _idProof = null;
                     _selfie = null;
                   });
                   // need some state clear in provider if necessary
                },
                child: const Text('Try Again'),
              )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KYC Verification')),
      body: Consumer<KycProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.kycStatus == 'pending' || provider.kycStatus == 'verified') {
            return _buildStatusView(provider.kycStatus);
          }

          return Stepper(
            currentStep: _currentStep,
            onStepContinue: () {
              if (_currentStep == 0) {
                if (_formKey.currentState!.validate()) {
                  if (_dob == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please select Date of Birth')),
                    );
                    return;
                  }
                  
                  final age = DateTime.now().difference(_dob!).inDays / 365;
                  if (age < 18) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('You must be 18 or older')),
                    );
                    return;
                  }

                  _formKey.currentState!.save();
                  setState(() => _currentStep += 1);
                }
              } else if (_currentStep == 1) {
                if (_idProof == null || _selfie == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please provide all documents')),
                  );
                  return;
                }
                setState(() => _currentStep += 1);
              } else {
                _submit();
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() => _currentStep -= 1);
              }
            },
            steps: [
              Step(
                title: const Text('Basic Details'),
                isActive: _currentStep >= 0,
                content: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(labelText: 'Full Name (As per Aadhaar)'),
                        validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                        onSaved: (val) => _fullName = val!.trim(),
                      ),
                      const SizedBox(height: 16),
                      ListTile(
                        title: Text(_dob == null ? 'Select Date of Birth' : 'DOB: \${_dob!.toLocal()}'.split(' ')[0]),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () => _selectDate(context),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Aadhaar Number',
                          hintText: '12 Digit Aadhaar Number',
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 12,
                        validator: (val) {
                          if (val == null || val.length != 12 || int.tryParse(val) == null) {
                            return 'Enter valid 12-digit Aadhaar';
                          }
                          return null;
                        },
                        onSaved: (val) => _aadhaar = val!.trim(),
                      ),
                    ],
                  ),
                ),
              ),
              Step(
                title: const Text('Document Upload'),
                isActive: _currentStep >= 1,
                content: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.badge),
                      title: const Text('Aadhaar Card Photo'),
                      subtitle: Text(_idProof == null ? 'Not Selected' : 'Image Selected'),
                      trailing: IconButton(
                        icon: const Icon(Icons.upload),
                        onPressed: () => _pickImage(false),
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.camera_front),
                      title: const Text('Take a Selfie'),
                      subtitle: Text(_selfie == null ? 'Not Selected' : 'Image Selected'),
                      trailing: IconButton(
                        icon: const Icon(Icons.camera_alt),
                        onPressed: () => _pickImage(true),
                      ),
                    ),
                  ],
                ),
              ),
              Step(
                title: const Text('Review & Submit'),
                isActive: _currentStep >= 2,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: \$_fullName'),
                    Text('Aadhaar: **** **** \${_aadhaar.length >= 4 ? _aadhaar.substring(_aadhaar.length - 4) : ''}'),
                    const SizedBox(height: 16),
                    const Text('By submitting, you agree to our Terms and Conditions for KYC verification.'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
