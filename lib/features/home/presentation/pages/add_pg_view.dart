import 'package:flutter/material.dart';
import '../../../../widgets/text_field/primary_text_field.dart';
import '../../../../widgets/buttons/primary_button.dart';

class AddPGView extends StatefulWidget {
  const AddPGView({super.key});

  @override
  State<AddPGView> createState() => _AddPGViewState();
}

class _AddPGViewState extends State<AddPGView> {
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _availableFromController = TextEditingController();
  final _rentController = TextEditingController();
  final _maintenanceController = TextEditingController();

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
    _availableFromController.dispose();
    _rentController.dispose();
    _maintenanceController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New PG'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent, // Follows system theme
      ),
      body: SingleChildScrollView(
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
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.business_outlined,
                  size: 50,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Basic Details
            Text(
              'Basic Details',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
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
              labelText: 'Location / Area',
              hintText: 'e.g. Koramangala, Bengaluru',
              prefixIcon: Icons.location_on_outlined,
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
                        Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade800
                            : Colors.grey.shade300,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade800
                            : Colors.grey.shade300,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).primaryColor,
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor:
                    Theme.of(context).brightness == Brightness.dark
                        ? Theme.of(context).colorScheme.surface
                        : Colors.grey.shade50,
              ),
              dropdownColor: Theme.of(context).scaffoldBackgroundColor,
              style: Theme.of(context).textTheme.bodyLarge,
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
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => _selectDate(context),
              child: AbsorbPointer(
                // Prevents keyboard, forces onTap execution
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
            PrimaryButton(
              text: 'Save Property',
              onPressed: () {
                // Here we will eventually dispatch an event to add the property
                // For now, show a successful snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Property added successfully! (Mock)'),
                  ),
                );
              },
            ),
            const SizedBox(height: 16), // Bottom padding
          ],
        ),
      ),
    );
  }
}
