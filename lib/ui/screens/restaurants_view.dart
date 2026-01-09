import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  void checkedBox(bool? newValue) {
    setState(() {
      isChecked = newValue ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final allRestaurants = widget.restaurants;

    final khmerRestaurants = allRestaurants
        .where((res) => res.type == RestaurantType.khmer)
        .toList();

    final displayedRestaurants =
        isChecked ? khmerRestaurants : allRestaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: checkedBox,
                ),
                const Text("Show Only Khmer Restaurants"),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: displayedRestaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = displayedRestaurants[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RestaurantCommentsView(
                            restaurant: restaurant,
                          ),
                        ),
                      );
                    },
                    child: RestaurantCard(
                      restaurant: restaurant,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              restaurant.name,
              style: TextStyle(
                fontSize: AppTexts.normal,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                StarsChip(rating: restaurant.rating()),
                const SizedBox(width: 12),
                RestaurantTypeChip(type: restaurant.type),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
