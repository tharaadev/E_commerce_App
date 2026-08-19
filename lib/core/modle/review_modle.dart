

import 'package:e_commerce/core/entity/review_entity.dart';

class ReviewModle{
  final String name;
  final String image;
  final num rating;
  final String date;
  final String reviewDescription;

  ReviewModle({required this.name, required this.image, 
  required this.rating, required this.date, required this.reviewDescription});
 ReviewEntity toEntity(){
  return ReviewEntity(name:
   name, image: image, rating: rating, date: date  , reviewDescription: reviewDescription);
}




  toJson(){
    return {
      'name':name,
      'image':image,
      'rating':rating,
      'date':date,
      'reviewDescription':reviewDescription
    };
  }
factory ReviewModle.fromJson(Map<String,dynamic>json){
  return ReviewModle(
    name: json['name'],
    image: json['image'],
    rating: json['rating'],
    date: json['date'],
    reviewDescription: json['reviewDescription']
  );
}
factory ReviewModle.fromEntity(ReviewEntity reviewEntity){
  return ReviewModle(
    name: reviewEntity.name,
    image: reviewEntity.image,
    rating: reviewEntity.rating,
    date: reviewEntity.date,
    reviewDescription: reviewEntity.reviewDescription
  );
}}