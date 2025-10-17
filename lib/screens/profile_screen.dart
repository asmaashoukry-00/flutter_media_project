import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_task_social_media/providers/user_provider.dart';
import 'package:flutter_task_social_media/widgets/custom_drawer.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    // Load user data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().loadCurrentUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        if (userProvider.isLoading) {
          return Scaffold(
            key: _scaffoldKey,
            drawer: const CustomDrawer(),
            appBar: AppBar(
              title: const Text('Profile'),
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (userProvider.hasError) {
          return Scaffold(
            key: _scaffoldKey,
            drawer: const CustomDrawer(),
            appBar: AppBar(
              title: const Text('Profile'),
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    userProvider.errorMessage ?? 'An error occurred',
                    style: const TextStyle(color: Colors.red, fontSize: 16.0),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16.0),
                  ElevatedButton(
                    onPressed: () => userProvider.loadCurrentUser(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final user = userProvider.user;
        if (user == null) {
          return Scaffold(
            key: _scaffoldKey,
            drawer: const CustomDrawer(),
            appBar: AppBar(
              title: const Text('Profile'),
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
            ),
            body: const Center(child: Text('No user data available')),
          );
        }
        return Scaffold(
          key: _scaffoldKey,
          drawer: const CustomDrawer(),
          appBar: AppBar(
            title: const Text('Profile'),
            backgroundColor: Colors.white,
            iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Header
                Center(
                  child: Column(
                    children: [
                      // Profile Image
                      CircleAvatar(
                        radius: 60.0,
                        backgroundImage:
                            user.image != null && user.image!.startsWith('http')
                            ? NetworkImage(user.image!)
                            : null,
                        child:
                            user.image == null ||
                                !user.image!.startsWith('http')
                            ? const Icon(Icons.person, size: 60.0)
                            : null,
                      ),
                      const SizedBox(height: 16.0),

                      // Name
                      Text(
                        user.name ?? 'User',
                        style: const TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // Username
                      if (user.username != null)
                        Text(
                          '@${user.username}',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.grey[600],
                          ),
                        ),

                      const SizedBox(height: 8.0),

                      // Email
                      if (user.email != null)
                        Text(
                          user.email!,
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.grey[700],
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 32.0),

                // Personal Information
                _buildSectionTitle('Personal Information'),
                _buildInfoCard([
                  if (user.firstName != null && user.lastName != null)
                    _buildInfoRow(
                      'Full Name',
                      '${user.firstName} ${user.lastName}',
                    ),
                  if (user.age != null)
                    _buildInfoRow('Age', user.age.toString()),
                  if (user.gender != null)
                    _buildInfoRow('Gender', user.gender!),
                  if (user.birthDate != null)
                    _buildInfoRow('Birth Date', user.birthDate!),
                  if (user.bloodGroup != null)
                    _buildInfoRow('Blood Group', user.bloodGroup!),
                  if (user.height != null)
                    _buildInfoRow('Height', '${user.height} cm'),
                  if (user.weight != null)
                    _buildInfoRow('Weight', '${user.weight} kg'),
                  if (user.eyeColor != null)
                    _buildInfoRow('Eye Color', user.eyeColor!),
                  if (user.hairColor != null)
                    _buildInfoRow('Hair Color', user.hairColor!),
                ]),

                const SizedBox(height: 24.0),

                // Contact Information
                _buildSectionTitle('Contact Information'),
                _buildInfoCard([
                  if (user.phone != null) _buildInfoRow('Phone', user.phone!),
                  if (user.email != null) _buildInfoRow('Email', user.email!),
                  if (user.ip != null) _buildInfoRow('IP Address', user.ip!),
                ]),

                const SizedBox(height: 24.0),

                // Address Information
                if (user.address != null) ...[
                  _buildSectionTitle('Address'),
                  _buildInfoCard([
                    if (user.address!.address != null)
                      _buildInfoRow('Street', user.address!.address!),
                    if (user.address!.city != null)
                      _buildInfoRow('City', user.address!.city!),
                    if (user.address!.state != null)
                      _buildInfoRow('State', user.address!.state!),
                    if (user.address!.postalCode != null)
                      _buildInfoRow('Postal Code', user.address!.postalCode!),
                    if (user.address!.country != null)
                      _buildInfoRow('Country', user.address!.country!),
                  ]),
                  const SizedBox(height: 24.0),
                ],

                // Company Information
                if (user.company != null) ...[
                  _buildSectionTitle('Company'),
                  _buildInfoCard([
                    if (user.company!.name != null)
                      _buildInfoRow('Company', user.company!.name!),
                    if (user.company!.title != null)
                      _buildInfoRow('Job Title', user.company!.title!),
                    if (user.company!.department != null)
                      _buildInfoRow('Department', user.company!.department!),
                  ]),
                  const SizedBox(height: 24.0),
                ],

                // Education
                if (user.university != null) ...[
                  _buildSectionTitle('Education'),
                  _buildInfoCard([
                    _buildInfoRow('University', user.university!),
                  ]),
                  const SizedBox(height: 24.0),
                ],

                // Bank Information
                if (user.bank != null) ...[
                  _buildSectionTitle('Bank Information'),
                  _buildInfoCard([
                    if (user.bank!.cardNumber != null)
                      _buildInfoRow(
                        'Card Number',
                        '**** **** **** ${user.bank!.cardNumber!.substring(user.bank!.cardNumber!.length - 4)}',
                      ),
                    if (user.bank!.cardType != null)
                      _buildInfoRow('Card Type', user.bank!.cardType!),
                    if (user.bank!.currency != null)
                      _buildInfoRow('Currency', user.bank!.currency!),
                  ]),
                  const SizedBox(height: 24.0),
                ],

                // Crypto Information
                if (user.crypto != null) ...[
                  _buildSectionTitle('Crypto Wallet'),
                  _buildInfoCard([
                    if (user.crypto!.coin != null)
                      _buildInfoRow('Coin', user.crypto!.coin!),
                    if (user.crypto!.wallet != null)
                      _buildInfoRow(
                        'Wallet',
                        user.crypto!.wallet!.substring(0, 10) + '...',
                      ),
                    if (user.crypto!.network != null)
                      _buildInfoRow('Network', user.crypto!.network!),
                  ]),
                  const SizedBox(height: 24.0),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.0,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14.0, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
