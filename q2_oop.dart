abstract class MenuItem{
  final String name;
  final double basePrice;
  
  int itemCount = 0;
  MenuItem(this.name, this.basePrice){
    itemCount++;
  }
  double price();
  void show(){
    print("$name - ${price()} บาท");
  }
}
class Drink extends MenuItem{
  int toppings;
  Drink(String name,double basePrice,this.toppings)
    :super(name,basePrice);
  
  double price(){
    double price = basePrice+(10*toppings);
    return price;
  }
}

class Food extends MenuItem{
  String size;
  Food(String name,double basePrice,this.size)
    :super(name,basePrice);
  
  double price(){
  double value = 0;
    switch (size){
      case 'S':
      value = 1.0;
      break;
      case 'M':
      value = 1.2;
      break;
      case 'L':
      value = 1.5;
      break;
      default:value = 1.0;
    }return basePrice*value;
}
}
void main(){
  List<MenuItem> order = [];
  order.add(Drink("ลาเต้", 65.0, 0));
  order.add(Food("ข้าวผัด", 90.0,"S"));
  order.add(Drink("อเมริกาโน่", 45.0, 0));
  double total = 0;
  for (var item in order){
    item.show();
    total = total + item.price();
  }
  print("ยอดรวมทั้งสิ้น: $total บาท");
  print("-----");
 
}