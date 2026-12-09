import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/network_exception_handler.dart';
import '../repositories/product_repository.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository _repository;
  ProductCubit(this._repository) : super(ProductInitial());

  static const categories = [
    'All',
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];

  String selectedCategory = 'All';

  Future<void> loadProducts({String? category}) async {
    if (category != null) selectedCategory = category;
    emit(ProductLoading());
    await _fetch();
  }

  /// Dipakai RefreshIndicator (mempertahankan kategori aktif)
  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    try {
      final result = await _repository.getProducts(category: selectedCategory);
      emit(ProductLoaded(result));
    } catch (e) {
      emit(ProductError(
        message: NetworkExceptionHandler.parseError(e),
        isOffline: NetworkExceptionHandler.isOffline(e),
      ));
    }
  }
}
