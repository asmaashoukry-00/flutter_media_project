import 'package:flutter/material.dart';
import 'package:flutter_task_social_media/models/post_model.dart';
import 'package:flutter_task_social_media/models/comment_model.dart';
import 'package:flutter_task_social_media/services/posts_service.dart';

enum PostsStatus { initial, loading, loaded, error }

class PostsProvider with ChangeNotifier {
  PostsStatus _status = PostsStatus.initial;
  List<Post> _posts = [];
  List<Post> _filteredPosts = [];
  Post? _selectedPost;
  List<Comment> _comments = [];
  String? _errorMessage;
  String _searchQuery = '';

  // Getters
  PostsStatus get status => _status;
  List<Post> get posts => _posts;
  List<Post> get filteredPosts => _filteredPosts;
  Post? get selectedPost => _selectedPost;
  List<Comment> get comments => _comments;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get isLoading => _status == PostsStatus.loading;
  bool get hasError => _status == PostsStatus.error;

  // Load posts
  Future<void> loadPosts() async {
    _status = PostsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final posts = await PostsService.fetchPosts();
      _posts = posts;
      _filteredPosts = posts;
      _status = PostsStatus.loaded;
    } catch (e) {
      _errorMessage = 'Failed to load posts';
      _status = PostsStatus.error;
      print('Error loading posts: $e');
    }

    notifyListeners();
  }

  // Search posts
  Future<void> searchPosts(String query) async {
    _searchQuery = query;

    if (query.isEmpty) {
      _filteredPosts = _posts;
      notifyListeners();
      return;
    }

    _status = PostsStatus.loading;
    notifyListeners();

    try {
      final searchResults = await PostsService.searchPosts(query);
      _filteredPosts = searchResults;
      _status = PostsStatus.loaded;
    } catch (e) {
      // Fallback to local search
      _filteredPosts = _posts.where((post) =>
        post.title.toLowerCase().contains(query.toLowerCase()) ||
        post.body.toLowerCase().contains(query.toLowerCase()) ||
        post.tags.any((tag) => tag.toLowerCase().contains(query.toLowerCase()))
      ).toList();
      _status = PostsStatus.loaded;
      print('API search failed, using local search: $e');
    }

    notifyListeners();
  }

  // Load post details and comments
  Future<void> loadPostDetails(int postId) async {
    _status = PostsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Load detailed post data
      final detailedPost = await PostsService.fetchPostById(postId);
      if (detailedPost != null) {
        _selectedPost = detailedPost;
      }

      // Load comments
      final comments = await PostsService.fetchPostComments(postId);
      _comments = comments;
      _status = PostsStatus.loaded;
    } catch (e) {
      _errorMessage = 'Failed to load post details';
      _status = PostsStatus.error;
      print('Error loading post details: $e');
    }

    notifyListeners();
  }

  // Clear selected post
  void clearSelectedPost() {
    _selectedPost = null;
    _comments = [];
    notifyListeners();
  }

  // Clear search
  void clearSearch() {
    _searchQuery = '';
    _filteredPosts = _posts;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Refresh posts
  Future<void> refreshPosts() async {
    await loadPosts();
  }
}