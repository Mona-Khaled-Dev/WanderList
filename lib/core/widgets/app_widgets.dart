import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/destinations.dart';

// Soft eucalyptus tint so all photos match the palette
const ColorFilter imageTint = ColorFilter.mode(Color(0x5598AA9D), BlendMode.color);

// Rounded photo with the palette tint (shows a placeholder if it can't load)
Widget photo(String url, {double? height, double? width}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: ColorFiltered(
      colorFilter: imageTint,
      child: Image.network(
        url,
        height: height,
        width: width ?? double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stack) => Container(
          height: height,
          width: width ?? double.infinity,
          color: AppColors.eucalyptus,
          child: const Icon(Icons.landscape, color: Colors.white),
        ),
      ),
    ),
  );
}

// Big photo card: image, dark gradient, name, price, heart
class PhotoCard extends StatelessWidget {
  final Destination d;
  final double height;
  final VoidCallback onTap, onHeart;

  const PhotoCard({super.key, required this.d, required this.height,
    required this.onTap, required this.onHeart});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          photo(d.image, height: height),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                ),
              ),
            ),
          ),
          Positioned(
            left: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(d.name, style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: Colors.white)),
                Text('${d.country} · from \$${d.price}',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: onHeart,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.white,
                child: Icon(
                    bucketList.contains(d) ? Icons.favorite : Icons.favorite_border,
                    size: 18, color: AppColors.soot),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// List row: small photo, name, subtitle, and a button on the right
class DestinationTile extends StatelessWidget {
  final Destination d;
  final String subtitle;
  final Widget trailing;
  final VoidCallback onTap;

  const DestinationTile({super.key, required this.d, required this.subtitle,
    required this.trailing, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: photo(d.image, height: 56, width: 56),
        title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}