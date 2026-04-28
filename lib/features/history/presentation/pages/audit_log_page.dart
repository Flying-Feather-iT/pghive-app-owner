import 'package:flutter/material.dart';
import 'package:pghive/core/widgets/honeycomb_background.dart';

class AuditLogPage extends StatelessWidget {
  const AuditLogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Dummy audit data
    final logs = [
      {'title': 'Sarah J. Paid May Rent', 'info': 'Room 102 • Rent Payment', 'time': '10 mins ago', 'type': 'payment'},
      {'title': 'Room 202 Marked for cleanup', 'info': 'Maintenance Update', 'time': '1h ago', 'type': 'maintenance'},
      {'title': 'Michael C. docs verified', 'info': 'Room 105 • Onboarding', 'time': '3h ago', 'type': 'onboarding'},
      {'title': 'New Booking: Room 301', 'info': 'Amit Sharma', 'time': '5h ago', 'type': 'booking'},
      {'title': 'Electricity Bill Updated', 'info': 'Main Building', 'time': 'Yesterday', 'type': 'utility'},
      {'title': 'Sarah Jenkins Notice Period', 'info': 'Departure on 25th April', 'time': '2 days ago', 'type': 'system'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity History', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: HoneyCombBackground(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: logs.length,
          itemBuilder: (context, index) {
            final log = logs[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isDark ? Colors.black : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isDark 
                  ? Border.all(color: Colors.white.withValues(alpha: 0.1)) 
                  : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _getLogColor(log['type']!).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getLogIcon(log['type']!), 
                    color: _getLogColor(log['type']!), 
                    size: 20
                  ),
                ),
                title: Text(
                  log['title']!,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                subtitle: Text(
                  log['info']!,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                trailing: Text(
                  log['time']!,
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).primaryColor.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  IconData _getLogIcon(String type) {
    switch (type) {
      case 'payment': return Icons.payments_outlined;
      case 'maintenance': return Icons.cleaning_services_outlined;
      case 'onboarding': return Icons.verified_user_outlined;
      case 'booking': return Icons.add_business_outlined;
      case 'utility': return Icons.bolt_outlined;
      default: return Icons.info_outline;
    }
  }

  Color _getLogColor(String type) {
    switch (type) {
      case 'payment': return Colors.green;
      case 'maintenance': return Colors.orange;
      case 'onboarding': return Colors.blue;
      case 'booking': return Colors.purple;
      case 'utility': return Colors.amber;
      default: return Colors.grey;
    }
  }
}
