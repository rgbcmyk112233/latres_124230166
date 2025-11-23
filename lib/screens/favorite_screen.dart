import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/loading_indicator.dart';
import './detail.screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<Amiibo> _favoriteAmiibos = [];
  bool _isLoading = true;
  List<String> _favoriteIds = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      _favoriteIds = await _storageService.getFavorites();
      await _loadFavoriteAmiibos();
    } catch (e) {
      _showErrorSnackBar('Failed to load favorites: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadFavoriteAmiibos() async {
    final allAmiibos = await _apiService.getAmiibos();
    setState(() {
      _favoriteAmiibos = allAmiibos
          .where((amiibo) => _favoriteIds.contains(amiibo.id))
          .toList();
    });
  }

  Future<void> _removeFavorite(String id) async {
    try {
      await _storageService.removeFavorite(id);
      await _loadFavorites();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Amiibo removed from favorites'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      _showErrorSnackBar('Failed to remove favorite: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _navigateToDetail(Amiibo amiibo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          amiibo: amiibo,
          isFavorite: true,
          onToggleFavorite: _removeFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const LoadingIndicator()
        : _favoriteAmiibos.isEmpty
        ? const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No favorites yet',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Text(
                  'Add some amiibos to your favorites!',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: _favoriteAmiibos.length,
              itemBuilder: (context, index) {
                final amiibo = _favoriteAmiibos[index];
                return Dismissible(
                  key: Key(amiibo.id),
                  direction: DismissDirection.horizontal,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    _removeFavorite(amiibo.id);
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          amiibo.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        amiibo.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(amiibo.gameSeries),
                      trailing: const Icon(Icons.favorite, color: Colors.red),
                      onTap: () => _navigateToDetail(amiibo),
                    ),
                  ),
                );
              },
            ),
          );
  }
}
