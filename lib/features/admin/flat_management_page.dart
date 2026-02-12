import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/empty_state.dart';

class FlatManagementPage extends StatefulWidget {
  const FlatManagementPage({super.key});

  @override
  State<FlatManagementPage> createState() => _FlatManagementPageState();
}

class _FlatManagementPageState extends State<FlatManagementPage> {
  final List<String> _wings = ['A', 'B', 'C', 'D'];
  String _selectedWing = 'A';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flat Management'),
      ),
      body: Column(
        children: [
          // Wing Selector
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            color: AppTheme.offWhite,
            child: Row(
              children: [
                Text(
                  'Select Wing:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(width: AppConstants.spacingM),
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _wings.length,
                      itemBuilder: (context, index) {
                        final wing = _wings[index];
                        final isSelected = wing == _selectedWing;
                        return Padding(
                          padding: const EdgeInsets.only(
                              right: AppConstants.spacingS),
                          child: FilterChip(
                            label: Text('Wing $wing'),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() => _selectedWing = wing);
                            },
                            backgroundColor: AppTheme.white,
                            selectedColor: AppTheme.primaryGreen,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? AppTheme.white
                                  : AppTheme.textPrimary,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Flats Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: AppConstants.spacingM,
                mainAxisSpacing: AppConstants.spacingM,
                childAspectRatio: 1.2,
              ),
              itemCount: 20,
              itemBuilder: (context, index) {
                final flatNumber = '${(index ~/ 4) + 1}0${(index % 4) + 1}';
                return _buildFlatCard(flatNumber);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddFlatDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Flat'),
        backgroundColor: AppTheme.primaryGreen,
      ),
    );
  }

  Widget _buildFlatCard(String flatNumber) {
    // TODO: Fetch actual data
    final hasResident = int.parse(flatNumber) % 3 != 0;

    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () => _showFlatDetails(flatNumber),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.spacingS),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$_selectedWing-$flatNumber',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: AppConstants.spacingXS),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingXS,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: hasResident
                      ? AppTheme.success.withOpacity(0.1)
                      : AppTheme.mediumGray.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                ),
                child: Text(
                  hasResident ? 'Occupied' : 'Vacant',
                  style: TextStyle(
                    color: hasResident ? AppTheme.success : AppTheme.mediumGray,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFlatDetails(String flatNumber) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(AppConstants.spacingL),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.mediumGray,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spacingL),
              Text(
                'Flat $_selectedWing-$flatNumber',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppConstants.spacingL),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Resident'),
                subtitle: const Text('John Doe'),
                contentPadding: EdgeInsets.zero,
              ),
              ListTile(
                leading: const Icon(Icons.phone),
                title: const Text('Phone'),
                subtitle: const Text('9876543210'),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: AppConstants.spacingM),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit'),
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.swap_horiz),
                      label: const Text('Reassign'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddFlatDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Flat'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Wing',
                prefixIcon: Icon(Icons.apartment),
              ),
              value: _selectedWing,
              items: _wings.map((wing) {
                return DropdownMenuItem(
                  value: wing,
                  child: Text('Wing $wing'),
                );
              }).toList(),
              onChanged: (value) {},
            ),
            const SizedBox(height: AppConstants.spacingM),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Flat Number',
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Flat created successfully'),
                  backgroundColor: AppTheme.success,
                ),
              );
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}
