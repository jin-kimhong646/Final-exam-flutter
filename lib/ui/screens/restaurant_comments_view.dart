import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/theme.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import 'restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  bool noComment() {
    if (widget.restaurant.comments.isNotEmpty) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.main,
        child: const Icon(Icons.add_comment),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) {
              return GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: RestaurantCommentsForm(
                      restaurant: widget.restaurant,
                    ),
                  ),
                ),
              );
            },
          ).then((_) {
            setState(() {});
          });
        },
      ),

      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 12),
            color: Colors.blue,
            child: Column(
              children: [
                Text(
                  widget.restaurant.name,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: AppTexts.large,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.restaurant.address,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: AppTexts.normal,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RestaurantTypeChip(type: widget.restaurant.type),
                    const SizedBox(width: 20),
                    StarsChip(rating: widget.restaurant.rating()),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: noComment()
                ? const Center(child: Text("No comments yet"))
                : ListView.builder(
                    itemCount: widget.restaurant.comments.length,
                    itemBuilder: (context, index) {
                      return CommentCard(
                        comment: widget.restaurant.comments[index],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class CommentCard extends StatelessWidget {
  final RestaurantComment comment;
  const CommentCard({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 240, 217, 225),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(comment.feedback, style: TextStyle(fontSize: AppTexts.normal)),
            Text(comment.star.toString()),
          ],
        ),
      ),
    );
  }
}
