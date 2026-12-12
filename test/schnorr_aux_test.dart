import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kaspa_dart/kaspa/transaction/src/schnorr_aux.dart';

class _BoundaryRandom implements Random {
  int calls = 0;

  @override
  int nextInt(int max) {
    expect(max, 256);
    return (calls++).isEven ? 0 : max - 1;
  }

  @override
  bool nextBool() => throw UnsupportedError('nextBool');

  @override
  double nextDouble() => throw UnsupportedError('nextDouble');
}

void main() {
  test('Schnorr auxiliary data includes both byte boundaries', () {
    final random = _BoundaryRandom();
    final aux = schnorrAux(random);
    expect(random.calls, 32);
    expect(aux, List.generate(32, (i) => i.isEven ? 0 : 255));
  });
}
