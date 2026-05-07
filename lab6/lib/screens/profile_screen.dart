import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    final themeProvider =
        Provider.of<ThemeProvider>(context);

    final isDark =
        themeProvider.isDark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',

          style: TextStyle(
            color:
                isDark
                    ? Colors.white
                    : Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const SizedBox(height: 30),

            /// AVATAR
            CircleAvatar(
              radius: 60,
              backgroundColor:
                  Colors.deepPurple,

              child: const Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            /// NAME
            Text(
              'Nguyễn Gia Bảo',

              style: TextStyle(
                color:
                    isDark
                        ? Colors.white
                        : Colors.black,

                fontSize: 28,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// MSSV
            Text(
              'MSSV: 2224802010004',

              style: TextStyle(
                color:
                    Colors.grey.shade500,

                fontSize: 17,
              ),
            ),

            const SizedBox(height: 30),

            /// EMAIL
            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color:
                    isDark
                        ? Colors.white10
                        : Colors
                            .grey
                            .shade100,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Row(
                children: [
                  const Icon(
                    Icons.email,
                    color:
                        Colors.deepPurple,
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      user?.email ?? '',

                      style: TextStyle(
                        color:
                            isDark
                                ? Colors.white
                                : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// DARK MODE
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),

              decoration: BoxDecoration(
                color:
                    isDark
                        ? Colors.white10
                        : Colors
                            .grey
                            .shade100,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: SwitchListTile(
                value: isDark,

                onChanged: (value) {
                  themeProvider
                      .toggleTheme();
                },

                title: Text(
                  'Dark Mode',

                  style: TextStyle(
                    color:
                        isDark
                            ? Colors.white
                            : Colors.black,
                  ),
                ),

                secondary: Icon(
                  isDark
                      ? Icons.dark_mode
                      : Icons.light_mode,

                  color:
                      Colors.deepPurple,
                ),
              ),
            ),

            const Spacer(),

            /// LOGOUT
            SizedBox(
              width: double.infinity,
              height: 58,

              child:
                  ElevatedButton.icon(
                onPressed: () async {
                  await FirebaseAuth
                      .instance
                      .signOut();

                  if (context
                      .mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) =>
                                const LoginScreen(),
                      ),
                    );
                  }
                },

                icon: const Icon(
                  Icons.logout,
                ),

                label: const Text(
                  'Logout',
                ),

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.red,

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}