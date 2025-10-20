

import '../../../../networking/network_state.dart';
import '../../data/models/add_profile_model.dart';
import '../repositories/home_repo.dart';

class HomeScreenUseCase {
  final HomeRepo repository;// List<Movie> results;

  HomeScreenUseCase({required this.repository});

  Future<NetworkState<List<Movie>>> call({int?page} ) async {
    return await repository.getHomeData(page: page);
  }
}
