import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/property_model.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../auth/provider/auth_provider.dart';
import '../provider/property_provider.dart';

class AddPropertyScreen extends StatefulWidget {
  final PropertyModel? property; // null = add, non-null = edit

  const AddPropertyScreen({super.key, this.property});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _pincodeCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  String _selectedType = 'PG';
  String _genderPref = 'Any';
  String _occupancyType = 'Single';
  List<String> _selectedAmenities = [];
  List<String> _imageUrls = [];
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    if (widget.property != null) {
      final p = widget.property!;
      _titleCtrl.text = p.title;
      _descCtrl.text = p.description;
      _addressCtrl.text = p.address;
      _cityCtrl.text = p.city;
      _stateCtrl.text = p.state;
      _pincodeCtrl.text = p.pincode;
      _priceCtrl.text = p.price.toString();
      _selectedType = p.type;
      _genderPref = p.genderPreference;
      _occupancyType = p.occupancyType;
      _selectedAmenities = List.from(p.amenities);
      _imageUrls = List.from(p.images);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _pincodeCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage(imageQuality: 80);
    if (images.isNotEmpty) {
      // In production, upload to Firebase Storage and get URLs
      setState(() {
        _imageUrls.addAll(images.map((i) => i.path));
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = context.read<AuthProvider>();
    final provider = context.read<PropertyProvider>();
    final now = DateTime.now();

    final property = PropertyModel(
      id: widget.property?.id ?? '',
      ownerId: auth.user?.id ?? '',
      ownerName: auth.user?.name ?? '',
      ownerImage: auth.user?.profileImage,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      type: _selectedType,
      price: double.parse(_priceCtrl.text),
      images: _imageUrls,
      address: _addressCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      state: _stateCtrl.text.trim(),
      pincode: _pincodeCtrl.text.trim(),
      amenities: _selectedAmenities,
      genderPreference: _genderPref,
      occupancyType: _occupancyType,
      createdAt: widget.property?.createdAt ?? now,
      updatedAt: now,
    );

    bool success;
    if (widget.property == null) {
      success = await provider.addProperty(property);
    } else {
      success = await provider.updateProperty(property);
    }

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.property == null
              ? 'Property added successfully!'
              : 'Property updated successfully!'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEdit = widget.property != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Property' : 'Add Property'),
      ),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 2) {
              setState(() => _currentStep++);
            } else {
              _submit();
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) setState(() => _currentStep--);
          },
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Consumer<PropertyProvider>(
                      builder: (_, p, __) => GradientButton(
                        text: _currentStep == 2 ? 'Submit' : 'Continue',
                        onPressed: details.onStepContinue,
                        isLoading: p.isLoading,
                        height: 46,
                      ),
                    ),
                  ),
                  if (_currentStep > 0) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: details.onStepCancel,
                        child: const Text('Back'),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
          steps: [
            Step(
              title: const Text('Basic Info'),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: _buildStep1(isDark),
            ),
            Step(
              title: const Text('Location'),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              content: _buildStep2(isDark),
            ),
            Step(
              title: const Text('Amenities & Images'),
              isActive: _currentStep >= 2,
              state: StepState.indexed,
              content: _buildStep3(isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1(bool isDark) {
    return Column(
      children: [
        // Property type
        Text('Property Type',
            style: AppTextStyles.labelLarge.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            )),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: AppConstants.propertyTypes.map((type) {
            final isSelected = _selectedType == type;
            return GestureDetector(
              onTap: () => setState(() => _selectedType = type),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected
                      ? null
                      : (isDark
                          ? AppColors.darkInputFill
                          : AppColors.lightInputFill),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : (isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder),
                  ),
                ),
                child: Text(
                  type,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: isSelected
                        ? Colors.white
                        : (isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Property Title',
          hint: 'e.g. Premium PG in Koramangala',
          controller: _titleCtrl,
          validator: (v) => Validators.required(v, fieldName: 'Title'),
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Description',
          hint: 'Describe your property...',
          controller: _descCtrl,
          maxLines: 4,
          validator: (v) => Validators.required(v, fieldName: 'Description'),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Monthly Rent (₹)',
          hint: 'e.g. 8000',
          controller: _priceCtrl,
          keyboardType: TextInputType.number,
          validator: Validators.rentAmount,
          prefixIcon: const Icon(Icons.currency_rupee_rounded, size: 18),
        ),
        const SizedBox(height: 16),
        // Gender preference
        Text('Gender Preference',
            style: AppTextStyles.labelLarge.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            )),
        const SizedBox(height: 10),
        Row(
          children: ['Any', 'Male', 'Female'].map((g) {
            final isSelected = _genderPref == g;
            return GestureDetector(
              onTap: () => setState(() => _genderPref = g),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected
                      ? null
                      : (isDark
                          ? AppColors.darkInputFill
                          : AppColors.lightInputFill),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : (isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder),
                  ),
                ),
                child: Text(
                  g,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: isSelected
                        ? Colors.white
                        : (isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep2(bool isDark) {
    return Column(
      children: [
        CustomTextField(
          label: 'Full Address',
          hint: 'Street, Area',
          controller: _addressCtrl,
          validator: (v) => Validators.required(v, fieldName: 'Address'),
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                label: 'City',
                hint: 'e.g. Bangalore',
                controller: _cityCtrl,
                validator: (v) => Validators.required(v, fieldName: 'City'),
                textCapitalization: TextCapitalization.words,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomTextField(
                label: 'State',
                hint: 'e.g. Karnataka',
                controller: _stateCtrl,
                validator: (v) => Validators.required(v, fieldName: 'State'),
                textCapitalization: TextCapitalization.words,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Pincode',
          hint: '6-digit pincode',
          controller: _pincodeCtrl,
          keyboardType: TextInputType.number,
          validator: Validators.pincode,
        ),
      ],
    );
  }

  Widget _buildStep3(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Images
        Text('Property Images',
            style: AppTextStyles.labelLarge.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            )),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkInputFill : AppColors.lightInputFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_photo_alternate_outlined,
                    color: AppColors.primary, size: 32),
                const SizedBox(height: 8),
                Text(
                  'Tap to add images (${_imageUrls.length}/${AppConstants.maxImageUpload})',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Amenities
        Text('Amenities',
            style: AppTextStyles.labelLarge.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            )),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: AppConstants.amenities.map((a) {
            final isSelected = _selectedAmenities.contains(a);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedAmenities.remove(a);
                  } else {
                    _selectedAmenities.add(a);
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected
                      ? null
                      : (isDark
                          ? AppColors.darkInputFill
                          : AppColors.lightInputFill),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : (isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected)
                      const Icon(Icons.check_rounded,
                          color: Colors.white, size: 12),
                    if (isSelected) const SizedBox(width: 4),
                    Text(
                      a,
                      style: AppTextStyles.caption.copyWith(
                        color: isSelected
                            ? Colors.white
                            : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
