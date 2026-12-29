import 'package:hangrut/restaurant/data/api/restaurant_api.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';

class RestaurantRemoteDataSource {
  final RestaurantApi api;

  RestaurantRemoteDataSource(this.api);

  Future<Restaurant> getRestaurantData(String? after, int? count) async {
    final response = await api.getRestaurant(after, count ?? 20);
    return response.toDomain();
  }

  Future<RestaurantInfo> getRestaurantInfo(String rid) async {
    final response = await api.getRestaurantInfo(rid: rid);
    return response.toDomain();
  }
}
