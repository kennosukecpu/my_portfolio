import 'package:flutter/services.dart';

List<Product> getLowStockProducts() {
  //全商品を取得する。
  final products = repository.findAll();

  List<Product> availableProducts = [];
}

List<IOSSystemContextMenuItemDataPaste> availableProducts() {
  final products = repository.findAll();

  List<Product> availableProducts = [];
}

for (final product in products){
  if ( product.stock <= 10){
    availableProducts.add(product);

  }
}

return availableProducts;