import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Media class to handle both images and videos
class HouseMedia {
  final String url;
  final MediaType type;

  HouseMedia({required this.url, required this.type});

  // Add toJson and fromJson for SharedPreferences storage
  Map<String, dynamic> toJson() {
    return {'url': url, 'type': type.toString()};
  }

  factory HouseMedia.fromJson(Map<String, dynamic> json) {
    return HouseMedia(
      url: json['url'],
      type:
          json['type'] == 'MediaType.video' ? MediaType.video : MediaType.image,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HouseMedia && other.url == url && other.type == type;
  }

  @override
  int get hashCode => url.hashCode ^ type.hashCode;
}

enum MediaType { image, video }

class FavouriteHouse {
  final String image; // Keep for backward compatibility
  final String title;
  final String location;
  final String price;
  final List<HouseMedia> mediaItems; // New field for story media

  FavouriteHouse({
    required this.image,
    required this.title,
    required this.location,
    required this.price,
    List<HouseMedia>? mediaItems,
  }) : mediaItems =
           mediaItems ?? [HouseMedia(url: image, type: MediaType.image)];

  // Update toJson to include mediaItems
  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'title': title,
      'location': location,
      'price': price,
      'mediaItems': mediaItems.map((item) => item.toJson()).toList(),
    };
  }

  // Update fromJson to handle mediaItems
  factory FavouriteHouse.fromJson(Map<String, dynamic> json) {
    List<HouseMedia> media = [];

    if (json.containsKey('mediaItems') && json['mediaItems'] != null) {
      media =
          (json['mediaItems'] as List)
              .map((item) => HouseMedia.fromJson(item))
              .toList();
    } else {
      // For backward compatibility, create a media item from the image
      media = [HouseMedia(url: json['image'], type: MediaType.image)];
    }

    return FavouriteHouse(
      image: json['image'],
      title: json['title'],
      location: json['location'],
      price: json['price'],
      mediaItems: media,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FavouriteHouse &&
        other.image == image &&
        other.title == title &&
        other.location == location &&
        other.price == price;
  }

  @override
  int get hashCode =>
      image.hashCode ^ title.hashCode ^ location.hashCode ^ price.hashCode;
}

class FavoritesProvider with ChangeNotifier {
  List<FavouriteHouse> _favorites = [];

  List<FavouriteHouse> get favorites => _favorites;

  FavoritesProvider() {
    _loadFavorites();
  }

  // Load favorites from SharedPreferences
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favoritesJson = prefs.getString('favorites');

    if (favoritesJson != null) {
      final List<dynamic> decoded = jsonDecode(favoritesJson);
      _favorites =
          decoded.map((item) => FavouriteHouse.fromJson(item)).toList();
      notifyListeners();
    }
  }

  // Save favorites to SharedPreferences
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      _favorites.map((house) => house.toJson()).toList(),
    );
    await prefs.setString('favorites', encoded);
  }

  // Toggle favorite status
  void toggleFavorite(FavouriteHouse house) {
    final isExist = _favorites.any(
      (element) =>
          element.title == house.title && element.location == house.location,
    );

    if (isExist) {
      _favorites.removeWhere(
        (element) =>
            element.title == house.title && element.location == house.location,
      );
    } else {
      _favorites.add(house);
    }

    _saveFavorites();
    notifyListeners();
  }

  // Check if a house is a favorite
  bool isFavorite(FavouriteHouse house) {
    return _favorites.any(
      (element) =>
          element.title == house.title && element.location == house.location,
    );
  }
}
