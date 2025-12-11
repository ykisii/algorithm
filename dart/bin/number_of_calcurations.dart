int linearTime(int n, int x, int y) {
  return Iterable.generate(n, (i) => i + 1)
            .where((i)=> i % x == 0 || i % y == 0).length;
}

int wholeSearch(int n, int s) {
  return 0;
}