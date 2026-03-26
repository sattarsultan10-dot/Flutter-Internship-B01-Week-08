import 'package:advance_firebase_realtime_apps/posts_app/provider/posts_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<PostsProvider>(context, listen: false);
    provider.fetchPosts();
    controller.addListener(() {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        provider.loadMore();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Posts")),
      body: Consumer<PostsProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              // 🔹 Search field
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search by title',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    provider.searchText = value.trim();
                    provider.applyFilters();
                  },
                ),
              ),

              // 🔹 Category & Sort dropdowns
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DropdownButton<String>(
                    value: provider.selectedCategory,
                    items: ['All', 'Sports', 'Tech', 'Business']
                        .map(
                          (cat) =>
                              DropdownMenuItem(value: cat, child: Text(cat)),
                        )
                        .toList(),
                    onChanged: (value) {
                      provider.selectedCategory = value!;
                      provider.applyFilters();
                    },
                  ),
                  DropdownButton<String>(
                    value: provider.sortby,
                    items: [
                      DropdownMenuItem(value: 'likes', child: Text("Likes")),
                      DropdownMenuItem(value: "date", child: Text("Date")),
                    ],
                    onChanged: (value) {
                      provider.sortby = value!;
                      provider.applyFilters();
                    },
                  ),
                ],
              ),

              // 🔹 Posts list
              Expanded(
                child: provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.posts.isEmpty
                    ? const Center(child: Text("No posts found"))
                    : ListView.builder(
                        controller: controller,
                        itemCount: provider.posts.length + 1,
                        itemBuilder: (context, index) {
                          if (index < provider.posts.length) {
                            final post = provider.posts[index];
                            return ListTile(
                              title: Text(post.title),
                              subtitle: Text(
                                "${post.category} • Likes: ${post.likes}",
                              ),
                            );
                          } else {
                            return provider.ismoreLoading
                                ? const Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                : const SizedBox();
                          }
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
