import 'package:flutter_test/flutter_test.dart';
import 'package:text_scale_guard/text_scale_guard.dart';

void main() {
  test('risk levels', () {
    expect(riskForScale(1), TextScaleRisk.normal);
    expect(riskForScale(1.4), TextScaleRisk.large);
    expect(riskForScale(2), TextScaleRisk.extreme);
  });
  test('spacing and stacking', () {
    expect(adaptiveSpacing(16, 2), 24);
    expect(shouldStack(scale: 2, width: 900), isTrue);
    expect(shouldStack(scale: 1, width: 900), isFalse);
  });
}
