import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class RestaurantCard
    extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCard({
    super.key,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    final itemString = restaurant.items
        .join(' | ');

    return Padding(
      padding: const EdgeInsets.all(
        2.0,
      ),
      child: Container(
        margin: const EdgeInsets.all(
          5.0,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
                10.0,
              ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 2.0,
              blurRadius: 5.0,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.only(
                    topLeft:
                        Radius.circular(
                          10.0,
                        ),
                    bottomLeft:
                        Radius.circular(
                          10.0,
                        ),
                  ),
              child: Image.asset(
                restaurant.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.all(
                    8.0,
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
                          fontWeight:
                              FontWeight
                                  .bold,
                          fontSize: 14,
                        ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(
                          top: 8.0,
                          bottom: 2.0,
                        ),
                    child: Text(
                      itemString,
                      overflow:
                          TextOverflow
                              .ellipsis,
                      style:
                          const TextStyle(
                            fontSize:
                                12.0,
                            color: Colors
                                .black54,
                          ),
                      maxLines: 1,
                    ),
                  ),
                  Text(
                    'Min. Order: ${restaurant.minOrder}',
                    style:
                        const TextStyle(
                          fontSize:
                              12.0,
                          color: Colors
                              .black54,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
