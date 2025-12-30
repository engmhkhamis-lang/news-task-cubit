import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_task/cubits/cubit_news/news_list_cubit.dart';
import 'package:news_task/presentation/widgets/newslist_card.dart';

class NewslistScreen extends StatefulWidget {
  const NewslistScreen({super.key});

  @override
  State<NewslistScreen> createState() => _NewslistScreenState();
}

class _NewslistScreenState extends State<NewslistScreen> {
  TextEditingController searchController = TextEditingController();
  String currentState = "initial";
  List<dynamic> news = [];

  @override
  void initState() {
    super.initState();
    context.read<NewsListCubit>().fetchNews("Egypt");
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NewsListCubit, NewsListState>(
      listener: (context, state) {
        if (state is NewsListLoaded) {
          searchController.clear();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const Text("Top App"),
              SizedBox(width: 10),

              Expanded(
                child: TextField(
                  decoration: const InputDecoration(hintText: 'Search...'),
                  controller: searchController,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search, size: 24),
                onPressed: () => context.read<NewsListCubit>().fetchNews(
                  searchController.text,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<NewsListCubit, NewsListState>(
          builder: (context, state) {
            switch (state) {
              case NewsListLoding():
                return const Center(child: Text("Welcome! Loading news..."));
              case NewsListLoaded(news: final news):
                return ListView.builder(
                  itemCount: news.length,
                  itemBuilder: (context, index) {
                    return NewslistCard(news: state.news[index]);
                  },
                );
              case NewsListError():
                return const Center(
                  child: Text("An error occurred while fetching news."),
                );
            }
          },
        ),
      ),
    );
  }
}
