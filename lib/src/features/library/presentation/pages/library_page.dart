import 'package:flutter/material.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Implement library search
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Implement filter options
            },
          ),
          PopupMenuButton<String>(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'sort',
                child: Text('Sort'),
              ),
              const PopupMenuItem(
                value: 'view',
                child: Text('Change view'),
              ),
              const PopupMenuItem(
                value: 'select',
                child: Text('Select all'),
              ),
            ],
            onSelected: (value) {
              // Handle menu selection
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Manga', icon: Icon(Icons.book)),
            Tab(text: 'Anime', icon: Icon(Icons.movie)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          MangaLibraryTab(),
          AnimeLibraryTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to browse to add new items
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class MangaLibraryTab extends StatelessWidget {
  const MangaLibraryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.book_outlined,
            size: 64,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No manga in your library',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Browse and add manga to get started',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class AnimeLibraryTab extends StatelessWidget {
  const AnimeLibraryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.movie_outlined,
            size: 64,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No anime in your library',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Browse and add anime to get started',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
