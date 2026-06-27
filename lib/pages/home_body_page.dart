import 'package:flutter/material.dart';
import 'package:surebet/components/my_games.dart';
import 'package:surebet/pages/bet_game_page.dart';
import 'package:surebet/services/api/surebet_api.dart';

class HomeBodyPage extends StatefulWidget {
  const HomeBodyPage({super.key});

  @override
  State<HomeBodyPage> createState() => _HomeBodyPageState();
}

class _HomeBodyPageState extends State<HomeBodyPage> {
  // List<MyGames> games = [
  Stream<List> games = Stream.empty();

  void getGames() async {
    try {
      Stream<List> status = SurebetApi.getGamesStream();
      // print(status); // prints: Server is connected and working
      setState(() {
        games = status;
      });
    } catch (e) {
      // print('Error: $e');
    }
  }

  goToBet(currentGame) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return BetGamePage(
        gameDetails: currentGame,
      );
    }));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getGames();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 10.0,
      ),
      child: StreamBuilder<List<dynamic>>(
        stream: SurebetApi
            .getGamesStream(), // or pass interval: Duration(seconds: 5)
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No games available.'));
          }
          final games = snapshot.data!;

          return ListView.builder(
            itemCount: games.length,
            itemBuilder: (context, index) {
              final currentGame = games[index];
              final gameName = currentGame["name"];
              DateTime matchTime = DateTime.parse(currentGame["time"]);
              final DateTime gameTime = matchTime.toLocal();
              final gameCategory = currentGame["competition"];
              final gameResult = "0 : 0";

              // final String firstTeamHex = currentGame["firstTeamColor"];
              // final String secondTeamHex = currentGame["secondTeamColor"];

// Convert hex to Color
              // final Color firstTeamColor =
              //     Color(int.parse("0xFF${firstTeamHex.substring(1)}"));
              // final Color secondTeamColor =
              //     Color(int.parse("0xFF${secondTeamHex.substring(1)}"));

              return MyGames(
                gameName: gameName,
                gameTime: gameTime,
                gameCategory: gameCategory,
                gameResult: gameResult,
                onTap: () => goToBet(currentGame),
                // firstTeamColor: firstTeamColor,
                // secondTeamColor: secondTeamColor,
              );
            },
          );
        },
      ),
    );
  }
}
