Map<String, int> stocks = {'apple': 30, 'banana': 50};

stocks['apple'] = 80;
stocks['orange'] = 40;
stocks.remove('banana');

print(stocks);

Map<String, int> stocks = {
  'orange': 20,
  'melon': 40,
};

String productName = 'melon';
int quantity = 80;

if(stocks.containsKey(productName)){
  stocks['productName'] = quantity;
};

print(stocks);


Map<String,int> stocks = {'lemon': 15, 'peach': 25};

String productName = 'peach';
int quantity = 60;
if(stocks.containsKey(productName)){
   stocks[productName] = quantity;
}

print(stocks);

Map<String, int> stocks = {'apple': 10,'banana':20};
String productName = 'banana';
int quantity = 50;

if(!stocks.containsKey(productName)){
  throw Exception('商品がありません。');
} else {
  stocks[productName] = quantity;
}
print(stocks);

Map<String, int> stocks = {'pen': 20, 'book': 30,};
 
String productName = 'book';
int quantity = 100;

if(!stocks.containsKey(productName)){
  throw Exception('在庫数を更新する。');
}
stocks[productName] = quantity;

print(stocks);


Map<String, int> stocks = {
  'orange': 30,
  'melon': 40,
};

String productName = 'melon';
int quantity = 80;

if(!stocks.containsKey(productName)){
  throw Exception('例外');
}

stocks[productName] = quantity;

print(stocks);

Map<String, int> stocks = {'apple': 20, 'banana': 30,};
String productName = 'apple';
int quantity = 50;

if(!stocks.containsKey(productName)){
  throw Exception('商品がありません。');
}
if(quantity < 0){
  throw Exception('商品が負の数です。');
}
if(quantity == 0){
  stocks[productName] = quantity;
}

stocks[productName] = quantity;

print(stocks);

Map<String, int> stocks = {
  'apple': 20,
  'banana': 30,
};

String productName = 'banana';
int quantity = 5;

if(!stocks.containsKey(productName)){
  throw Exception('商品がありません。');
}

if(quantity <= 0){
  throw Exception('注文量が少ないです。');
}

if(quantity > stock ){
  throw Exception('在庫が足りません。');
}

stocks[productName] = quantity;

print(stocks);

