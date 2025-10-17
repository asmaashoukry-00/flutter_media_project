import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_task_social_media/providers/auth_provider.dart';
import 'package:flutter_task_social_media/screens/home_screen.dart';
import 'package:flutter_task_social_media/screens/login_screen.dart';
import 'package:flutter_task_social_media/screens/profile_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  _buildDrawerOption(Icon icon, String title, void Function() onTap) {
    return ListTile(
      leading: icon,
      title: Text(
        title,
        style: const TextStyle(fontSize: 20),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.user;

        return Drawer(
          child: Column(
            children: [
              Stack(
                children: [
                  Image(
                    height: 200.0,
                    width: double.infinity,
                    image: AssetImage(user?.backgroundImageUrl ?? 'assets/images/user_background.jpg'),
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: 20.0,
                    bottom: 20.0,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          height: 100.0,
                          width: 100.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 3.0,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          child: ClipOval(
                              child: Image(
                            image: user?.profileImageUrl != null && user!.profileImageUrl!.startsWith('http')
                                ? NetworkImage(user.profileImageUrl!)
                                : const AssetImage('assets/images/user.jpg'),
                            fit: BoxFit.cover,
                          )),
                        ),
                        const SizedBox(
                          width: 6.0,
                        ),
                        Text(
                          user?.name ?? 'User',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 25.0,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20,),
              _buildDrawerOption(
                const Icon(Icons.dashboard),
                'Home',
                () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomeScreen(),
                  ),
                ),
              ),

              _buildDrawerOption(const Icon(Icons.chat), 'Chat', () {}),
              _buildDrawerOption(const Icon(Icons.location_on), 'Map', () {}),
              _buildDrawerOption(
                  const Icon(Icons.account_circle), 'Profile', () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  ),),
              _buildDrawerOption(const Icon(Icons.settings), 'Setting', () {}),
              Expanded(
                  child: Align(
                alignment: FractionalOffset.topCenter,
                child: _buildDrawerOption(
                  const Icon(Icons.logout),
                  'logout',
                  () {
                    authProvider.logout();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                ),
              ))
            ],
          ),
        );
      },
    );
  }
}
