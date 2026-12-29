import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';

abstract interface class RestaurantRepository {
  Future<Restaurant> getRestaurantData(String? after, int? count);
  Future<RestaurantInfo> getRestaurantInfo(String rid);
}