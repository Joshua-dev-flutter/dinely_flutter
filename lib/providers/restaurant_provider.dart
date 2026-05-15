import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class RestaurantProvider
    extends ChangeNotifier {
  List<Restaurant> _restaurants = [];
  List<Restaurant> get restaurants =>
      _restaurants;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadRestaurants(
    BuildContext context,
  ) async {
    _isLoading = true;
    notifyListeners();

    final dataString =
        await DefaultAssetBundle.of(
          context,
        ).loadString(
          'assets/data.json',
        );
    final List<dynamic> dataJSON =
        jsonDecode(dataString);

    _restaurants = dataJSON
        .map(
          (json) =>
              Restaurant.fromJson(json),
        )
        .toList();

    _isLoading = false;
    notifyListeners();
  }
}
