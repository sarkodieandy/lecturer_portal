import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class CertificatesScreen extends StatefulWidget {
  const CertificatesScreen({super.key});

  @override
  State<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends State<CertificatesScreen>
    with TickerProviderStateMixin {
  String _selectedCohort = 'Alpha Battalion • 2025';
  String _selectedCourse = 'Field Tactics II';
  String _selectedDate = 'Mar 2025';
  String _bulkAction = 'Select';
  Set<int> _selectedCertificates = {};
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<Map<String, dynamic>> _pendingCertificates = [
    {
      'id': 1,
      'name': 'Amankwah, Joseph',
      'serviceNo': 'GAF-22018',
      'course': 'Field Tactics II',
      'completed': '2025-03-14',
      'status': 'Pending',
      'profileImage':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': 2,
      'name': 'Mensah, Rita',
      'serviceNo': 'GAF-22043',
      'course': 'Leadership Foundations',
      'completed': '2025-03-13',
      'status': 'Pending',
      'profileImage':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': 3,
      'name': 'Owusu, Ama',
      'serviceNo': 'GAF-22102',
      'course': 'Signals & Communications',
      'completed': '2025-03-12',
      'status': 'Flagged',
      'profileImage':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width < 1024;

    return Scaffold(
      backgroundColor: ArmyTheme.armyWhite,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Search
                _buildHeader(isMobile),

                const SizedBox(height: 24),

                // Summary Cards
                _buildSummaryCards(isMobile, isTablet),

                const SizedBox(height: 24),

                // Bulk Action Buttons
                _buildBulkActions(isMobile),

                const SizedBox(height: 24),

                // Main Content
                isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: isMobile ? 40 : 48,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search certificates, students',
                hintStyle: TextStyle(
                  color: Colors.grey[500],
                  fontSize: isMobile ? 14 : 16,
                ),
                prefixIcon: Icon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: isMobile ? 16 : 18,
                  color: Colors.grey[500],
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: isMobile ? 8 : 12,
                ),
              ),
            ),
          ),
        ),
        if (!isMobile) ...[
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: ArmyTheme.armyGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Lecturer',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      'https://th.bing.com/th/id/OIP.CYXulmBuanrrOL05TRjI4gHaEa?w=285&h=180&c=7&r=0&o=7&pid=1.7&rm=3',
                      width: 32,
                      height: 32,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          FontAwesomeIcons.user,
                          color: ArmyTheme.armyGreen,
                          size: 16,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSummaryCards(bool isMobile, bool isTablet) {
    final cards = [
      {'value': '56', 'label': 'Pending Approval', 'color': ArmyTheme.armyGold},
      {'value': '412', 'label': 'Approved', 'color': ArmyTheme.armyGreen},
      {'value': '7d', 'label': 'Avg. Turnaround', 'color': ArmyTheme.armyGrey},
      {'value': '3', 'label': 'Flagged', 'color': ArmyTheme.armyRed},
    ];

    if (isMobile) {
      return Column(
        children: cards
            .map((card) => _buildSummaryCard(card, isMobile))
            .toList(),
      );
    } else if (isTablet) {
      return Column(
        children: [
          Row(
            children: cards
                .take(2)
                .map(
                  (card) => Expanded(child: _buildSummaryCard(card, isMobile)),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: cards
                .skip(2)
                .map(
                  (card) => Expanded(child: _buildSummaryCard(card, isMobile)),
                )
                .toList(),
          ),
        ],
      );
    } else {
      return Row(
        children: cards
            .map((card) => Expanded(child: _buildSummaryCard(card, isMobile)))
            .toList(),
      );
    }
  }

  Widget _buildSummaryCard(Map<String, dynamic> cardData, bool isMobile) {
    return Container(
      margin: EdgeInsets.only(
        bottom: isMobile ? 16 : 0,
        right: isMobile ? 0 : 16,
      ),
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cardData['value'] as String,
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: cardData['color'] as Color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            cardData['label'] as String,
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulkActions(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isMobile) ...[
            _buildBulkButton(
              'Approve',
              ArmyTheme.armyGreen,
              FontAwesomeIcons.check,
            ),
            const SizedBox(width: 12),
            _buildBulkButton(
              'Reject',
              ArmyTheme.armyRed,
              FontAwesomeIcons.xmark,
            ),
            const SizedBox(width: 12),
            _buildBulkButton(
              'Export',
              Colors.grey[600]!,
              FontAwesomeIcons.download,
            ),
            const SizedBox(width: 12),
            _buildBulkButton(
              'Bulk Print',
              Colors.grey[600]!,
              FontAwesomeIcons.print,
            ),
          ] else ...[
            Expanded(
              child: _buildBulkButton(
                'Approve',
                ArmyTheme.armyGreen,
                FontAwesomeIcons.check,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildBulkButton(
                'Reject',
                ArmyTheme.armyRed,
                FontAwesomeIcons.xmark,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBulkButton(String label, Color color, IconData icon) {
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(icon, color: Colors.white, size: 14),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildFiltersCard(true),
        const SizedBox(height: 16),
        _buildPendingCertificatesTable(true),
        const SizedBox(height: 16),
        _buildIssuanceCard(true),
        const SizedBox(height: 16),
        _buildRecentActionsCard(true),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column
        Expanded(
          flex: 1,
          child: Column(
            children: [
              _buildFiltersCard(false),
              const SizedBox(height: 16),
              _buildCertificatePreview(),
            ],
          ),
        ),
        const SizedBox(width: 24),
        // Right Column
        Expanded(
          flex: 2,
          child: Column(
            children: [
              _buildPendingCertificatesTable(false),
              const SizedBox(height: 16),
              _buildIssuanceCard(false),
              const SizedBox(height: 16),
              _buildRecentActionsCard(false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFiltersCard(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filters',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          // Search Bar
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name, service no.',
                hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                prefixIcon: Icon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: 16,
                  color: Colors.grey[500],
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter Buttons
          _buildFilterButton(
            'Filter by Cohort',
            _selectedCohort,
            '18 pending',
            'Cohort',
          ),
          const SizedBox(height: 8),
          _buildFilterButton(
            'Filter by Course',
            'Course: $_selectedCourse',
            '12 pending',
            'Course',
          ),
          const SizedBox(height: 8),
          _buildFilterButton(
            'Filter by Completion Date',
            'Completion Date: $_selectedDate',
            '26 records',
            'Date',
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(
    String title,
    String value,
    String count,
    String buttonText,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: ArmyTheme.armyGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                Text(
                  count,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: ArmyTheme.armyGreen,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificatePreview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Certificate Preview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          // Certificate Mock Preview
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=400&h=300&fit=crop&crop=center',
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.blue[300]!,
                        style: BorderStyle.solid,
                        width: 2,
                      ),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.certificate,
                            color: Colors.blue,
                            size: 32,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Certificate Preview',
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          ArmyTheme.armyGreen,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Template and Signature Info
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: const Text(
                    'Template: Standard',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: const Text(
                    'Signature: CO - 2025',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // View Full Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: ArmyTheme.armyGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'View Full',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingCertificatesTable(bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Pending Certificates',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _bulkAction,
                      onChanged: (value) {
                        setState(() {
                          _bulkAction = value!;
                        });
                      },
                      items: ['Select', 'Approve All', 'Reject All', 'Flag All']
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Table
          if (isMobile)
            _buildMobileCertificatesList()
          else
            _buildDesktopCertificatesTable(),
        ],
      ),
    );
  }

  Widget _buildMobileCertificatesList() {
    return Column(
      children: _pendingCertificates
          .map((certificate) => _buildMobileCertificateCard(certificate))
          .toList(),
    );
  }

  Widget _buildMobileCertificateCard(Map<String, dynamic> certificate) {
    final isSelected = _selectedCertificates.contains(certificate['id']);
    final statusColor = _getStatusColor(certificate['status']);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? ArmyTheme.armyGreen.withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? ArmyTheme.armyGreen : Colors.grey[200]!,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: isSelected,
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _selectedCertificates.add(certificate['id']);
                    } else {
                      _selectedCertificates.remove(certificate['id']);
                    }
                  });
                },
                activeColor: ArmyTheme.armyGreen,
              ),
              const SizedBox(width: 12),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: ArmyTheme.armyGreen, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.network(
                    certificate['profileImage'],
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: ArmyTheme.armyGreen,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          FontAwesomeIcons.user,
                          color: Colors.white,
                          size: 16,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      certificate['name'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    Text(
                      certificate['serviceNo'],
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      certificate['course'],
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  certificate['status'],
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'Approve',
                  ArmyTheme.armyGreen,
                  FontAwesomeIcons.check,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildActionButton(
                  'Reject',
                  ArmyTheme.armyRed,
                  FontAwesomeIcons.xmark,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildActionButton(
                  'Flag',
                  Colors.grey[600]!,
                  FontAwesomeIcons.flag,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopCertificatesTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(
            label: Text(
              'Student',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Service No.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Course',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Completed',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Status',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Actions',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
        rows: _pendingCertificates.map((certificate) {
          final isSelected = _selectedCertificates.contains(certificate['id']);
          final statusColor = _getStatusColor(certificate['status']);

          return DataRow(
            selected: isSelected,
            onSelectChanged: (value) {
              setState(() {
                if (value == true) {
                  _selectedCertificates.add(certificate['id']);
                } else {
                  _selectedCertificates.remove(certificate['id']);
                }
              });
            },
            cells: [
              DataCell(
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: ArmyTheme.armyGreen,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          certificate['profileImage'],
                          width: 28,
                          height: 28,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: ArmyTheme.armyGreen,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                FontAwesomeIcons.user,
                                color: Colors.white,
                                size: 12,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(certificate['name']),
                  ],
                ),
              ),
              DataCell(Text(certificate['serviceNo'])),
              DataCell(Text(certificate['course'])),
              DataCell(Text(certificate['completed'])),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    certificate['status'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ),
              DataCell(
                Row(
                  children: [
                    _buildActionIcon(
                      ArmyTheme.armyGreen,
                      FontAwesomeIcons.check,
                      () {},
                    ),
                    const SizedBox(width: 8),
                    _buildActionIcon(
                      ArmyTheme.armyRed,
                      FontAwesomeIcons.xmark,
                      () {},
                    ),
                    const SizedBox(width: 8),
                    _buildActionIcon(
                      Colors.grey[600]!,
                      FontAwesomeIcons.flag,
                      () {},
                    ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, IconData icon) {
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, color: Colors.white, size: 12),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon(Color color, IconData icon, VoidCallback onTap) {
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 14),
        ),
      ),
    );
  }

  Widget _buildIssuanceCard(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Issuance',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Email Certificates',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Send to selected students',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: ArmyTheme.armyGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child: const Text('Send'),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Generate Share Links',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Copy verifiable URLs',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child: const Text('Generate'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActionsCard(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          _buildRecentActionItem(
            '12 certificates approved for Alpha',
            'Success',
            ArmyTheme.armyGreen,
            '2 hours ago',
          ),

          const SizedBox(height: 12),

          _buildRecentActionItem(
            '3 certificates rejected (data mismatch)',
            'Review',
            ArmyTheme.armyRed,
            'Yesterday',
            showButton: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActionItem(
    String title,
    String status,
    Color statusColor,
    String time, {
    bool showButton = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (showButton)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: ArmyTheme.armyGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Review',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return ArmyTheme.armyGold;
      case 'Flagged':
        return ArmyTheme.armyRed;
      case 'Approved':
        return ArmyTheme.armyGreen;
      default:
        return Colors.grey[600]!;
    }
  }
}
