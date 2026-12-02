import '../models/product.dart';
import '../repositories/products_repository.dart;

class ProductService{
  final ProductRepository repository;

  ProductService(this.repository);

  List<Product> getProducts(){
  return repository.findAll();
  }
}


List<product> getAvailableProducts(){
final products = repository.findAll();

List<Product> availableProducts = [];
}

for (final product in products){
  if ( product.stocks >= 0){
    availableProducts.add(product);

  }
}

return availableProducts;
