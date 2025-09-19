import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/screens/news/news_model.dart';

class NewsStream {
  final StreamController<NewsModel?> _controller =
      StreamController<NewsModel?>.broadcast();

  List<String> categories = [
    "General",
    "World",
    "Nation",
    "Business",
    "Technology",
    "Entertainment",
    "Sports",
    "Science",
    "Health",
  ];

  /// Expose the stream
  Stream<NewsModel?> get stream => _controller.stream;

  String apikey = 'e2f335e9a35cdb3b4bf8c57b0f708f1d';

  /// Fetch NEWS API and push states into the stream
  Future<void> getNewsByCategory(String category) async {
    Uri url = Uri.parse(
      'https://gnews.io/api/v4/top-headlines?category=$category&lang=en&country=us&max=10&apikey=$apikey',
    );
    print("Url - $url");
    _controller.add(null);
    await http
        .get(url)
        .then((response) {
          print("Status code - ${response.statusCode}");
          print("Response - ${response.body}");
          if (response.statusCode == 200) {
            NewsModel newsModel = NewsModel.fromJson(jsonDecode(response.body));
            _controller.add(newsModel);
          }
        })
        .onError((error, stackTrace) {
          _controller.addError(error.toString());
        });
  }

  /// Clean up
  void dispose() {
    _controller.close();
  }
}

NewsStream newsStream = NewsStream();
