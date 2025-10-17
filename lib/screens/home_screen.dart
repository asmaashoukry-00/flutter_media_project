import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_task_social_media/providers/posts_provider.dart';
import 'package:flutter_task_social_media/widgets/custom_drawer.dart';
import 'package:flutter_task_social_media/widgets/following_users.dart';
import 'package:flutter_task_social_media/widgets/post_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load posts when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostsProvider>().loadPosts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchPosts(String query) {
    context.read<PostsProvider>().searchPosts(query);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PostsProvider>(
      builder: (context, postsProvider, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            iconTheme: IconThemeData(
              color: Theme.of(context).primaryColor,
            ),
            centerTitle: true,
            title: Text(
              'SOCIAL MEDIA',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 10.0,
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60.0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search posts...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                    contentPadding: const EdgeInsets.symmetric(vertical: 0.0),
                  ),
                  onChanged: _searchPosts,
                ),
              ),
            ),
          ),
          drawer: CustomDrawer(),
          body: postsProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : postsProvider.hasError
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            postsProvider.errorMessage ?? 'An error occurred',
                            style: const TextStyle(color: Colors.red, fontSize: 16.0),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16.0),
                          ElevatedButton(
                            onPressed: () => postsProvider.loadPosts(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        const FollowingUsers(),
                        Expanded(
                          child: PostsGrid(
                            title: postsProvider.searchQuery.isNotEmpty ? 'Search Results' : 'Posts',
                            posts: postsProvider.filteredPosts,
                          ),
                        ),
                      ],
                    ),
        );
      },
    );
  }
}
