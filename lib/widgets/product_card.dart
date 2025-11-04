import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  // Public properties
  final String productName;
  final double price;
  final String imageUrl;
  final VoidCallback onTap;

  // Constructor
  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.onTap, required Null Function() onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image section
            _buildImageSection(),

            // Text section
            _buildTextSection(),
          ],
        ),
      ),
    );
  }

  // Private methods

  /// Builds the image section of the card
  Widget _buildImageSection() {
    return Expanded(
      child: Container(
        color: Colors.grey[100], // Background for loading/error states
        child: _buildImageWidget(),
      ),
    );
  }

  /// Builds the text section with product name and price
  Widget _buildTextSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product name
          Text(
            productName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 4),

          // Price
          Text(
            '₱${price.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the image widget with proper error handling
  Widget _buildImageWidget() {
    // Validate image URL
    if (imageUrl.isEmpty) {
      return _buildPlaceholder(Icons.image, 'No Image');
    }

    if (!imageUrl.startsWith('http')) {
      return _buildPlaceholder(Icons.link_off, 'Invalid URL');
    }

    // Load network image
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        // Show loading progress
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildPlaceholder(Icons.broken_image, 'Load Failed');
      },
    );
  }

  /// Builds a placeholder widget for image errors
  Widget _buildPlaceholder(IconData icon, String text) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.grey[400]),
          const SizedBox(height: 8),
          Text(
            text,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}