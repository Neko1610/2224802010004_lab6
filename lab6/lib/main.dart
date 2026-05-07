import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'providers/music_provider.dart';
import 'providers/theme_provider.dart';

import 'screens/login_screen.dart';
import 'screens/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// FIREBASE INIT
  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  /// FIRESTORE SETTINGS
  FirebaseFirestore.instance.settings =
      const Settings(
        persistenceEnabled: true,
      );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        /// MUSIC
        ChangeNotifierProvider(
          create: (_) => MusicProvider(),
        ),

        /// THEME
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
      ],

      child: Consumer<ThemeProvider>(
        builder: (
          context,
          themeProvider,
          child,
        ) {
          return MaterialApp(
            debugShowCheckedModeBanner:
                false,

            title: 'Music App',

            /// THEME MODE
            themeMode:
                themeProvider.isDark
                    ? ThemeMode.dark
                    : ThemeMode.light,

            /// LIGHT THEME
            theme: ThemeData(
              brightness:
                  Brightness.light,

              primarySwatch:
                  Colors.deepPurple,

              scaffoldBackgroundColor:
                  Colors.white,

              appBarTheme:
                  const AppBarTheme(
                    centerTitle: true,
                    backgroundColor:
                        Colors.white,
                    foregroundColor:
                        Colors.black,
                    elevation: 0,
                  ),

              inputDecorationTheme:
                  InputDecorationTheme(
                    filled: true,

                    fillColor:
                        Colors.grey.shade100,

                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
            ),

            /// DARK THEME
            darkTheme: ThemeData(
              brightness:
                  Brightness.dark,

              scaffoldBackgroundColor:
                  const Color(
                    0xff121212,
                  ),

              appBarTheme:
                  const AppBarTheme(
                    centerTitle: true,
                    backgroundColor:
                        Colors.transparent,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                  ),

              inputDecorationTheme:
                  InputDecorationTheme(
                    filled: true,

                    fillColor:
                        Colors.white10,

                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
            ),

            /// START SCREEN
            home:
                FirebaseAuth
                            .instance
                            .currentUser ==
                        null
                    ? const LoginScreen()
                    : const MainNavigation(),
          );
        },
      ),
    );
  }
}