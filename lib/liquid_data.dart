class LiquidData {
  final String image;
  final String name;
  final String description;
  final String price;

  LiquidData({
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });
}

List<LiquidData> liquids = [
  LiquidData(
    image: 'assets/coke.png',
    name: 'Diet Coke',
    description: '355ml, Price',
    price: '\$1.99',
  ),

  LiquidData(
    image: 'assets/sprite.png',
    name: 'Sprite Can',
    description: '355ml, Price',
    price: '\$1.50',
  ),

  LiquidData(
    image: 'assets/apple juice.png',
    name: 'Apple & Grape Juice',
    description: '2L, Price',
    price: '\$15.99',
  ),
  
  LiquidData(
    image: 'assets/orange juice.png',
    name: 'orange Juice',
    description: '2L, Price',
    price: '\$15.99',
  ),

  LiquidData(
    image: 'assets/cola.png',
    name: 'Coca Cola Can',
    description: '325ml, Price',
    price: '\$4.99',
  ),
  
  LiquidData(
    image: 'assets/pepsi.png',
    name: 'Pepsi Can n',
    description: '330ml, Price',
    price: '\$4.99',
  ),

];
