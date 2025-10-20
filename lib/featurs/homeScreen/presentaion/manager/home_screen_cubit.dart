import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import '../../data/models/add_profile_model.dart';
import '../../domain/use_cases/use_case.dart';

part 'home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  final HomeScreenUseCase homeScreenUseCase;

  HomeScreenCubit({required this.homeScreenUseCase})
      : super(HomeScreenInitial()) {
    getMovies();
    scrollController.addListener(_onScroll);
  }

  final ScrollController scrollController = ScrollController();
  List<Movie> res = [];
  int page = 1;
  bool _isLoadingMore = false;
  bool _canLoadMore = true;

  void _onScroll() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      getMoviesMore();
    }
  }

  getMovies() async {
    emit(GetMoviesDataLoading());
    page = 1;
    _canLoadMore = true;
    final state = await homeScreenUseCase(page: page);
    state.whenOrNull(
      success: (data) {
        res = data ?? [];
        emit(GetMoviesDataSuccess(res));
      },
      error: (message, errorList) {
        emit(GetMoviesDataError(message!, []));
      },
    );
  }

  getMoviesMore() async {
    if (_isLoadingMore || !_canLoadMore) return;

    _isLoadingMore = true;
    emit(GetMoviesDataLoadingMore());
    page++;
    final state = await homeScreenUseCase(page: page);
    state.whenOrNull(
      success: (data) {
        if (data != null && data.isNotEmpty) {
          res.addAll(data);
          emit(GetMoviesDataSuccess(res));
        } else {
          _canLoadMore = false;
          emit(GetMoviesDataSuccess(res));
        }
      },
      error: (message, errorList) {
        emit(GetMoviesDataError(message!, []));
      },
    );
    _isLoadingMore = false;
  }

  @override
  Future<void> close() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    return super.close();
  }
}
