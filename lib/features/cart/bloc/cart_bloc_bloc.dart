import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_learning/data/cart_items.dart';
import 'package:flutter_bloc_learning/features/home/model/home_product_data.dart';
import 'package:meta/meta.dart';

part 'cart_bloc_event.dart';
part 'cart_bloc_state.dart';

class CartBlocBloc extends Bloc<CartBlocEvent, CartBlocState> {
  CartBlocBloc() : super(CartBlocInitial()) {
    on<CartInitialEvent>(cartInitialEvent);

    on<CartRemoveFromCartEvent>(cartRemoveFromCartEvent);
  }

  FutureOr<void> cartInitialEvent(
    CartInitialEvent event,
    Emitter<CartBlocState> emit,
  ) {
    emit(CartSuccessState(cartitems: cartitems));
  }

  FutureOr<void> cartRemoveFromCartEvent(
    CartRemoveFromCartEvent event,
    Emitter<CartBlocState> emit,
  ) {
    cartitems.remove(event.productDataModel);

    emit(CartSuccessState(cartitems: cartitems));
  }
}
