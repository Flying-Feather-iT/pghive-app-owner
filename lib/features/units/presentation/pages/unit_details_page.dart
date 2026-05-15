import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/unit_model.dart';
import '../cubit/unit_cubit.dart';
import '../cubit/unit_state.dart';
import '../../../../core/widgets/honeycomb_background.dart';
import '../../../../utils/ui_utils.dart';

class UnitDetailsPage extends StatefulWidget {
  final UnitModel unit;
  const UnitDetailsPage({super.key, required this.unit});

  @override
  State<UnitDetailsPage> createState() => _UnitDetailsPageState();
}

class _UnitDetailsPageState extends State<UnitDetailsPage> {
  bool _isEditing = false;
  late TextEditingController _unitNumberController;
  late TextEditingController _rentController;
  late TextEditingController _depositController;
  late TextEditingController _descriptionController;
  late String _selectedType;
  final List<String> _types = ['room', 'flat', 'bed', 'shop', 'office'];

  @override
  void initState() {
    super.initState();
    _unitNumberController = TextEditingController(text: widget.unit.unitNumber);
    _rentController = TextEditingController(text: widget.unit.rent.toString());
    _depositController = TextEditingController(text: widget.unit.deposit.toString());
    _descriptionController = TextEditingController(text: widget.unit.description);
    _selectedType = widget.unit.type.toLowerCase();
  }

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

    return BlocListener<UnitCubit, UnitState>(
      listener: (context, state) {
        if (state is UnitUpdated) {
          setState(() => _isEditing = false);
          UIUtils.showSuccessSnackBar(context, 'Unit updated successfully!');
        } else if (state is UnitDeleted) {
          UIUtils.showSuccessSnackBar(context, 'Unit deleted successfully!');
          context.pop(); // Go back
        } else if (state is UnitError) {
          UIUtils.showErrorDialog(context, title: 'Error', message: state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Edit Unit' : 'Unit ${widget.unit.unitNumber}', 
              style: const TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
            actions: [
              if (_isEditing)
                IconButton(
                  icon: const Icon(Icons.check, color: Colors.green),
                  onPressed: () {
                    context.read<UnitCubit>().updateUnit(
                      widget.unit.id,
                      {
                        'unitNumber': _unitNumberController.text,
                        'type': _selectedType,
                        'rent': double.tryParse(_rentController.text) ?? 0,
                        'deposit': double.tryParse(_depositController.text) ?? 0,
                        'description': _descriptionController.text,
                      },
                    );
                  },
                ),
              IconButton(
                icon: Icon(_isEditing ? Icons.close : Icons.edit, color: Colors.blue),
                onPressed: () => setState(() => _isEditing = !_isEditing),
              ),
            ],
        ),
        body: HoneyCombBackground(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatusBanner(context),
                const SizedBox(height: 32),
                _buildSectionTitle('Unit Information'),
                if (_isEditing) ...[
                  _buildEditField('Unit Number', _unitNumberController),
                  const SizedBox(height: 16),
                  _buildTypeDropdown(),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildEditField('Rent', _rentController, keyboardType: TextInputType.number)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildEditField('Deposit', _depositController, keyboardType: TextInputType.number)),
                    ],
                  ),
                ] else ...[
                  _buildInfoCard(context, [
                    _buildInfoRow('Type', widget.unit.type.toUpperCase(), Icons.category_outlined),
                    _buildInfoRow('Rent', '₹${widget.unit.rent.toInt()}', Icons.currency_rupee),
                    _buildInfoRow('Deposit', '₹${widget.unit.deposit.toInt()}', Icons.security_outlined),
                  ]),
                ],
                const SizedBox(height: 24),
                _buildSectionTitle('Description'),
                if (_isEditing)
                  _buildEditField('Description', _descriptionController, maxLines: 3)
                else
                  _buildInfoCard(context, [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        widget.unit.description.isEmpty ? 'No description provided.' : widget.unit.description,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                      ),
                    ),
                  ]),
                const SizedBox(height: 24),
                if (!_isEditing) ...[
                  _buildSectionTitle('Tenant Details'),
                  _buildInfoCard(context, [
                    _buildInfoRow(
                      'Current Tenant', 
                      widget.unit.isOccupied ? (widget.unit.tenant?['firstName'] ?? 'Occupied') : 'Vacant', 
                      Icons.person_outline
                    ),
                  ]),
                ],
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _showDeleteDialog(context),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    label: const Text(
                      'Delete Unit',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Unit Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedType,
          decoration: InputDecoration(
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
          ),
          items: _types.map((type) => DropdownMenuItem(
            value: type,
            child: Text(type.toUpperCase()),
          )).toList(),
          onChanged: (val) => setState(() => _selectedType = val!),
        ),
      ],
    );
  }

  Widget _buildEditField(String label, TextEditingController controller, {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Unit?'),
        content: const Text('Are you sure you want to delete this unit?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              this.context.read<UnitCubit>().deleteUnit(widget.unit.id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBanner(BuildContext context) {
    final color = widget.unit.isOccupied ? Colors.orange : Colors.green;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(widget.unit.isOccupied ? Icons.info_outline : Icons.check_circle_outline, color: color),
          const SizedBox(width: 12),
          Text(
            widget.unit.isOccupied ? 'This unit is currently occupied.' : 'This unit is ready for booking.',
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, List<Widget> children) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 16),
          Text(label, style: TextStyle(color: Colors.grey[600])),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
