import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../auth/screens/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
  });

  Future<void> logout(
    BuildContext context,
  ) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),

            const CircleAvatar(
              radius: 55,
              backgroundColor:
                  Color(0xffFF6B35),
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              user?.displayName ??
                  'Traveler',
              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              user?.email ??
                  'No Email',
              style:
                  const TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(
              height: 40,
            ),

            _menuCard(
              icon: Icons.edit,
              title: 'Edit Profile',
              onTap: () {},
            ),

            _menuCard(
              icon: Icons.info,
              title: 'About Application',
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName:
                      'TripSplit',
                  applicationVersion:
                      '1.0.0',
                  applicationLegalese:
                      'Travel Expense Sharing App',
                );
              },
            ),

            _menuCard(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title:
                          const Text(
                        'Logout',
                      ),
                      content:
                          const Text(
                        'Are you sure?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(
                              context,
                            );
                          },
                          child:
                              const Text(
                            'Cancel',
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(
                              context,
                            );
                            logout(
                              context,
                            );
                          },
                          child:
                              const Text(
                            'Logout',
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 15),
      child: Material(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
                20),
        child: InkWell(
          borderRadius:
              BorderRadius.circular(
                  20),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.all(
                    20),
            child: Row(
              children: [
                Icon(
                  icon,
                  color:
                      const Color(
                    0xffFF6B35,
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: Text(
                    title,
                    style:
                        const TextStyle(
                      fontSize: 16,
                      fontWeight:
                          FontWeight
                              .w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons
                      .arrow_forward_ios,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}