import 'package:flutter/material.dart'; 
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_cache_image.dart';

class SkipHireCard extends StatelessWidget {
  final String title;
  final String price;
  final String imageUrl;

  const SkipHireCard({
    super.key,
    required this.title,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50, // Background color for the card
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 70,
              height: 70,
              child: _buildImage(),
            ),
          ),
          const SizedBox(width: 16),
          // Text Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl.isEmpty) {
      return Image.asset(
        'assets/icons/skip_hire.png',
        fit: BoxFit.contain,
      );
    }

    final uri = Uri.tryParse(imageUrl);
    final isNetwork = uri != null && (uri.scheme == 'http' || uri.scheme == 'https');

    if (isNetwork) {
      return ChatCacheImage(
        image: imageUrl,
        isNetworkImage: true,
        borderRadius: BorderRadius.circular(8),
        fit: BoxFit.cover,
        errorWidget: Icon(Icons.error),
        emptyWidget: Icon(Icons.image),
      );
    }

    return Image.asset(
      imageUrl,
      fit: BoxFit.cover,
    );
  }
}
