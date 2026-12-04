class CartData {
  String fruitImage;
  String fruitName;
  String fruitQuantity;
  double fruitPrice;
  CartData(
    this.fruitImage,
    this.fruitName,
    this.fruitQuantity,
    this.fruitPrice,
  );
}

List<CartData> cartallItems = [
  CartData('assets/pepper.png', 'Bell Pepper Red', '1kg, Price', 4.99),
   CartData('assets/banana.png', 'Organic banana Yellow', '5kg, Price', 12.00),
  CartData('assets/egg.png', 'Egg Chicken Red', '4pcs, Price', 1.99),
  CartData('assets/apple.png', 'Organic apple Red', '12kg, Price', 3.00),
  CartData('assets/ginger.png', 'Ginger', '250gm, Price', 2.99),
];
