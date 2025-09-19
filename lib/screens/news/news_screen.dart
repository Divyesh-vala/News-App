import 'package:flutter/material.dart';
import 'package:news_app/screens/news/news_stream.dart';
import 'package:news_app/screens/news_details/news_details_screen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  int tabIndex = 0;
  @override
  void initState() {
    super.initState();
    getNews();
  }

  getNews() async {
    newsStream.getNewsByCategory(newsStream.categories[tabIndex].toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: newsStream.categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text('News'),
          bottom: TabBar(
            onTap: (value) {
              setState(() {
                tabIndex = value;
              });
              getNews();
            },
            indicatorSize: TabBarIndicatorSize.tab,
            isScrollable: true,

            tabs: List.generate(
              newsStream.categories.length,
              (index) => Tab(text: newsStream.categories[index]),
            ),
          ),
        ),
        body: StreamBuilder(
          stream: newsStream.stream,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 8),
                itemCount: snapshot.data?.articles?.length,
                itemBuilder:
                    (context, index) => InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => NewsDetailsScreen(
                                  url: snapshot.data?.articles?[index].url,
                                ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        margin: const EdgeInsets.all(8.0),
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              snapshot.data?.articles?[index].title ?? '',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    snapshot.data?.articles?[index].content ??
                                        '',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(5),
                                  child: Image.network(
                                    snapshot.data?.articles?[index].image ?? '',
                                    height:
                                        MediaQuery.of(context).size.width * 0.4,
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                snapshot.data?.articles?[index].source?.name ??
                                    '',
                                style: TextStyle(color: Colors.orange),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  children: [
                    Text('No news data found!'),
                    const SizedBox(height: 5),
                    TextButton(
                      onPressed: () {
                        getNews();
                      },
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
