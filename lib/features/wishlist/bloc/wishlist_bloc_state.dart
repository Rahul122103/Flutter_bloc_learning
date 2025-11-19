part of 'wishlist_bloc_bloc.dart';

@immutable
abstract class WishlistBlocState {}

abstract class WishlistActionBlocState {}

final class WishlistBlocInitial extends WishlistBlocState {}

class WishListSuccessState extends WishlistBlocState {
  final List<ProductDataModel> wishlistitems;

  WishListSuccessState({required this.wishlistitems});
}
