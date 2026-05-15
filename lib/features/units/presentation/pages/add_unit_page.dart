import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../cubit/unit_cubit.dart';
import '../cubit/unit_state.dart';
import '../../../home/domain/models/property_model.dart';
import '../../../../widgets/text_field/primary_text_field.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../core/widgets/honeycomb_background.dart';
import '../../../../utils/ui_utils.dart';

class AddUnitPage extends StatefulWidget {
  final PropertyModel property;
  const AddUnitPage({super.key, required this.property});

  @override
  State<AddUnitPage> createState() => _AddUnitPageState();
}

class _AddUnitPageState extends State<AddUnitPage> {
  final _unitNumberController = TextEditingController();
  final _rentController = TextEditingController();
  final _depositController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedType = 'room';

  final List<String> _types = ['room', 'flat', 'bed', 'shop', 'office'];

  @override
  void dispose() {
    _unitNumberController.dispose();
    _rentController.dispose();
    _depositController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Unit', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: HoneyCombBackground(
        child: BlocConsumer<UnitCubit, UnitState>(
          listener: (context, state) {
            if (state is UnitAdded) {
              UIUtils.showSuccessSnackBar(context, 'Unit added successfully!');
              context.read<UnitCubit>().loadUnits(widget.property.id); // Refresh list
              context.pop();
            } else if (state is UnitError) {
              UIUtils.showErrorDialog(context, title: 'Error', message: state.message);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Add to ${widget.property.name}',
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.blue, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  PrimaryTextField(
                    controller: _unitNumberController,
                    labelText: 'Unit Number / Name',
                    hintText: 'e.g. 101 or Room A',
                    prefixIcon: Icons.tag,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedType,
                    decoration: InputDecoration(
                      labelText: 'Unit Type',
                      prefixIcon: const Icon(Icons.category_outlined),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      filled: true,
                      fillColor: isDark ? theme.colorScheme.surface : Colors.grey[50],
                    ),
                    items: _types.map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type.toUpperCase()),
                    )).toList(),
                    onChanged: (val) => setState(() => _selectedType = val!),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryTextField(
                          controller: _rentController,
                          labelText: 'Monthly Rent',
                          hintText: '₹ Amount',
                          prefixIcon: Icons.currency_rupee,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: PrimaryTextField(
                          controller: _depositController,
                          labelText: 'Deposit',
                          hintText: '₹ Amount',
                          prefixIcon: Icons.security_outlined,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _descriptionController,
                    labelText: 'Description',
                    hintText: 'Describe the unit amenities...',
                    prefixIcon: Icons.description_outlined,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 48),
                  PrimaryButton(
                    isLoading: state is UnitLoading,
                    text: 'Add Unit',
                    onPressed: () {
                      if (_unitNumberController.text.isEmpty || _rentController.text.isEmpty) {
                        UIUtils.showErrorDialog(context, title: 'Validation Error', message: 'Unit number and rent are required');
                        return;
                      }
                      context.read<UnitCubit>().addUnit(
                        widget.property.id,
                        {
                          'unitNumber': _unitNumberController.text,
                          'type': _selectedType,
                          'rent': double.tryParse(_rentController.text) ?? 0,
                          'deposit': double.tryParse(_depositController.text) ?? 0,
                          'description': _descriptionController.text,
                          'isOccupied': false,
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
