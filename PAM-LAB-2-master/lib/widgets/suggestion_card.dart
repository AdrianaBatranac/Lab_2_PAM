import 'package:flutter/material.dart';
import 'rounded_image.dart';

class SuggestionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double rating;
  final String assetPath;
  final VoidCallback? onTap;

  const SuggestionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.assetPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(5),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(5),
        onTap: onTap,
        child: Container(
          width: 130,
          height: 152,
          color: Colors.white,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 130,
                  height: 92,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: -67.19,
                child: RoundedImage(assetPath, width: 135, height: 172.19, radius: 5),
              ),
              Positioned(
                left: 0,
                top: 96,
                child: SizedBox(
                  width: 130,
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF00434C),
                      fontSize: 11,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.22,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 128,
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF6C6C6C),
                    fontSize: 8,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.16,
                  ),
                ),
              ),
              Positioned(
                left: 104,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.60),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Icon(Icons.bookmark, size: 12, color: Color(0xFF00707E)),
                ),
              ),
              Positioned(
                left: 0,
                top: 142,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Color(0xFF00434C), size: 10),
                    const SizedBox(width: 2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Color(0xFF00434C),
                        fontSize: 6,
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
