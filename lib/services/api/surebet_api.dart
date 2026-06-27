import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';

class SurebetApi {
  static const String baseUrl = "https://surebet-wync.onrender.com";

  static Future<String> getServerStatus() async {
    final response = await http.get(
      Uri.parse('$baseUrl/'),
    );

    if (response.statusCode == 200) {
      // return response.body;
      final Map<String, dynamic> jsonData = jsonDecode(response.body);

      return jsonData['message'] ??
          'No message found'; // Should be "Server is connected and working"
    } else {
      throw Exception('Failed to load server status');
    }
  }

  static Future<String> uploadPhoto(File imageFile) async {
    final uri = Uri.parse('$baseUrl/upload');

    var request = http.MultipartRequest('POST', uri);
    request.files
        .add(await http.MultipartFile.fromPath('photo', imageFile.path));

    // Send the request
    final streamedResponse = await request.send();

    // Convert streamed response to regular response
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);
      print(jsonData["photoUrl"]);
      // Return the uploaded image URL
      return jsonData['photoUrl'] ?? '';
    } else {
      throw Exception('Failed to upload image: ${response.reasonPhrase}');
    }
  }

  static Stream<List<dynamic>> getGamesStream(
      {Duration interval = const Duration(
        seconds: 3,
      )}) async* {
    final box = await Hive.openBox('cacheBox');
    // await box.clear();
    if (box.isNotEmpty) {
      var cachedData = box.get('cachedGames', defaultValue: []);
      yield cachedData;
      // print(cachedData);

      try {
        final response = await http.get(
          Uri.parse('$baseUrl/games'),
        );

        if (response.statusCode == 200) {
          final List<dynamic> jsonData = jsonDecode(response.body);
          await box.put('cachedGames', jsonData); // Cache it
          var cachedData = box.get('cachedGames', defaultValue: []);
          yield cachedData;
          // print(cachedData);
        } else {
          throw Exception('Failed to load games');
        }
      } catch (e) {
        // var box = Hive.box('cacheBox');
        var cachedData = box.get('cachedGames', defaultValue: []);
        yield cachedData;
      }
    } else {
      while (true) {
        try {
          final response = await http.get(
            Uri.parse('$baseUrl/games'),
          );

          if (response.statusCode == 200) {
            final List<dynamic> jsonData = jsonDecode(response.body);
            await box.put('cachedGames', jsonData); // Cache it
            var cachedData = box.get('cachedGames', defaultValue: []);
            yield cachedData;
            // print(cachedData);
          } else {
            throw Exception('Failed to load games');
          }
        } catch (e) {
          // var box = Hive.box('cacheBox');
          var cachedData = box.get('cachedGames', defaultValue: []);
          yield cachedData;
        }

        await Future.delayed(interval); // wait before next fetch
      }
    }
  }
}
