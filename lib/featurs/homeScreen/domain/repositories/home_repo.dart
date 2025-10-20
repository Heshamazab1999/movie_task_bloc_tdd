import '../../data/models/add_profile_model.dart';
import '../../../../networking/network_state.dart';

abstract class HomeRepo {
  Future<NetworkState<List<Movie>>> getHomeData({int? page});

  Future<NetworkState<MovieResponse>> getFavorite();
}
