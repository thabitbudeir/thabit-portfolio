import 'package:flutter_test/flutter_test.dart';
import 'package:portofalio/data/topsis.dart';

void main() {
  const matrix = [
    [100.0, 90.0],
    [200.0, 60.0],
    [150.0, 95.0],
  ];

  test('a bid that is best everywhere scores 1, worst everywhere scores 0', () {
    final s = topsis(
      matrix: const [
        [10, 90],
        [20, 50],
      ],
      weights: const [1, 1],
      benefit: const [false, true],
    );
    expect(s[0], closeTo(1, 1e-9));
    expect(s[1], closeTo(0, 1e-9));
  });

  test('moving all the weight changes the winner', () {
    int winner(List<double> w) {
      final s = topsis(
        matrix: matrix,
        weights: w,
        benefit: const [false, true],
      );
      return s.indexOf(s.reduce((a, b) => a > b ? a : b));
    }

    expect(winner([1, 0]), 0);
    expect(winner([0, 1]), 2);
  });

  test('only the ratio between weights matters', () {
    List<double> run(List<double> w) =>
        topsis(matrix: matrix, weights: w, benefit: const [false, true]);
    final a = run([1, 3]), b = run([2, 6]);
    for (var i = 0; i < a.length; i++) {
      expect(a[i], closeTo(b[i], 1e-12));
    }
  });

  test('all weights at zero fall back to equal weights', () {
    List<double> run(List<double> w) =>
        topsis(matrix: matrix, weights: w, benefit: const [false, true]);
    expect(run([0, 0]), run([1, 1]));
  });

  test('identical bids do not divide by zero', () {
    final s = topsis(
      matrix: const [
        [0, 5],
        [0, 5],
      ],
      weights: const [1, 1],
      benefit: const [true, true],
    );
    expect(s.every((v) => v.isFinite), isTrue);
  });
}
