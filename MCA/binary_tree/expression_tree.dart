class Node {
  String value;
  Node? left;
  Node? right;

  Node(this.value);
}

class ExpressionTree {
  bool isOperator(String value) {
    return ["+", "-", "*", "/"].contains(value);
  }

  // Construct tree from postfix expression
  Node buildFromPostfix(String expression) {
    List<Node> stack = [];

    List<String> tokens = expression.split(" ");

    for (String token in tokens) {
      if (!isOperator(token)) {
        stack.add(Node(token));
      } else {
        if (stack.length < 2) {
          throw FormatException("Invalid postfix expression");
        }

        Node right = stack.removeLast();
        Node left = stack.removeLast();

        Node operatorNode = Node(token);

        operatorNode.left = left;
        operatorNode.right = right;

        stack.add(operatorNode);
      }
    }

    if (stack.length != 1) {
      throw FormatException("Invalid postfix expression");
    }

    return stack.removeLast();
  }

  // Preorder
  void preorder(Node? root) {
    if (root == null) return;

    print(root.value);
    preorder(root.left);
    preorder(root.right);
  }

  // Inorder with parentheses
  void inorder(Node? root) {
    if (root == null) return;

    if (isOperator(root.value)) {
      print("(");
    }

    inorder(root.left);
    print(root.value);
    inorder(root.right);

    if (isOperator(root.value)) {
      print(")");
    }
  }

  // Postorder
  void postorder(Node? root) {
    if (root == null) return;

    postorder(root.left);
    postorder(root.right);
    print(root.value);
  }
}

void main() {
  ExpressionTree tree = ExpressionTree();

  String postfix = "a b + c d e / - *";

  Node root = tree.buildFromPostfix(postfix);

  print("Prefix (Preorder):");
  tree.preorder(root);

  print("\nInfix (Inorder):");
  tree.inorder(root);

  print("\nPostfix (Postorder):");
  tree.postorder(root);
}
