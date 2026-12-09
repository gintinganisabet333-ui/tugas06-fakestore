import '../models/product_model.dart';

sealed class ProductState {}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  ProductLoaded(this.products);
}

final class ProductError extends ProductState {
  final String message;
  final bool isOffline;
  ProductError({required this.message, this.isOffline = false});
}
