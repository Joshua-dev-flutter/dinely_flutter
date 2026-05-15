import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import '../providers/restaurant_provider.dart';
import '../widgets/banner_widget.dart';
import '../widgets/restaurant_card.dart';
import '../screens/profile_screen.dart';
import '../screens/restaurant_detail_screen.dart';
import '../screens/cart_screen.dart';

class HomeScreen
    extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final GlobalKey<ScaffoldState>
  _scaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) {
          Provider.of<
                RestaurantProvider
              >(context, listen: false)
              .loadRestaurants(context);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration:
                  const BoxDecoration(
                    color: Colors.black,
                  ),
              child: const Text(
                'Dinely',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontFamily:
                      'Samantha',
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.home,
              ),
              title: const Text('Home'),
              onTap: () =>
                  Navigator.pop(
                    context,
                  ),
            ),
            ListTile(
              leading: const Icon(
                Icons.favorite,
              ),
              title: const Text(
                'Favourites',
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(
                Icons.history,
              ),
              title: const Text(
                'Order History',
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(
                Icons.settings,
              ),
              title: const Text(
                'Settings',
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .center,
            children: [
              // Header
              Padding(
                padding:
                    const EdgeInsets.fromLTRB(
                      10,
                      5,
                      10,
                      5,
                    ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () =>
                          _scaffoldKey
                              .currentState!
                              .openDrawer(),
                      icon: const Icon(
                        Icons.menu,
                      ),
                    ),
                    const Text(
                      'Dinely',
                      style: TextStyle(
                        fontSize: 50,
                        fontFamily:
                            "Samantha",
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) =>
                                      const ProfileScreen(),
                            ),
                          ),
                      icon: const Icon(
                        Icons.person,
                      ),
                    ),
                  ],
                ),
              ),

              // Banner
              const BannerWidget(),

              // Restaurant List
              Consumer<
                RestaurantProvider
              >(
                builder: (context, provider, _) {
                  if (provider
                      .isLoading) {
                    return const Padding(
                      padding:
                          EdgeInsets.all(
                            20.0,
                          ),
                      child:
                          CircularProgressIndicator(),
                    );
                  }
                  return Padding(
                    padding:
                        const EdgeInsets.all(
                          8.0,
                        ),
                    child: ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      itemCount: provider
                          .restaurants
                          .length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RestaurantDetailScreen(
                                restaurant:
                                    provider.restaurants[index],
                              ),
                            ),
                          ),
                          child: RestaurantCard(
                            restaurant:
                                provider
                                    .restaurants[index],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
            onPressed: () =>
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const CartScreen(),
                  ),
                ),
            backgroundColor:
                Colors.black,
            child: Icon(
              MdiIcons.food,
              color: Colors.white,
            ),
          ),
    );
  }
}
