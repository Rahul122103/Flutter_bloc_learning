part of 'home_bloc_bloc.dart';

@immutable
abstract class HomeBlocState {}

abstract class HomeActionState extends HomeBlocState {}

final class HomeBlocInitial extends HomeBlocState {}

class HomeLoadingState extends HomeBlocState {}

class HomeLoadedSuccessState extends HomeBlocState {
  final List<ProductDataModel> products;

  HomeLoadedSuccessState({required this.products});
}

class HomeErrorState extends HomeBlocState {}

class HomeNavigatetoWishlistPageActionState extends HomeActionState {}

class HomeNavigatetoCartPageActionState extends HomeActionState {}

class HomeProductWishlistActionState extends HomeActionState {}

class HomeProductCartActionState extends HomeActionState {}
