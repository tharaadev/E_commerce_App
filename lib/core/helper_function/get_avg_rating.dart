import 'package:e_commerce/core/entity/review_entity.dart';

num getAvarageRating(List<ReviewEntity> reviews){
var sum =0.0;
for(var reivew in  reviews){
  sum += reivew.rating;

}
return sum/reviews.length;
}