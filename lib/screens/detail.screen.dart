import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../widgets/detail_row.dart';

class DetailScreen extends StatefulWidget {
  final Amiibo amiibo;
  final bool isFavorite;
  final Function(String) onToggleFavorite;

  const DetailScreen({
    super.key,
    required this.amiibo,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    widget.onToggleFavorite(widget.amiibo.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.amiibo.name),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(widget.amiibo.image, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Basic Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DetailRow(label: 'Name', value: widget.amiibo.name),
                    DetailRow(
                      label: 'Game Series',
                      value: widget.amiibo.gameSeries,
                    ),
                    DetailRow(
                      label: 'Amiibo Series',
                      value: widget.amiibo.amiiboSeries,
                    ),
                    DetailRow(label: 'Type', value: widget.amiibo.type),
                    DetailRow(
                      label: 'Character',
                      value: widget.amiibo.character,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Release Dates',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DetailRow(
                      label: 'Australia',
                      value: widget.amiibo.release.au,
                    ),
                    DetailRow(label: 'Europe', value: widget.amiibo.release.eu),
                    DetailRow(label: 'Japan', value: widget.amiibo.release.jp),
                    DetailRow(
                      label: 'North America',
                      value: widget.amiibo.release.na,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
