import 'package:flutter/material.dart';
import 'package:srp/app/features/hr/presentation/view/mobile/mobile_hr_main_view.dart';
import 'package:srp/app/features/hr/presentation/view/tablet/tablet_hr_add_new_staff_mobile.dart';
import 'package:srp/app/features/hr/presentation/view/mobile/mobile_hr_staff_profile_details_view.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class StaffProfilesView extends StatefulWidget {
  const StaffProfilesView({super.key});

  @override
  State<StaffProfilesView> createState() => _StaffProfilesViewState();
}

class _StaffProfilesViewState extends State<StaffProfilesView> {
  final TextEditingController _searchController = TextEditingController();
  Set<String> _selectedRoles = {};

  // Sample staff data
  final List<Map<String, dynamic>> staffList = [
    {
      'name': 'Myriam',
      'role': 'Cuisinier',
      'email': 'myriam@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': true,
      'avatar': 'assets/images/ic_avatar.png',
    },
    {
      'name': 'Ahmed',
      'role': 'Serveur',
      'email': 'ahmed@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': true,
      'avatar': 'assets/images/ic_avatar.png',
    },
    {
      'name': 'Ahmed',
      'role': 'Cuisinier',
      'email': 'ahmed@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': false,
      'avatar': 'assets/images/ic_avatar.png',
    },
    {
      'name': 'Mohamed',
      'role': 'Serveur',
      'email': 'mohamed@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': true,
      'avatar': 'assets/images/ic_avatar.png',
    },
    {
      'name': 'Myriam',
      'role': 'Cuisinier',
      'email': 'myriam@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': true,
      'avatar': 'assets/images/ic_avatar.png',
    },
    {
      'name': 'Ahmed',
      'role': 'Serveur',
      'email': 'ahmed@gmail.com',
      'rating': 4.0,
      'address': 'Sousse Rue 14 janvier',
      'mobile': '+ 216 587 458',
      'shift': 'Shift 1 (08:00-15:00)',
      'onShift': true,
      'avatar': 'assets/images/ic_avatar.png',
    },
  ];

  // Role categories with counts
  Map<String, int> get roleCounts {
    Map<String, int> counts = {
      'Waiter': 5,
      'Server': 5,
      'Rom service': 3,
      'Receptionist': 2,
    };
    return counts;
  }

  List<Map<String, dynamic>> get filteredStaffList {
    if (_selectedRoles.isEmpty) {
      return staffList;
    }
    return staffList
        .where((staff) => _selectedRoles.contains(staff['role']))
        .toList();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => FilterBottomSheet(
        selectedRoles: _selectedRoles,
        roleCounts: roleCounts,
        onApply: (selectedRoles) {
          setState(() {
            _selectedRoles = selectedRoles;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const ThemedSvg(
                        AppImages.arrowBackIconPath,
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                          size: 20,
                        ),
                        onPressed: () {},
                      ),
                      const Text(
                        'Staff Profiles',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined,
                                color: Colors.white),
                            onPressed: () {},
                          ),
                          Positioned(
                            right: 12,
                            top: 12,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1a1a1a),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.tune, color: Colors.grey[600]),
                      onPressed: _showFilterBottomSheet,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Staff Count and Add Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // Staff Count Box
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1a1a1a),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey[800]!,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.people_outline,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Number of staff: ${filteredStaffList.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Add Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddNewStaffView(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B35),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        '+ Add new staff',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Staff Grid (2 columns)
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemCount: filteredStaffList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => StaffProfileDetailView(
                                staff: filteredStaffList[index],
                              )));
                    },
                    child: StaffCard(
                      staff: filteredStaffList[index],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class FilterBottomSheet extends StatefulWidget {
  final Set<String> selectedRoles;
  final Map<String, int> roleCounts;
  final Function(Set<String>) onApply;

  const FilterBottomSheet({
    Key? key,
    required this.selectedRoles,
    required this.roleCounts,
    required this.onApply,
  }) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late Set<String> _tempSelectedRoles;

  @override
  void initState() {
    super.initState();
    _tempSelectedRoles = Set.from(widget.selectedRoles);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1a1a1a),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[700],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter by role',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Divider(
            color: Colors.grey[800],
            height: 1,
            thickness: 1,
          ),

          // Role filter chips
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildRoleChip(
                        'All staff',
                        35,
                        _tempSelectedRoles.isEmpty,
                        () {
                          setState(() {
                            _tempSelectedRoles.clear();
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildRoleChip(
                        'Waiter',
                        widget.roleCounts['Waiter'] ?? 0,
                        _tempSelectedRoles.contains('Waiter'),
                        () {
                          setState(() {
                            if (_tempSelectedRoles.contains('Waiter')) {
                              _tempSelectedRoles.remove('Waiter');
                            } else {
                              _tempSelectedRoles.add('Waiter');
                            }
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildRoleChip(
                        'Server',
                        widget.roleCounts['Server'] ?? 0,
                        _tempSelectedRoles.contains('Server') ||
                            _tempSelectedRoles.contains('Serveur'),
                        () {
                          setState(() {
                            if (_tempSelectedRoles.contains('Serveur')) {
                              _tempSelectedRoles.remove('Serveur');
                            } else {
                              _tempSelectedRoles.add('Serveur');
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildRoleChip(
                        'Rom service',
                        widget.roleCounts['Rom service'] ?? 0,
                        _tempSelectedRoles.contains('Rom service'),
                        () {
                          setState(() {
                            if (_tempSelectedRoles.contains('Rom service')) {
                              _tempSelectedRoles.remove('Rom service');
                            } else {
                              _tempSelectedRoles.add('Rom service');
                            }
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildRoleChip(
                        'Receptionist',
                        widget.roleCounts['Receptionist'] ?? 0,
                        _tempSelectedRoles.contains('Receptionist'),
                        () {
                          setState(() {
                            if (_tempSelectedRoles.contains('Receptionist')) {
                              _tempSelectedRoles.remove('Receptionist');
                            } else {
                              _tempSelectedRoles.add('Receptionist');
                            }
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Container()),
                  ],
                ),
              ],
            ),
          ),

          // Show results button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.onApply(_tempSelectedRoles);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Show results',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleChip(
      String label, int count, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2a2a2a) : const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.grey[600]! : Colors.grey[800]!,
            width: 1,
          ),
        ),
        child: Text(
          '$label ($count)',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[400],
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class StaffCard extends StatelessWidget {
  final Map<String, dynamic> staff;

  const StaffCard({
    Key? key,
    required this.staff,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[800]!,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Header with avatar, name, role and edit button
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey[700],
                backgroundImage: AssetImage(staff['avatar']),
              ),
              const SizedBox(width: 8),
              // Name and Role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      staff['name'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          'Role',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            staff['role'],
                            style: TextStyle(
                              color: Colors.grey[300],
                              fontSize: 10,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Edit Button
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Icon(Icons.edit_outlined,
                    color: Colors.white, size: 20),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => EditProfileModalSheet(
                      phoneNumber: staff['mobile'],
                      email: staff['email'],
                      department: staff['role'],
                      shift: staff['shift'],
                      isActive: staff['onShift'],
                    ),
                  ).then((result) {
                    if (result != null) {}
                  });

                  // Edit action
                },
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Staff Details
          _buildDetailRow('Email', staff['email']),
          const SizedBox(height: 5),
          _buildDetailRow('Note', _buildRatingWidget(staff['rating'])),
          const SizedBox(height: 5),
          _buildDetailRow('Adress', staff['address']),
          const SizedBox(height: 5),
          _buildDetailRow('Mobile', staff['mobile']),
          const SizedBox(height: 5),
          _buildDetailRow('Shift', staff['shift']),
          const SizedBox(height: 5),
          // On Shift Status
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: staff['onShift'] ? Colors.green : Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                staff['onShift'] ? 'On shift' : 'Off shift',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, dynamic value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 48,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 10,
            ),
          ),
        ),
        if (value is Widget)
          Expanded(child: value)
        else
          Expanded(
            child: Text(
              value.toString(),
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 10,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }

  Widget _buildRatingWidget(double rating) {
    return Row(
      children: [
        ...List.generate(5, (index) {
          return Icon(
            Icons.star,
            color: index < rating ? const Color(0xFFFFC107) : Colors.grey[700],
            size: 12,
          );
        }),
        const SizedBox(width: 4),
        Text(
          '(${rating.toStringAsFixed(0)}/5)',
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
