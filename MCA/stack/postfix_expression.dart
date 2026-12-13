
import 'dart:math' as math;

num evaluatePostfix(String expression) {
  List<num> stack = [];

  // Split expression into tokens
  List<String> tokens = expression.trim().split(RegExp(r'\s+'));

  for (String token in tokens) {

    // Check whether token is a number
    num? number = num.tryParse(token);

    if (number != null) {
      stack.add(number);
    }

    // Otherwise, process as an operator
    else {
      if (!['+', '-', '*', '/', '%', '^'].contains(token)) {
        throw FormatException("Invalid token: $token");
      }

      // An operator requires two operands
      if (stack.length < 2) {
        throw FormatException("Invalid postfix expression");
      }

      num right = stack.removeLast();
      num left = stack.removeLast();

      num result;

      switch (token) {
        case '+':
          result = left + right;
          break;

        case '-':
          result = left - right;
          break;

        case '*':
          result = left * right;
          break;

        case '/':
          if (right == 0) {
            throw IntegerDivisionByZeroException();
          }
          result = left / right;
          break;

        case '%':
          if (right == 0) {
            throw IntegerDivisionByZeroException();
          }
          result = left % right;
          break;

        case '^':
          result = math.pow(left, right);
          break;

        default:
          throw FormatException("Unknown operator");
      }

      // Push calculated result
      stack.add(result);
    }
  }

  // Exactly one result must remain
  if (stack.length != 1) {
    throw FormatException("Invalid postfix expression");
  }

  return stack.last;
}

void main() {
  print(evaluatePostfix("10 20 30 * +"));
  print(evaluatePostfix("10 5 -"));
  print(evaluatePostfix("10 5 /"));
  print(evaluatePostfix("2 3 ^"));
}
