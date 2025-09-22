class Calculator {
  int add(int a, int b) => a + b;

  int subtract(int a, int b) => a - b;

  double divide(int a, int b) {
    if (b == 0) {
      throw ArgumentError('Cannot divide by zero');
    }
    return a / b;
  }

  Future<int> multiplyAsync(int a, int b) async {
    await Future.delayed(Duration(milliseconds: 100));
    return a * b;
  }
}