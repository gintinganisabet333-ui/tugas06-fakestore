import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/dio_client.dart';
import 'cubits/product_cubit.dart';
import 'pages/product_list_page.dart';
import 'repositories/product_repository.dart';

void main() {
  // Satu instance DioClient untuk seluruh aplikasi
  final repository = ProductRepository(DioClient());

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Produk',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF047857), useMaterial3: true),
      home: BlocProvider(
        create: (_) => ProductCubit(repository)..loadProducts(),
        child: const ProductListPage(),
      ),
    ),
  );
}
