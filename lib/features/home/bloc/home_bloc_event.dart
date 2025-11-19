part of 'home_bloc_bloc.dart';

@immutable
abstract class HomeBlocEvent {}

class HomeInitilEvent extends HomeBlocEvent {}

class HomeProductWishListButtonClickedEvent extends HomeBlocEvent {
  final ProductDataModel clickProduct;

  HomeProductWishListButtonClickedEvent({required this.clickProduct});
}

class HomeProductCartButtonClickedEvent extends HomeBlocEvent {
  final ProductDataModel clickProduct;

  HomeProductCartButtonClickedEvent({required this.clickProduct});
}

class HomeProductWishListButtonNavigationEvent extends HomeBlocEvent {}

class HomeProductCartButtonNavigationEvent extends HomeBlocEvent {}
