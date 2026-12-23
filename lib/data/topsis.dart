import 'dart:math' as math;

/// TOPSIS: ranks options by how close they are to an imaginary option that has
/// the best value in every criterion, and how far from the worst one.
///
/// [matrix] holds one row per option and one column per criterion. [benefit]
/// says, per criterion, whether more is better. Returns a score from 0 to 1 for
/// every row, in the original order.
List<double> topsis({
  required List<List<double>> matrix,
  required List<double> weights,
  required List<bool> benefit,
}) {
  assert(weights.length == benefit.length);
  final criteria = weights.length;
  final sum = weights.fold(0.0, (a, b) => a + b);
  final w = [for (final v in weights) sum == 0 ? 1 / criteria : v / sum];

  final best = List.filled(criteria, 0.0);
  final worst = List.filled(criteria, 0.0);
  final scaled = [for (final _ in matrix) List.filled(criteria, 0.0)];
  for (var c = 0; c < criteria; c++) {
    final norm = math.sqrt(matrix.fold(0.0, (a, row) => a + row[c] * row[c]));
    for (var r = 0; r < matrix.length; r++) {
      scaled[r][c] = norm == 0 ? 0 : matrix[r][c] / norm * w[c];
    }
    final column = scaled.map((row) => row[c]);
    final hi = column.reduce(math.max), lo = column.reduce(math.min);
    best[c] = benefit[c] ? hi : lo;
    worst[c] = benefit[c] ? lo : hi;
  }

  double distance(List<double> a, List<double> b) {
    var d = 0.0;
    for (var c = 0; c < criteria; c++) {
      d += (a[c] - b[c]) * (a[c] - b[c]);
    }
    return math.sqrt(d);
  }

  return [
    for (final row in scaled)
      () {
        final toBest = distance(row, best), toWorst = distance(row, worst);
        final total = toBest + toWorst;
        return total == 0 ? 1.0 : toWorst / total;
      }(),
  ];
}
