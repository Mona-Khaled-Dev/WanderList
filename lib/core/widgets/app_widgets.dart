import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/destinations.dart';
import '../theme/app_theme.dart';

// Soft eucalyptus tint so all photos match the palette
const ColorFilter imageTint = ColorFilter.mode(Color(0x5598AA9D), BlendMode.color);

/// Picks the right image loader for a source: an `assets/` path, a web URL,
/// or a photo file the user picked from their gallery.
ImageProvider? imageProvider(String? src) {
  if (src == null || src.isEmpty) return null;
  if (src.startsWith('http')) return NetworkImage(src);
  if (src.startsWith('assets/')) return AssetImage(src);
  if (kIsWeb) return null;
  final file = File(src);
  return file.existsSync() ? FileImage(file) : null;
}

// Rounded photo with the palette tint (shows a placeholder if it can't load)
Widget photo(String src, {double? height, double? width}) {
  Widget placeholder() => Container(
        height: height,
        width: width ?? double.infinity,
        color: AppColors.eucalyptus,
        child: const Icon(Icons.landscape, color: Colors.white),
      );

  final provider = imageProvider(src);
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: provider == null
        ? placeholder()
        : ColorFiltered(
            colorFilter: imageTint,
            child: Image(
              image: provider,
              height: height,
              width: width ?? double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => placeholder(),
            ),
          ),
  );
}

/// The user's profile picture: their picked photo, their account photo,
/// or a person icon.
class UserAvatar extends StatelessWidget {
  final double radius;
  const UserAvatar({super.key, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final image = imageProvider(AppData.photoPath) ??
        imageProvider(FirebaseAuth.instance.currentUser?.photoURL);
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.white,
      backgroundImage: image,
      child: image == null
          ? Icon(Icons.person_rounded, size: radius * 1.6, color: AppColors.soot)
          : null,
    );
  }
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
            right: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(d.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: Colors.white)),
                Text(priceLabel(d),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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

/// "Greece · from $1200" for catalog places (prices are in USD),
/// or the trip's own estimate for places the user added.
String priceLabel(Destination d) => d.custom
    ? '${d.country} · budget ${AppData.money(d.estimated)}'
    : '${d.country} · from \$${d.price}';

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
        leading: SizedBox(width: 56, height: 56, child: photo(d.image, height: 56, width: 56)),
        title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
