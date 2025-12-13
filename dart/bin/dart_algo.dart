import 'dart:io';

void main(List<String> arguments) {
  _p2();
}

//List ab = stdin.readLineSync()!.split(" ").map((x) => int.parse(x)).toList();
void _p1() {
  var n = int.parse(stdin.readLineSync()!);
  String str = stdin.readLineSync()!;
  print(
    Iterable.generate(n - str.length).map((v) => 'o').toList().join() + str,
  );
}

void _p2() {
  final n = int.parse(stdin.readLineSync()!);
  List<List<int>> matrix = List.generate(n, (i) => List.filled(n, 0));
  var pos = [0, ((n - 1) / 2).toInt()];
  var k = 1;
  matrix[pos[0]][pos[1]] = k;
  for (int i = 0; i < n * n - 1; i++) {
    var tmp = [((pos[0] - 1) % n).toInt(), ((pos[1] + 1) % n).toInt()];
    k += 1;
    if (matrix[tmp[0]][tmp[1]] == 0) {
      pos = tmp;
      matrix[pos[0]][pos[1]] = k;
    } else {
      pos = [((pos[0] + 1) % n).toInt(), pos[1]];
    }
    matrix[pos[0]][pos[1]] = k;
  }

  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      stdout.write("${matrix[i][j]} ");
    }
    print('');
  }
}
