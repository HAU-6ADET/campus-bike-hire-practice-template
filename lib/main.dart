import 'dart:io';

String readText(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync()?.trim() ?? '';
}

String money(int cents) => 'PHP ${(cents / 100).toStringAsFixed(2)}';

void main() {
  print('Campus Bike Hire');
  print('1 Standard | 2 Cargo | 0 Finish booking');
  // Start with one booking. Add the customer loop after that works.
}
