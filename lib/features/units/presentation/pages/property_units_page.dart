import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../cubit/unit_cubit.dart';
import '../cubit/unit_state.dart';
import '../../../home/domain/models/property_model.dart';
import '../../../../core/widgets/honeycomb_background.dart';
import '../../../../utils/ui_utils.dart';

class PropertyUnitsPage extends StatefulWidget {
  final PropertyModel property;
  const PropertyUnitsPage({super.key, required this.property});

  @override
  State<PropertyUnitsPage> createState() => _PropertyUnitsPageState();
}

class _PropertyUnitsPageState extends State<PropertyUnitsPage> {
  @override
  void initState() {
    super.initState();
    context.read<UnitCubit>().loadUnits(widget.property.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UnitCubit, UnitState>(
      listener: (context, state) {
        if (state is UnitDeleted) {
          UIUtils.showSuccessSnackBar(context, 'Unit deleted successfully!');
          context.read<UnitCubit>().loadUnits(widget.property.id); // Refresh
        } else if (state is UnitError) {
          UIUtils.showErrorDialog(context, title: 'Error', message: state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.property.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
              onPressed: () => context.push('/add-unit', extra: widget.property),
            ),
          ],
        ),
        body: HoneyCombBackground(
          child: Column(
            children: [
              _buildPropertySummary(context),
              Expanded(
                child: BlocBuilder<UnitCubit, UnitState>(
                  builder: (context, state) {
                    if (state is UnitLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is UnitLoaded) {
                      if (state.units.isEmpty) {
                        return _buildEmptyUnitsState(context);
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.units.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final unit = state.units[index];
                          return _buildUnitCard(context, unit);
                        },
                      );
                    } else if (state is UnitError) {
                      return Center(child: Text('Error: ${state.message}'));
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertySummary(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.blue[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16, color: Colors.blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.property.address,
                  style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : Colors.blue[700]),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryItem('Type', widget.property.type.toUpperCase()),
              _buildSummaryItem('Status', 'Active'), // Placeholder
              _buildSummaryItem('Total Units', '${widget.property.units?.length ?? 0}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600], fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildEmptyUnitsState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.meeting_room_outlined, size: 48, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text('No units added yet', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () => context.push('/add-unit', extra: widget.property),
            icon: const Icon(Icons.add),
            label: const Text('Add First Unit'),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitCard(BuildContext context, dynamic unit) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => context.push('/unit-details', extra: unit),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: unit.isOccupied 
                  ? Colors.orange.withValues(alpha: 0.1) 
                  : Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                unit.isOccupied ? Icons.person : Icons.meeting_room_rounded,
                color: unit.isOccupied ? Colors.orange : Colors.green,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Unit ${unit.unitNumber}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    unit.type.toUpperCase(),
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹${unit.rent.toInt()}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  unit.isOccupied ? 'Occupied' : 'Vacant',
                  style: TextStyle(
                    fontSize: 12, 
                    fontWeight: FontWeight.bold,
                    color: unit.isOccupied ? Colors.orange : Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.grey[300]),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
              onPressed: () => _showUnitDeleteConfirmation(context, unit.id),
            ),
          ],
        ),
      ),
    );
  }

  void _showUnitDeleteConfirmation(BuildContext context, String unitId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Unit?'),
        content: const Text('Are you sure you want to delete this unit?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              this.context.read<UnitCubit>().deleteUnit(unitId);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
