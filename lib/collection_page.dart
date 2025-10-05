import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/collection_provider.dart';
import 'package:myapp/outfit_detail_page.dart';
import 'package:myapp/outfit_model.dart';
import 'package:provider/provider.dart';

class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final collectionProvider = Provider.of<CollectionProvider>(context);
    final collection = collectionProvider.collection;

    return Scaffold(
      appBar: AppBar(
        title: Text('Koleksi', style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
      ),
      body: collection.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.collections_bookmark, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Koleksi Anda Kosong',
                    style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Simpan outfit dengan menekan ikon bookmark.',
                    style: GoogleFonts.lato(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: collection.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final outfit = collection[index];
                return _buildOutfitCard(
                  context: context,
                  title: outfit.name,
                  outfit: outfit,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OutfitDetailPage(outfit: outfit),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Widget _buildOutfitCard({
    required BuildContext context,
    required String title,
    required Outfit outfit,
    required VoidCallback onTap,
  }) {
    final collectionProvider = Provider.of<CollectionProvider>(context);
    final isCollected = collectionProvider.isInCollection(outfit);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              color: Colors.grey[300],
              child: Center(
                child: Icon(
                  Icons.image_outlined,
                  size: 50,
                  color: Colors.grey[600],
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withAlpha(153), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              child: Text(
                title,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  collectionProvider.toggleCollection(outfit);
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(51),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isCollected ? Icons.bookmark : Icons.bookmark_border,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
