void main() {
  String studentName = 'Ana Reyes';
  int blackPages = 24;
  int colorPages = 6;
  bool isMember = true;
  bool wantsBinding = true;

  const double blackRate = 2.50;
  const double colorRate = 8.25;
  const double memberDiscount = 5.25;
  const double bindingFee = 35.75;
  const int pagesPerMinute = 8;

  double blackCost = blackPages * blackRate;
  double colorCost = colorPages * colorRate;
  int totalPages = blackPages + colorPages;
  double subtotal = blackCost + colorCost;

  double discount = (isMember && subtotal >= 100) ? memberDiscount : 0.0;

  double binding = wantsBinding ? bindingFee : 0.0;

  double total = subtotal - discount + binding;
  int waitTime = totalPages ~/ pagesPerMinute;

  print('===== Campus Print Shop =====');
  print('Student: $studentName');
  print(
    'B&W: $blackPages pages x ${blackRate.toStringAsFixed(2)} = PHP ${blackCost.toStringAsFixed(2)}',
  );
  print(
    'Color: $colorPages pages x ${colorRate.toStringAsFixed(2)} = PHP ${colorCost.toStringAsFixed(2)}',
  );
  print('Total pages: $totalPages');
  print('Subtotal: PHP ${subtotal.toStringAsFixed(2)}');

  if (discount > 0) {
    print('Member discount: -PHP ${discount.toStringAsFixed(2)}');
  } else {
    print('Member discount: Not eligible');
  }

  if (binding > 0) {
    print('Binding: PHP ${binding.toStringAsFixed(2)}');
  } else {
    print('Binding: None');
  }

  print('TOTAL: PHP ${total.toStringAsFixed(2)}');
  print('Ready in about $waitTime minutes');
  print('=============================');
}