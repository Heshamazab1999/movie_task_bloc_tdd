import 'dart:ui';
import 'package:bi/common/AppColors.dart';
import 'package:bi/featurs/homeScreen/presentaion/pages/widgets/custom_movie_cars.dart';
import 'package:bi/generated/locale_keys.g.dart';
import 'package:bi/localization/change_language.dart';
import 'package:bi/route/route_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/util/app_consts.dart';
import '../../../../generated/assets.dart';
import '../../../../helper/nav.dart';
import '../../../../route/paths.dart';
import '../../../../widgeta/custom_carousel.dart';
import '../manager/home_screen_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeScreenCubit>();
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(Assets.imagesBg), fit: BoxFit.cover),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 3.0),
        child: Padding(
          padding: EdgeInsets.all(10.sp),
          child: SingleChildScrollView(
            controller: homeCubit.scrollController,
            child: Column(
              children: [
                SizedBox(
                  height: 80.h,
                ),
                Center(
                  child: BlocBuilder<HomeScreenCubit, HomeScreenState>(
                    builder: (context, state) {
                      if (state is GetMoviesDataLoading && homeCubit.page == 1) {
                        return CircularProgressIndicator(
                          color: AppColors.primaryAppColor,
                        );
                      } else if (state is GetMoviesDataSuccess || state is GetMoviesDataLoadingMore) {
                        return CustomCarousel(
                          list: homeCubit.res,
                          isLoading: state is GetMoviesDataLoadingMore,
                        );
                      } else if (state is GetMoviesDataError) {
                        return Text(state.message,
                            style: K.yellowCardTextStyle);
                      } else {
                        return Container();
                      }
                    },
                  ),
                ),
                K.sizedBoxH20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.new_releases.tre,
                      style: K.blackCardTextStyle,
                    ),
                    GestureDetector(
                      child: Text(
                        LocaleKeys.see_more.tre,
                        style: K.blackCardBoldTextStyle,
                      ),
                      onTap: () {
                        final cubit = context.read<HomeScreenCubit>();
                        NavigationHelper.navigateTo(
                            context, AppPaths.allMoviesScreen,
                            arguments: cubit.res);
                      },
                    ),
                  ],
                ),
                K.sizedBoxH20,
                BlocBuilder<HomeScreenCubit, HomeScreenState>(
                  builder: (context, state) {
                    if (state is GetMoviesDataSuccess || state is GetMoviesDataLoadingMore) {
                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: homeCubit.res.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          final movie = homeCubit.res[index];
                          return CustomMovieCard(movie: movie);
                        },
                      );
                    } else {
                      return Container();
                    }
                  },
                ),
                if (context.watch<HomeScreenCubit>().state is GetMoviesDataLoadingMore)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
