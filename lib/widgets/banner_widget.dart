import 'dart:async';
import 'package:flutter/material.dart';

var bannerItems = [
  "Burger",
  "Cheese Chilly",
  "Noodles",
  "Pizza",
];
var bannerImages = [
  "images/burger.jpg",
  "images/cheesechilly.jpg",
  "images/noodles.jpg",
  "images/pizza.jpg",
];

class BannerWidget
    extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() =>
      _BannerWidgetState();
}

class _BannerWidgetState
    extends State<BannerWidget> {
  late PageController _controller;
  late Timer _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: 0.8,
      initialPage: 0,
    );
    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        _currentPage =
            (_currentPage + 1) %
            bannerItems.length;
        _controller.animateToPage(
          _currentPage,
          duration: const Duration(
            milliseconds: 400,
          ),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(
      context,
    ).size.width;

    return SizedBox(
      width: screenwidth,
      height: screenwidth * 9 / 16,
      child: PageView.builder(
        controller: _controller,
        itemCount: bannerItems.length,
        itemBuilder: (context, index) {
          return Padding(
            padding:
                const EdgeInsets.all(
                  10.0,
                ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                          20.0,
                        ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors
                            .black38,
                        offset: Offset(
                          2.0,
                          2.0,
                        ),
                        blurRadius: 5.0,
                        spreadRadius:
                            1.0,
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(
                        20.0,
                      ),
                  child: Image.asset(
                    bannerImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                          20.0,
                        ),
                    gradient: const LinearGradient(
                      begin: Alignment
                          .topCenter,
                      end: Alignment
                          .bottomCenter,
                      colors: [
                        Colors
                            .transparent,
                        Colors.black,
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.all(
                        8.0,
                      ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .end,
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        bannerItems[index],
                        style: const TextStyle(
                          fontSize:
                              25.0,
                          color: Colors
                              .white,
                        ),
                      ),
                      const Text(
                        'More than 40% off',
                        style: TextStyle(
                          fontSize:
                              12.0,
                          color: Colors
                              .white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
