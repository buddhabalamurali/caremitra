import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const Color profilePrimary = Color(0xFF0878D1);
const Color profileBackground = Color(0xFFF6F8FB);

/// ============================================================
/// 1. PERSONAL INFORMATION SCREEN
/// ============================================================

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState
    extends State<PersonalInformationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController(text: 'CareMitra User');
  final _emailController = TextEditingController(text: 'user@example.com');
  final _phoneController = TextEditingController(text: '9876543210');

  bool _isEditing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isEditing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile details saved locally.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: const Text('Personal Information'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              if (_isEditing) {
                _saveProfile();
              } else {
                setState(() => _isEditing = true);
              }
            },
            child: Text(_isEditing ? 'Save' : 'Edit'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const CircleAvatar(
                radius: 48,
                backgroundColor: Color(0xFFE2F0FC),
                child: Icon(
                  Icons.person_outline,
                  size: 52,
                  color: profilePrimary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your Profile',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              _field(
                label: 'Full Name',
                controller: _nameController,
                icon: Icons.person_outline,
                enabled: _isEditing,
                validator: (value) {
                  if (value == null || value.trim().length < 2) {
                    return 'Enter your full name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              _field(
                label: 'Email Address',
                controller: _emailController,
                icon: Icons.email_outlined,
                enabled: _isEditing,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(value.trim())) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              _field(
                label: 'Mobile Number',
                controller: _phoneController,
                icon: Icons.phone_outlined,
                enabled: _isEditing,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[6-9]\d{9}$').hasMatch(value.trim())) {
                    return 'Enter a valid 10-digit Indian mobile number';
                  }
                  return null;
                },
              ),
              if (_isEditing) ...[
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _saveProfile,
                    style: _primaryButtonStyle(),
                    child: const Text('Save Changes'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================
/// 2. SAVED ADDRESSES SCREEN
/// ============================================================

class SavedAddressesScreen extends StatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  final List<Map<String, dynamic>> _addresses = [
    {
      'title': 'Home',
      'name': 'CareMitra User',
      'phone': '9876543210',
      'address': 'Enter your home address',
      'isDefault': true,
    },
    {
      'title': 'Work',
      'name': 'CareMitra User',
      'phone': '9876543210',
      'address': 'Enter your work address',
      'isDefault': false,
    },
  ];

  Future<void> _showAddressDialog({int? index}) async {
    final existing =
    index == null ? null : Map<String, dynamic>.from(_addresses[index]);

    final titleController = TextEditingController(
      text: existing?['title'] as String? ?? '',
    );
    final nameController = TextEditingController(
      text: existing?['name'] as String? ?? '',
    );
    final phoneController = TextEditingController(
      text: existing?['phone'] as String? ?? '',
    );
    final addressController = TextEditingController(
      text: existing?['address'] as String? ?? '',
    );

    final formKey = GlobalKey<FormState>();
    bool isDefault = existing?['isDefault'] as bool? ?? false;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(index == null ? 'Add Address' : 'Edit Address'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          labelText: 'Address Type',
                          hintText: 'Home, Work, etc.',
                        ),
                        validator: _requiredValidator,
                      ),
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Contact Name',
                        ),
                        validator: _requiredValidator,
                      ),
                      TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number',
                        ),
                        validator: (value) {
                          if (!RegExp(r'^[6-9]\d{9}$')
                              .hasMatch(value?.trim() ?? '')) {
                            return 'Enter a valid 10-digit number';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: addressController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Complete Address',
                          hintText: 'House number, street, city, PIN code',
                        ),
                        validator: _requiredValidator,
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: isDefault,
                        title: const Text('Set as default address'),
                        onChanged: (value) {
                          setDialogState(() {
                            isDefault = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final newAddress = <String, dynamic>{
                      'title': titleController.text.trim(),
                      'name': nameController.text.trim(),
                      'phone': phoneController.text.trim(),
                      'address': addressController.text.trim(),
                      'isDefault': isDefault,
                    };

                    setState(() {
                      if (isDefault) {
                        for (final address in _addresses) {
                          address['isDefault'] = false;
                        }
                      }

                      if (index == null) {
                        _addresses.add(newAddress);
                      } else {
                        _addresses[index] = newAddress;
                      }

                      if (!_addresses.any(
                            (address) => address['isDefault'] == true,
                      )) {
                        _addresses.first['isDefault'] = true;
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save Address'),
                ),
              ],
            );
          },
        );
      },
    );

    titleController.dispose();
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
  }

  void _deleteAddress(int index) {
    if (_addresses.length == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one saved address must remain.'),
        ),
      );
      return;
    }

    setState(() {
      final wasDefault = _addresses[index]['isDefault'] == true;
      _addresses.removeAt(index);

      if (wasDefault) {
        _addresses.first['isDefault'] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: const Text('Saved Addresses'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddressDialog(),
        backgroundColor: profilePrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Address'),
      ),
      body: _addresses.isEmpty
          ? const Center(child: Text('No saved addresses yet.'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _addresses.length,
        itemBuilder: (context, index) {
          final address = _addresses[index];

          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: profilePrimary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          address['title'] as String,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (address['isDefault'] == true)
                        const Chip(
                          label: Text('Default'),
                          visualDensity: VisualDensity.compact,
                        ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') {
                            _showAddressDialog(index: index);
                          } else if (value == 'delete') {
                            _deleteAddress(index);
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(address['name'] as String),
                  const SizedBox(height: 4),
                  Text(address['phone'] as String),
                  const SizedBox(height: 8),
                  Text(
                    address['address'] as String,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ============================================================
/// 3. NOTIFICATIONS SCREEN
/// ============================================================

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _bookingUpdates = true;
  bool _reminders = true;
  bool _offers = false;
  bool _messages = true;
  bool _emailNotifications = false;

  Widget _notificationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: SwitchListTile(
        secondary: Icon(icon, color: profilePrimary),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        value: value,
        activeTrackColor: profilePrimary,
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Push Notifications',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _notificationTile(
            icon: Icons.calendar_month_outlined,
            title: 'Booking Updates',
            subtitle: 'Confirmation, cancellation and booking status.',
            value: _bookingUpdates,
            onChanged: (value) =>
                setState(() => _bookingUpdates = value),
          ),
          _notificationTile(
            icon: Icons.alarm_outlined,
            title: 'Service Reminders',
            subtitle: 'Reminders before your scheduled service.',
            value: _reminders,
            onChanged: (value) => setState(() => _reminders = value),
          ),
          _notificationTile(
            icon: Icons.local_offer_outlined,
            title: 'Offers and Promotions',
            subtitle: 'Special offers and discounts from CareMitra.',
            value: _offers,
            onChanged: (value) => setState(() => _offers = value),
          ),
          _notificationTile(
            icon: Icons.chat_bubble_outline,
            title: 'Messages',
            subtitle: 'Messages from your caregiver or support team.',
            value: _messages,
            onChanged: (value) => setState(() => _messages = value),
          ),
          const SizedBox(height: 20),
          const Text(
            'Email Notifications',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _notificationTile(
            icon: Icons.email_outlined,
            title: 'Email Updates',
            subtitle: 'Receive service updates through email.',
            value: _emailNotifications,
            onChanged: (value) =>
                setState(() => _emailNotifications = value),
          ),
          const SizedBox(height: 12),
          const Text(
            'These preferences currently apply only while this screen is open. '
                'Connect them to persistent storage and your notification service '
                'to save and enforce them.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// 4. PRIVACY & SECURITY SCREEN
/// ============================================================

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  Future<void> _showChangePasswordDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final currentController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Change Password'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: currentController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Current Password',
                    ),
                    validator: _requiredValidator,
                  ),
                  TextFormField(
                    controller: newController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'New Password',
                    ),
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Use at least 8 characters';
                      }

                      if (!RegExp(r'[A-Z]').hasMatch(value) ||
                          !RegExp(r'[a-z]').hasMatch(value) ||
                          !RegExp(r'\d').hasMatch(value)) {
                        return 'Use uppercase, lowercase and a number';
                      }

                      return null;
                    },
                  ),
                  TextFormField(
                    controller: confirmController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirm New Password',
                    ),
                    validator: (value) {
                      if (value != newController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Connect this form to your secure password API.',
                    ),
                  ),
                );
              },
              child: const Text('Update Password'),
            ),
          ],
        );
      },
    );

    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
  }

  void _showInformation(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: const Text('Privacy & Security'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.shield_outlined,
            color: profilePrimary,
            size: 64,
          ),
          const SizedBox(height: 12),
          const Text(
            'Protect Your Account',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Manage your account security and learn how your data is handled.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 28),
          _SettingsTile(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Update your account password',
            onTap: () => _showChangePasswordDialog(context),
          ),
          _SettingsTile(
            icon: Icons.verified_user_outlined,
            title: 'Two-Step Verification',
            subtitle: 'Add another layer of account security',
            onTap: () => _showInformation(
              context,
              'Two-Step Verification',
              'Two-step verification is not enabled in this demo. '
                  'Connect your authentication provider to implement it.',
            ),
          ),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Learn how your information is used',
            onTap: () => _showInformation(
              context,
              'Privacy Policy',
              'Add your published CareMitra privacy policy here. '
                  'Explain the personal data collected, why it is used, '
                  'how it is protected, and how users can request deletion.',
            ),
          ),
          _SettingsTile(
            icon: Icons.delete_outline,
            title: 'Delete Account',
            subtitle: 'Request permanent account deletion',
            iconColor: Colors.red,
            onTap: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete Account?'),
                  content: const Text(
                    'Account deletion may permanently remove your profile '
                        'and related information. Do you want to continue?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(dialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(dialogContext, true),
                      child: const Text(
                        'Continue',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );

              if (confirmed == true && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Connect this action to your account deletion API.',
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// 5. HELP & SUPPORT SCREEN
/// ============================================================

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const List<Map<String, String>> _faqs = [
    {
      'question': 'How do I book a caregiver?',
      'answer':
      'Open the relevant care service, select a caregiver, '
          'choose your preferred date and time, and confirm your booking.',
    },
    {
      'question': 'How can I cancel a booking?',
      'answer':
      'Open My Bookings, select the relevant booking, and use the '
          'cancellation option. Cancellation rules may apply.',
    },
    {
      'question': 'How can I change my personal information?',
      'answer':
      'Open Profile, select Personal Information, edit your details, '
          'and save your changes.',
    },
    {
      'question': 'How can I contact support?',
      'answer':
      'Use the contact options provided by CareMitra support. '
          'Add your verified support phone number and email address '
          'to this screen.',
    },
  ];

  void _showSupportMessage(BuildContext context, String method) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Configure your official CareMitra $method details here.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: profilePrimary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.support_agent,
                  size: 58,
                  color: Colors.white,
                ),
                SizedBox(height: 12),
                Text(
                  'How can we help you?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Find answers or get in touch with our support team.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Contact Support',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: 'Email Support',
            subtitle: 'Send us your questions',
            onTap: () => _showSupportMessage(context, 'email'),
          ),
          _SettingsTile(
            icon: Icons.phone_outlined,
            title: 'Call Support',
            subtitle: 'Speak with our support team',
            onTap: () => _showSupportMessage(context, 'phone'),
          ),
          _SettingsTile(
            icon: Icons.report_problem_outlined,
            title: 'Report a Problem',
            subtitle: 'Tell us about an issue',
            onTap: () => _showSupportMessage(context, 'issue reporting'),
          ),
          const SizedBox(height: 24),
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ..._faqs.map(
                (faq) => Card(
              elevation: 0,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ExpansionTile(
                leading: const Icon(
                  Icons.help_outline,
                  color: profilePrimary,
                ),
                title: Text(
                  faq['question']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Text(
                    faq['answer']!,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// SHARED UI COMPONENTS
/// ============================================================

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = profilePrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

Widget _field({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  required bool enabled,
  TextInputType? keyboardType,
  String? Function(String?)? validator,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 8),
      TextFormField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: profilePrimary),
          filled: true,
          fillColor: enabled ? Colors.white : const Color(0xFFEEF2F6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E7EF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E7EF)),
          ),
        ),
      ),
    ],
  );
}

ButtonStyle _primaryButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: profilePrimary,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
  );
}

String? _requiredValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field is required';
  }
  return null;
}