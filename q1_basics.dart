const double vatRate = 0.07;
double total = 0;
double calcTotal({required int price,required int qty,double discount = 0}){
  total = (price*qty-discount)*(1+vatRate);
  return total;
}
void main(){
  final String shopName = "Dart Cafe";
  print("ร้าน: $shopName");
  print("อัตราภาษี (vatRate): $vatRate");
  print("---");

  List<String> categories = ["เครื่องดื่ม","ของคาว","ของหวาน"];
  Map<String,int> menu = {
    "ลาเต้":55,
    "ข้าวผัด":60,
    "บัวลอย":40,
    "แกงเขียวหวาน":70
  };
  print("หมวดเมนู: ${categories}");
  print("จำนวนเมนูทั้งหมด: ${menu.length} รายการ");
  print("ราคาลาเต้: ${menu["ลาเต้"]} บาท");
  print("---");

  print("เมนูราคาตั้งแต่ 50 บาทขึ้นไป:");
  for (MapEntry<String,int> entry in menu.entries){
    if (entry.value >= 50){
      print("${entry.key} : ${entry.value} บาท");
    }
  }
  print("---");

  double testdiscount = calcTotal(price: 55, qty: 2);
  print("ยอดสุทธิ (ไม่มีส่วนลด): $testdiscount บาท");
  double testdiscount1 = calcTotal(price: 55, qty: 2,discount: 10);
  print("ยอดสุทธิ (ส่วนลด 10 บาท): $testdiscount1 บาท");
  print("---");

  String? coupon;
  coupon ??= '0';
  print("ความยาวคูปอง: $coupon");
  coupon = 'NO-COUPON';
  print("คูปองหลังกำหนดค่า: $coupon");
}
