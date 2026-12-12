import 'dart:math';
import 'dart:typed_data';

/// BIP-340 auxiliary data. The signing entry point supplies Random.secure().
Uint8List schnorrAux(Random random) {
  final aux = Uint8List(32);
  for (var i = 0; i < aux.length; i++) {
    aux[i] = random.nextInt(256); // The upper bound is exclusive.
  }
  return aux;
}
