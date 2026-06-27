import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surebet/components/balance_card.dart';
import 'package:surebet/components/bets_banner.dart';
import 'package:surebet/components/my_drawer.dart';
import 'package:surebet/components/my_elevated_button.dart';
import 'package:surebet/components/my_list_tile.dart';
import 'package:surebet/components/stats_row.dart';
import 'package:surebet/components/top_predictions_card.dart';
import 'package:surebet/pages/account_page.dart';
import 'package:surebet/pages/bookings_page.dart';
import 'package:surebet/pages/home_body_page.dart';
import 'package:surebet/services/auth/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  int currentPageIndex = 0;
  // DateTime? _pausedTime;
  final Duration maxInactivity = Duration(minutes: 5);

  changeCurrentPage(index) {
    setState(() {
      currentPageIndex = index;
    });
  }

  List pages = [HomeBodyPage(), BookingsPage(), AccountPage()];

  Future<String> getUserImage() async {
    return AuthService().getUserImage();
  }

  Future<String> getUsername() async {
    return AuthService().getDisplayName();
  }

  void signOut() async {
    // await AuthService().signOut();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);

    // Navigate to login or landing page after sign out
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/loginRegisterPage',
      (route) => false,
    );
  }

  // void checkServer() async {
  //   try {
  //     String status = await SurebetApi.getServerStatus();
  //     print(status); // prints: Server is connected and working
  //   } catch (e) {
  //     print('Error: $e');
  //   }
  // }

  @override
  void initState() {
    super.initState();

    // AuthService().setBiometricsEnabled();
  }

  // @override
  // void dispose() {
  //   WidgetsBinding.instance.removeObserver(this);
  //   SharedPreferences.getInstance().then((prefs) {
  //     prefs.setString('last_page', 'home');
  //   });
  //   super.dispose();
  // }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.paused) {
  //     _pausedTime = DateTime.now();
  //   } else if (state == AppLifecycleState.resumed) {
  //     if (_pausedTime != null &&
  //         DateTime.now().difference(_pausedTime!) > maxInactivity) {
  //       // App was in background too long, sign out
  //       signOut();
  //     }
  //   }
  // }
  final List<String> cards = [
    "Card 1",
    "Card 2",
    "Card 3",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(children: [
          // BalanceCard(),
          SizedBox(
            height: 180,
            width: double.infinity,
            child: Card(
              // elevation: 12,
              // color: Colors.grey[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  15,
                ),
              ),
              child: ListTile(
                contentPadding: EdgeInsetsGeometry.all(
                  22,
                ),
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "TOTAL BALANCE",
                      style: TextStyle(
                        // color: Theme.of(
                        //   context,
                        // ).colorScheme.secondary,
                        fontSize: 16,
                        fontWeight: FontWeight(
                          700,
                        ),
                      ),
                    ),
                    Text(
                      "\$12,450.80",
                      style: TextStyle(
                        fontWeight: FontWeight(
                          700,
                        ),
                        fontSize: 34,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        MyElevatedButton(
                          icon: Icons.add_circle_rounded,
                          name: "Deposit",
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        MyElevatedButton(
                          name: "Withdraw",
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.tertiary,
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.secondary,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),

          StatsRow(),
          Column(
            children: [
              PredictionCard(
                team1: "Man City",
                team2: "Liverpool",
                odds1: "1.45",
                odds2: "3.80",
                confidence: 94,
                buttonText: "Back Man City",
              ),
              PredictionCard(
                team1: "Man City",
                team2: "Liverpool",
                odds1: "1.45",
                odds2: "3.80",
                confidence: 94,
                buttonText: "Back Man City",
              ),
              PredictionCard(
                team1: "Barcelona",
                team2: "Real Madrid",
                odds1: "2.10",
                odds2: "1.95",
                confidence: 88,
                buttonText: "Back Real Madrid",
                highlight: false,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 5,
                children: [
                  RecommendedBets(
                    image: 'lib/assets/images/stadium.jpg',
                  ),
                  RecommendedBets(
                    image: 'lib/assets/images/stadium.jpg',
                  ),
                  RecommendedBets(
                    image: 'lib/assets/images/stadium.jpg',
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
      drawer: MyDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(
          Icons.add,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        currentIndex: currentPageIndex,
        selectedItemColor:
            Theme.of(context).colorScheme.onSurface, // active color
        unselectedItemColor:
            Theme.of(context).colorScheme.primary, // inactive color
        type: BottomNavigationBarType.shifting,
        onTap: changeCurrentPage,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: "Home",
            // backgroundColor: Theme.of(
            //   context,
            // ).colorScheme.primary,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.book,
            ),
            label: "Bookings",
            // backgroundColor: Theme.of(
            //   context,
            // ).colorScheme.primary,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.monetization_on,
            ),
            label: "Account",
            // backgroundColor: Theme.of(
            //   context,
            // ).colorScheme.primary,
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    // Your existing _buildAppBar implementation here (unchanged)
    switch (currentPageIndex) {
      case 0:
        return AppBar(
          title: Text(
            "SURE BET",
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.secondary,
              fontWeight: FontWeight(
                700,
              ),
            ),
          ),
          //   children: [

          // FutureBuilder<String>(
          //   future: getUsername(),
          //   builder:
          //       (BuildContext context, AsyncSnapshot<String> snapshot) {
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return Text("Loading...");
          //     } else if (snapshot.hasError) {
          //       return Text("Error loading username");
          //     } else {
          //       return Text("Welcome back, ${snapshot.data}");
          //     }
          //   },
          // ),
          //   ],
          // ),
          actions: [
            IconButton(
              tooltip: "Notifications",
              onPressed: () {
                signOut();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(
                    duration: Duration(
                      seconds: 1,
                    ),
                    content: Text(
                      "Signed out successsfully",
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.notifications,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 10.0,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  6,
                ), // small radius = rectangle with slight rounding
                child: SizedBox(
                  width: 30,
                  height: 30,
                  child: FutureBuilder<String>(
                    future: getUserImage(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done &&
                          snapshot.hasData &&
                          snapshot.data!.isNotEmpty) {
                        return Image.network(
                          snapshot.data!,
                          fit: BoxFit.cover,
                        );
                      } else {
                        return Image.asset(
                          'lib/assets/images/surebet_original.png',
                          fit: BoxFit.cover,
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      case 1:
        return AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            "Bookings",
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
              ),
            ),
            PopupMenuButton(
              icon: Icon(
                Icons.more_vert,
              ),
              onSelected: (value) {
                // if(value)
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem(
                  value: "New group",
                  child: Text("New group"),
                ),
                PopupMenuItem(
                  value: "New broadcast",
                  child: Text("New broadcast"),
                ),
                PopupMenuItem(
                  value: "Linked devices",
                  child: Text("Linked devices"),
                ),
                PopupMenuItem(
                  value: "Starred",
                  child: Text("Starred"),
                ),
                PopupMenuItem(
                  value: "Read all",
                  child: Text("Read all"),
                ),
                PopupMenuItem(
                  value: "Settings",
                  child: Text("Settings"),
                ),
              ],
            ),
          ],
        );
      case 2:
        return const PreferredSize(
          preferredSize: Size.zero,
          child: SizedBox(),
        );
      case 3:
        return AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
        );
      default:
        return AppBar();
    }
  }
}
