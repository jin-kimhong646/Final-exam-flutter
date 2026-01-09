import 'restaurant_type.dart';
import '../models/restaurant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    required this.comments,
  });

double rating(){
  double sum = 0;
  for (var rate in comments){
    sum += rate.star;
  }
  double average = sum/comments.length;
  return average < 0 ?  average : 0;
}

}
