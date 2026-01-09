import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  State<RestaurantCommentsForm> createState() =>
      _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int selectedStars = 5;
  final TextEditingController feedbackController =
      TextEditingController();

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }

  void submitComment() {
    if (feedbackController.text.isEmpty) {
      return;
    }

    widget.restaurant.comments.add(
      RestaurantComment(
        feedback: feedbackController.text,
        star: selectedStars,
      ),
    );

    Navigator.pop(context); 
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Add Comment",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<int>(
          value: selectedStars,
          decoration: const InputDecoration(
            labelText: "Stars",
            border: OutlineInputBorder(),
          ),
          items: [1, 2, 3, 4, 5]
              .map(
                (star) => DropdownMenuItem(
                  value: star,
                  child: Text("$star "),
                ),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              selectedStars = value!;
            });
          },
        ),

        const SizedBox(height: 16),

        TextField(
          controller: feedbackController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: "Feedback",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: submitComment,
            child: const Text("Submit"),
          ),
        ),
      ],
    );
  }
}
