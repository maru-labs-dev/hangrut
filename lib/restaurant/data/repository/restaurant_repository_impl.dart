import 'package:hangrut/restaurant/data/datasource/restaurant_remote_datasource.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_data.dart';
import 'package:hangrut/restaurant/domain/model/restaurant_info.dart';
import 'package:hangrut/restaurant/domain/repository/restaurant_repository.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  final RestaurantRemoteDataSource remote;

  RestaurantRepositoryImpl(this.remote);

  @override
  Future<Restaurant> getRestaurantData(String? after, int? count) async {
    return await remote.getRestaurantData(after, count);
  }

  @override
  Future<RestaurantInfo> getRestaurantInfo(String rid) async {
    return await remote.getRestaurantInfo(rid);
  }
}
