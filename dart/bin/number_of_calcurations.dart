int linearTime(int n, int x, int y) {
  return Iterable.generate(
    n,
    (i) => i + 1,
  ).where((i) => i % x == 0 || i % y == 0).length;
}

int wholeSearch(int n, int s) {
  // ex: n = 2, s = 3
  // [1, 1], [1, 2], [2, 1], [2, 2]
  // [1 + 1], [1 + 2], [2 + 1], [2 + 2]
  // 2 <= s -> true, 3 <= s -> true, 3 <= s -> true, 4 <= s -> false
  return Iterable.generate(n, (v) => v + 1)
      .expand((i) => Iterable.generate(n, (j) => [i, j + 1]))
      .where((l) => l[0] + l[1] <= s)
      .length;
}
