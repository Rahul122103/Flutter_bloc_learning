part of 'wishlist_bloc_bloc.dart';

@immutable
abstract class WishlistBlocEvent {}

class WishListInitialEvent extends WishlistBlocEvent {}

class WishListRemoveEvent extends WishlistBlocEvent {
  final ProductDataModel productDataModel;

  WishListRemoveEvent({required this.productDataModel});
}
