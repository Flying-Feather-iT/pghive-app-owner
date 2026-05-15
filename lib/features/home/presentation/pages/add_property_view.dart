import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widgets/text_field/primary_text_field.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../core/widgets/honeycomb_background.dart';
import '../cubit/home_cubit.dart';
import '../../../../utils/ui_utils.dart';

class AddPropertyView extends StatefulWidget {
  const AddPropertyView({super.key});

  @override
  State<AddPropertyView> createState() => _AddPropertyViewState();
}

class _AddPropertyViewState extends State<AddPropertyView> {
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _availableFromController = TextEditingController();
  final _rentController = TextEditingController();
  final _maintenanceController = TextEditingController();

  String _selectedPropertyType = 'pg';
  final List<String> _propertyTypes = ['pg', 'flat', 'house', 'commercial'];

  String _selectedTenantType = 'Coliving'; // Default selection
  final List<String> _tenantTypes = [
    'Coliving',
    'Girls Only',
    'Boys Only',
    'Family',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _availableFromController.dispose();
    _rentController.dispose();
    _maintenanceController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: theme.copyWith(
            colorScheme:
                isDark
                    ? const ColorScheme.dark(
                      primary: Colors.white,
                      onPrimary: Colors.black,
                      surface: Colors.black,
                      onSurface: Colors.white,
                    )
                    : ColorScheme.light(
                      primary: theme.primaryColor,
                      onPrimary: Colors.white,
                      onSurface: Colors.black,
                    ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _availableFromController.text =
            "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Property'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent, // Follows system theme
      ),
      body: HoneyCombBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Image/Icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.business_outlined,
                    size: 50,
                    color: theme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Basic Details
              Text(
                'Basic Details',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _nameController,
                labelText: 'Property Name',
                hintText: 'e.g. Balaji PG',
                prefixIcon: Icons.home_outlined,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _locationController,
                labelText: 'Address',
                hintText: 'Full address of the property',
                prefixIcon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _descriptionController,
                labelText: 'Description',
                hintText: 'Describe your property...',
                prefixIcon: Icons.description_outlined,
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Property Type Dropdown
              DropdownButtonFormField<String>(
                value: _selectedPropertyType,
                decoration: InputDecoration(
                  labelText: 'Property Type',
                  prefixIcon: const Icon(Icons.business_center_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.primaryColor, width: 2),
                  ),
                  filled: true,
                  fillColor: isDark ? theme.colorScheme.surface : Colors.grey.shade50,
                ),
                dropdownColor: theme.scaffoldBackgroundColor,
                style: theme.textTheme.bodyLarge,
                items: _propertyTypes.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type.toUpperCase()),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPropertyType = newValue!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Tenant Type Dropdown
              DropdownButtonFormField<String>(
                value: _selectedTenantType,
                decoration: InputDecoration(
                  labelText: 'Tenant Type',
                  prefixIcon: const Icon(Icons.people_alt_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color:
                          isDark ? Colors.grey.shade800 : Colors.grey.shade300,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color:
                          isDark ? Colors.grey.shade800 : Colors.grey.shade300,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.primaryColor, width: 2),
                  ),
                  filled: true,
                  fillColor:
                      isDark ? theme.colorScheme.surface : Colors.grey.shade50,
                ),
                dropdownColor: theme.scaffoldBackgroundColor,
                style: theme.textTheme.bodyLarge,
                items:
                    _tenantTypes.map((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedTenantType = newValue!;
                  });
                },
              ),
              const SizedBox(height: 32),

              // Pricing & Availability
              Text(
                'Pricing & Availability',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => _selectDate(context),
                child: AbsorbPointer(
                  child: PrimaryTextField(
                    controller: _availableFromController,
                    labelText: 'Available From',
                    hintText: 'Select Date',
                    prefixIcon: Icons.calendar_today_outlined,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: PrimaryTextField(
                      controller: _rentController,
                      labelText: 'Minimum Rent',
                      hintText: '₹ Amount',
                      prefixIcon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PrimaryTextField(
                      controller: _maintenanceController,
                      labelText: 'Maintenance',
                      hintText: '₹ Amount',
                      prefixIcon: Icons.handyman_outlined,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Submit Button
              BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {
                  if (state is PropertyAdded) {
                    UIUtils.showSuccessSnackBar(context, 'Property added successfully!');
                    _nameController.clear();
                    _locationController.clear();
                    _descriptionController.clear();
                    _availableFromController.clear();
                    _rentController.clear();
                    _maintenanceController.clear();
                  } else if (state is HomeError) {
                    UIUtils.showErrorDialog(context, title: 'Error', message: state.message);
                  }
                },
                builder: (context, state) {
                  return PrimaryButton(
                    isLoading: state is HomeLoading,
                    text: 'Save Property',
                    onPressed: () {
                      if (_nameController.text.isEmpty || _locationController.text.isEmpty) {
                        UIUtils.showErrorDialog(context, title: 'Validation Error', message: 'Name and Address are required');
                        return;
                      }

                      context.read<HomeCubit>().addProperty(
                        name: _nameController.text,
                        type: _selectedPropertyType,
                        description: _descriptionController.text,
                        address: _locationController.text,
                        ownerId: '732a0798-3452-409b-baa1-a0b0dfbbd0fa', // Temporary ID
                        managerId: '732a0798-3452-409b-baa1-a0b0dfbbd0fa', // Temporary ID
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
