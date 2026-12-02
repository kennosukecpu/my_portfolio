import 'package:material_ui/material_ui.dart';

double calculateDiscount(int price) {
  double total;

  if (price <= 0) {
    throw Exception('購入金額が不正です。');
  }

  if (price >= 10000) {
    total = price * 0.9;
  } else {
    total = price.toDouble();
  }
  return total;
}

double calculateDiscount(int price) {
  double total;

  if (price <= 0) {
    throw Exception('例外');
  }
  if (price >= 30000) {
    total = price * 0.8;
  } else if (price >= 10000 && price < 30000) {
    total = price * 0.9;
  } else {
    total = price.toDouble();
  }
  return total;
}

bool canAccess(bool isAuthenticated, bool isAdmin) {
  if (isAuthenticated && isAdmin) {
    return true;
  } else {
    return false;
  }
}

bool canEdit(bool isAuthenticated, bool isAdmin, bool isOwner) {
  if (isAuthenticated && (isAdmin || isOwner)) {
    return true;
  } else {
    return false;
  }
}

Map<String, int> stocks = {'apple': 10, 'banana': 20};

stocks['banana'] = 80;
stocks.remove('apple');

print(stocks);

Map<String , int> stocks = {'apple': 20,'banana': 40,};
stocks['apple'] = 60;
stocks['melon'] = 15;
stocks.remove('banana');

print(stocks);

Map<String, int> products = {'pen': 100, 'book': 500,};

products['pen'] = 150;
products['bag'] = 3000;
products.remove('book');

print(products);

Map <String , int> products = { 'desk': 5000, 'chair': 3000,};

products['desk'] = 8000;
products['lamp'] = 2000;
products.remove('chair');

print(products);

Map<String, int> stocks = {
  'apple': 10,
  'banana': 20,
};

String productName = 'apple';
int quantity = 50;

if( stocks.containsKey(productName)){
  stocks[productName] = quantity; 
}

print(stocks);

Map<String, int> stocks = {
  'orange': 30,
  'melon': 20,
};

String productName = 'melon';
int quantity = 90;

Map<String, int> stocks = {
  'orange': 30,
  'melon': 20,

};

String productName = 'melon';
int quantity = 90;

if (stocks.containsKey('productName')){
  stocks[productName] = quantity;
}

print(stocks);

Map <String, int> stocks = { 'grape': 15, 'peach': 30,};
String productName = 'peach';
int quantity = 70;

if(stocks.containsKey(productName)){
  stocks[productName] = quantity;

}

print(stocks);

