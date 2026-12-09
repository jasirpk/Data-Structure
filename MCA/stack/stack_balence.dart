bool isBalanced(String expression) {
  List<String> stack = [];

  for (int i = 0; i < expression.length; i++) {
    String char = expression[i];

    if (char == '(' || char == '{' || char == '[') {
      stack.add(char);
    } else if (char == ')' || char == '}' || char == ']') {
      if (stack.isEmpty) {
        return false;
      }
      String last = stack.removeLast();

      if (char == ')' && last != '(') {
        return false;
      }
      if (char == '}' && last != '{') {
        return false;
      }
      if (char == ']' && last != '[') {
        return false;
      }
    }
  }
  return stack.isEmpty;
}

void main() {
  String expression1 = "{[ (A + B) * C ]}";
  String expression2 = "{[(A + B] * C)}";
  String expression3 = "((A + B)";
  String expression4 = "A + B)";

  print(isBalanced(expression1)); // true
  print(isBalanced(expression2)); // false
  print(isBalanced(expression3)); // false
  print(isBalanced(expression4)); // false
}
