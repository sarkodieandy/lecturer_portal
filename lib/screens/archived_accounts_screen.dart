import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class ArchivedAccountsScreen extends StatefulWidget {
  const ArchivedAccountsScreen({super.key});

  @override
  State<ArchivedAccountsScreen> createState() => _ArchivedAccountsScreenState();
}

class _ArchivedAccountsScreenState extends State<ArchivedAccountsScreen> {
  int? _selectedAccountIndex;

  final List<Map<String, dynamic>> _archivedAccounts = [
    {
      'name': 'Kwame Boateng',
      'unit': 'Signals Regiment',
      'id': 'GA-12345',
      'email': 'name.surname@gaf.mil.gh',
      'profileImage':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Akosua Mensah',
      'unit': 'Training School',
      'id': 'GA-77821',
      'email': 'akosua.mensah@gaf.mil.gh',
      'profileImage':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5),
      body: Center(
        child: Container(
          width: 600,
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey, width: 0.5),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Archived Accounts Found',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Handle signup flow
                      },
                      child: Text(
                        'Signup Flow',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    Text(
                      'Your email appears to match an archived lecturer profile. You can restore the account or continue with a fresh signup.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Archived Accounts List
                    ...List.generate(_archivedAccounts.length, (index) {
                      final account = _archivedAccounts[index];
                      final isSelected = _selectedAccountIndex == index;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ArmyTheme.armyGreen.withOpacity(0.1)
                              : Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? ArmyTheme.armyGreen
                                : Colors.grey[200]!,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            // Profile Image
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedAccountIndex = isSelected
                                      ? null
                                      : index;
                                });
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: isSelected
                                        ? ArmyTheme.armyGreen
                                        : Colors.grey[300]!,
                                    width: 2,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(23),
                                  child: Image.network(
                                    account['profileImage'],
                                    width: 46,
                                    height: 46,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 46,
                                        height: 46,
                                        decoration: BoxDecoration(
                                          color: ArmyTheme.armyGreen,
                                          borderRadius: BorderRadius.circular(
                                            23,
                                          ),
                                        ),
                                        child: const Icon(
                                          FontAwesomeIcons.user,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Account Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    account['name'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: ArmyTheme.armyBlack,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${account['unit']} • ${account['id']} • ${account['email']}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // View Details Button
                            ElevatedButton.icon(
                              onPressed: () {
                                _showAccountDetails(account);
                              },
                              icon: FaIcon(
                                FontAwesomeIcons.arrowRotateLeft,
                                size: 14,
                                color: isSelected
                                    ? Colors.white
                                    : ArmyTheme.armyGreen,
                              ),
                              label: Text(
                                'View Details',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isSelected
                                      ? Colors.white
                                      : ArmyTheme.armyGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? ArmyTheme.armyGreen
                                    : Colors.white,
                                foregroundColor: isSelected
                                    ? Colors.white
                                    : ArmyTheme.armyGreen,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(
                                    color: isSelected
                                        ? ArmyTheme.armyGreen
                                        : Colors.grey[300]!,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 24),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              // Continue with new signup
                              Navigator.of(context).pop();
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: ArmyTheme.armyBlack,
                              side: BorderSide(color: Colors.grey[300]!),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Continue New Signup',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _selectedAccountIndex != null
                                ? () {
                                    _restoreSelectedAccount();
                                  }
                                : null,
                            icon: FaIcon(
                              FontAwesomeIcons.folderOpen,
                              size: 16,
                              color: _selectedAccountIndex != null
                                  ? Colors.white
                                  : Colors.grey[400],
                            ),
                            label: Text(
                              'Restore Selected',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: _selectedAccountIndex != null
                                    ? Colors.white
                                    : Colors.grey[400],
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedAccountIndex != null
                                  ? ArmyTheme.armyGreen
                                  : Colors.grey[200],
                              foregroundColor: _selectedAccountIndex != null
                                  ? Colors.white
                                  : Colors.grey[400],
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAccountDetails(Map<String, dynamic> account) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Account Details',
          style: TextStyle(
            color: ArmyTheme.armyBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: ArmyTheme.armyGreen, width: 2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.network(
                      account['profileImage'],
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: ArmyTheme.armyGreen,
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: const Icon(
                            FontAwesomeIcons.user,
                            color: Colors.white,
                            size: 24,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: ArmyTheme.armyBlack,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        account['unit'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      Text(
                        account['id'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      Text(
                        account['email'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ArmyTheme.armyGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ArmyTheme.armyGreen.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  FaIcon(
                    FontAwesomeIcons.infoCircle,
                    color: ArmyTheme.armyGreen,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This account was archived on March 15, 2024. Restoring will reactivate all associated courses and student data.',
                      style: TextStyle(
                        fontSize: 12,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close', style: TextStyle(color: Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _restoreAccount(account);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ArmyTheme.armyGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Restore Account'),
          ),
        ],
      ),
    );
  }

  void _restoreSelectedAccount() {
    if (_selectedAccountIndex != null) {
      final account = _archivedAccounts[_selectedAccountIndex!];
      _restoreAccount(account);
    }
  }

  void _restoreAccount(Map<String, dynamic> account) {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(ArmyTheme.armyGreen),
            ),
            const SizedBox(width: 16),
            Text(
              'Restoring account...',
              style: TextStyle(color: ArmyTheme.armyBlack, fontSize: 16),
            ),
          ],
        ),
      ),
    );

    // Simulate restoration process
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop(); // Close loading dialog
      Navigator.of(context).pop(); // Close archived accounts screen

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account for ${account['name']} has been successfully restored!',
          ),
          backgroundColor: ArmyTheme.armyGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }
}
