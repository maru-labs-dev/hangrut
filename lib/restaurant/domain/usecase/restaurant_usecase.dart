import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/restaurant/domain/repository/restaurant_repository.dart';

class RestaurantUseCase {
  final RestaurantRepository repository;
  RestaurantUseCase(this.repository);

  Future<Restaurant> getRestaurantData({String? after, int? count}) => repository.getRestaurantData(after, count);
  Future<RestaurantInfo> getRestaurantInfo(String rid) => repository.getRestaurantInfo(rid);
}
