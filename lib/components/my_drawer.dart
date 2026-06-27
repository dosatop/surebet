import 'package:flutter/material.dart';
import 'package:surebet/components/my_list_tile.dart';
import 'package:surebet/main.dart';
import 'package:surebet/services/auth/auth_service.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void signOut() async {
    await AuthService().signOut();
    navigatorKey.currentState!.pushNamedAndRemoveUntil(
      "/loginRegisterPage",
      (route) => false,
    );

    print("Signed out successfully");
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "lib/assets/images/ball.png",
                  height: 50,
                  color: Theme.of(
                    context,
                  ).colorScheme.primary,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  "S U R E B E T",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    MyListTile(
                      label: "H O M E",
                      icon: Icons.home,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pop();
                      },
                    ),
                    MyListTile(
                      label: "S T A K E",
                      icon: Icons.stacked_bar_chart_outlined,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pop();
                        Navigator.pushNamed(
                          context,
                          "/stakePage",
                        );
                      },
                    ),
                    MyListTile(
                      label: "G A M E S",
                      icon: Icons.games,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pop();
                        Navigator.pushNamed(
                          context,
                          "/gamesPage",
                        );
                      },
                    ),
                    MyListTile(
                      label: "A C C O U N T",
                      icon: Icons.monetization_on,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pop();
                        Navigator.pushNamed(
                          context,
                          "/accountPage",
                        );
                      },
                    ),
                    MyListTile(
                      label: "S E T T I N G S",
                      icon: Icons.settings,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pop();
                        Navigator.pushNamed(
                          context,
                          "/settingsPage",
                        );
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 25.0,
                  ),
                  child: MyListTile(
                    label: "L O G   O U T",
                    icon: Icons.logout,
                    onTap: () => signOut(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
