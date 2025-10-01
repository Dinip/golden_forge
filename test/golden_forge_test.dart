import 'package:flutter_test/flutter_test.dart';
import 'package:golden_forge/golden_forge.dart';

void main() {
  test('adds one to input values', () {
    final calculator = GoldenForge();
    expect(calculator.addOne(2), 3);
    expect(calculator.addOne(-7), -6);
    expect(calculator.addOne(0), 1);
  });
}
