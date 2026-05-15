import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class RestaurantDetailScreen
    extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantDetailScreen({
    super.key,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Image.asset(
            restaurant.image,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding:
                const EdgeInsets.all(
                  16.0,
                ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  restaurant.name,
                  style:
                      const TextStyle(
                        fontSize: 24,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  'Min. Order: ${restaurant.minOrder}',
                  style:
                      const TextStyle(
                        color: Colors
                            .black54,
                      ),
                ),
                const SizedBox(
                  height: 16,
                ),
                const Text(
                  'Menu Items',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                ...restaurant.items.map(
                  (item) => Padding(
                    padding:
                        const EdgeInsets.symmetric(
                          vertical: 4.0,
                        ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons
                              .fiber_manual_record,
                          size: 8,
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Text(item),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
