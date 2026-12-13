
int precedence(String operator) {
  switch (operator) {
    case '^':
      return 3;
    case '*':
    case '/':
    case '%':
      return 2;
    case '+':
    case '-':
      return 1;
    default:
      return -1;
  }
}

bool isOperator(String char) {
  return ['+', '-', '*', '/', '%', '^'].contains(char);
}

bool isOperand(String char) {
  return RegExp(r'^[a-zA-Z0-9]$').hasMatch(char);
}

bool isRightAssociative(String operator) {
  return operator == '^';
}

String infixToPostfix(String expression) {
  List<String> stack = [];
  List<String> output = [];

  for (int i = 0; i < expression.length; i++) {
    String char = expression[i];

    // Ignore spaces
    if (char.trim().isEmpty) {
      continue;
    }

    // Operand
    if (isOperand(char)) {
      output.add(char);
    }

    // Opening parenthesis
    else if (char == '(') {
      stack.add(char);
    }

    // Closing parenthesis
    else if (char == ')') {
      while (stack.isNotEmpty && stack.last != '(') {
        output.add(stack.removeLast());
      }

      if (stack.isEmpty) {
        throw FormatException("Mismatched parentheses");
      }

      stack.removeLast(); // Remove '('
    }

    // Operator
    else if (isOperator(char)) {
      while (stack.isNotEmpty &&
          stack.last != '(' &&
          (precedence(stack.last) > precedence(char) ||
              (precedence(stack.last) == precedence(char) &&
                  !isRightAssociative(char)))) {
        output.add(stack.removeLast());
      }

      stack.add(char);
    }

    // Invalid character
    else {
      throw FormatException("Invalid character: $char");
    }
  }

  // Pop remaining operators
  while (stack.isNotEmpty) {
    if (stack.last == '(') {
      throw FormatException("Mismatched parentheses");
    }

    output.add(stack.removeLast());
  }

  return output.join(' ');
}

void main() {
  print(infixToPostfix("A+B*C"));
  print(infixToPostfix("(A+B)*C"));
  print(infixToPostfix("A+B-C"));
  print(infixToPostfix("A^B^C"));
}
