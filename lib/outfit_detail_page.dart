import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/collection_provider.dart';
import 'package:myapp/favorites_provider.dart';
import 'package:myapp/item_detail_page.dart';
import 'package:myapp/outfit_model.dart';
import 'package:provider/provider.dart';

class OutfitDetailPage extends StatelessWidget {
  final Outfit outfit;

  const OutfitDetailPage({super.key, required this.outfit});

  @override
  Widget build(BuildContext context) {
    final collectionProvider = Provider.of<CollectionProvider>(context);
    final isCollected = collectionProvider.isInCollection(outfit);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                outfit.name,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                color: Colors.grey[300],
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 100,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(isCollected ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () {
                  collectionProvider.toggleCollection(outfit);
                },
                tooltip: 'Simpan ke Koleksi',
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deskripsi',
                    style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    outfit.description,
                    style: GoogleFonts.lato(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Item dalam Outfit Ini',
                    style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = outfit.items[index];
                final favoritesProvider = Provider.of<FavoritesProvider>(context);
                final isFavorited = favoritesProvider.isFavorite(item);

                return ListTile(
                  leading: Container(
                    width: 56,
                    height: 56,
                    color: Colors.grey[300],
                    child: Icon(Icons.image_outlined, color: Colors.grey[600]),
                  ),
                  title: Text(item.name, style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
                  subtitle: Text(item.brand, style: GoogleFonts.lato()),
                  trailing: IconButton(
                    icon: Icon(
                      isFavorited ? Icons.favorite : Icons.favorite_border,
                      color: isFavorited ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      favoritesProvider.toggleFavorite(item);
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemDetailPage(item: item),
                      ),
                    );
                  },
                );
              },
              childCount: outfit.items.length,
            ),
          ),
        ],
      ),
    );
  }
}
