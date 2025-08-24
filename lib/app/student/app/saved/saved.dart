import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: SafeArea(
        child: Consumer<FavoritesProvider>(
          builder: (context, provider, child) {
            final favorites = provider.favorites;

            if (favorites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      IconsaxPlusLinear.save_2,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No saved yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Double tap on a story to add to saved',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final house = favorites[index];
                return FavoriteHouseListTile(
                  house: house,
                  onRemove: () {
                    provider.toggleFavorite(house);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class FavoriteHouseListTile extends StatelessWidget {
  final FavouriteHouse house;
  final VoidCallback onRemove;

  const FavoriteHouseListTile({
    super.key,
    required this.house,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(8).copyWith(left: 16),
      onTap: () {},
      leading: Container(
        width: 84,
        // height: 100,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image:
                Image.network(
                  house.image,
                  width: 84,
                  // height: 100,
                  fit: BoxFit.fitWidth,
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                        // width: 84,
                        // height: 100,
                        color: Colors.grey.shade300,
                        child: const Icon(
                          Icons.error,
                          size: 30,
                          color: Colors.red,
                        ),
                      ),
                ).image,
          ),
        ),
      ),
      title: Text(
        house.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                IconsaxPlusBold.location,
                size: 14,
                color: Colors.grey,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  house.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '₦${house.price}',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      trailing: IconButton(
        onPressed: onRemove,
        tooltip: 'Remove',
        icon: const Icon(Icons.favorite, color: Colors.red),
      ),
    );
  }
}
