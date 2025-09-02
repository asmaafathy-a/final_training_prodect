class ProductModel {
  final int id;
  final String title;
  final String description;
  final num price;
  final String category;
  final String image;
  final RatingModel rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
      id: jsonData['id'],
      title: jsonData['title'],
      description: jsonData['description'],
      price: jsonData['price'],
      category: jsonData['category'],
      image: jsonData['image'],
      rating: RatingModel.fromJson(jsonData['rating']),
    );
  }
}

class RatingModel {
  final num rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(jsonData) {
    return RatingModel(rate: jsonData['rate'], count: jsonData['count']);
  }
}

// class ProductModel {
//   final int id;
//   final String title;
//   final String description;
//   final String category;
//   final num price;
//   final double rating;
//   final String thumbnail;
//   final String images;

//   ProductModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.category,
//     required this.price,
//     required this.rating,
//     required this.thumbnail,
//     required this.images,
//   });

//   factory ProductModel.fromJson(jsonData)  {
//     return ProductModel(
//       id: jsonData['id'],
//       title: jsonData['title'],
//       description: jsonData['description'],
//       category: jsonData['category'],
//       price: jsonData['price'],
//       rating: jsonData['rating'],
//       thumbnail: jsonData['thumbnail'],
//       images: jsonData['images'],
//     );
//   }
// }
