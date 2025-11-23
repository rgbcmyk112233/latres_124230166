import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/amiibo_card.dart';
import '../widgets/loading_indicator.dart';
import './detail.screen.dart';

class AmiiboListScreen extends StatefulWidget {
  const AmiiboListScreen({super.key});

  @override
  State<AmiiboListScreen> createState() => _AmiiboListScreenState();
}

class _AmiiboListScreenState extends State<AmiiboListScreen> {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<Amiibo> _amiibos = [];
  bool _isLoading = true;
  List<String> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      await _loadFavorites();
      await _loadAmiibos();
    } catch (e) {
      _showErrorSnackBar('Failed to load data: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadAmiibos() async {
    final amiibos = await _apiService.getAmiibos();
    setState(() {
      _amiibos = amiibos;
    });
  }

  Future<void> _loadFavorites() async {
    final favorites = await _storageService.getFavorites();
    setState(() {
      _favorites = favorites;
    });
  }

  Future<void> _toggleFavorite(String id) async {
    try {
      if (_favorites.contains(id)) {
        await _storageService.removeFavorite(id);
      } else {
        await _storageService.addFavorite(id);
      }

      await _loadFavorites();
    } catch (e) {
      _showErrorSnackBar('Failed to update favorites: $e');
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
          isFavorite: _favorites.contains(amiibo.id),
          onToggleFavorite: _toggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const LoadingIndicator()
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.7,
              ),
              itemCount: _amiibos.length,
              itemBuilder: (context, index) {
                final amiibo = _amiibos[index];
                final isFavorite = _favorites.contains(amiibo.id);

                return AmiiboCard(
                  amiibo: amiibo,
                  isFavorite: isFavorite,
                  onTap: () => _navigateToDetail(amiibo),
                  onFavoriteToggle: () => _toggleFavorite(amiibo.id),
                );
              },
            ),
          );
  }
}
