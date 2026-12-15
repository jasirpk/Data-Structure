class Node {
  String data;
  Node? left;
  Node? right;

  Node(this.data);
}

class BinaryTree {
  // Pre Order

  void preOrder(Node? root) {
    if (root == null) return;

    print(root.data);

    preOrder(root.left);
    preOrder(root.right);
  }

  // In order
  void inOrder(Node? root) {
    if (root == null) return;

    inOrder(root.left);
    print(root.data);
    inOrder(root.right);
  }

  // Post Order

  void postOrder(Node? root) {
    if (root == null) return;

    postOrder(root.left);
    postOrder(root.right);

    print(root.data);
  }
}

void main() {
  Node root = Node("A");

  root.left = Node("B");
  root.right = Node("C");

  root.left!.left = Node("D");
  root.left!.right = Node("E");

  root.right!.right = Node("F");

  BinaryTree tree = BinaryTree();

  print('\nPre Order: ');
  tree.preOrder(root);

  print('\nIn Order: ');
  tree.inOrder(root);

  print("\nPost Order: ");
  tree.postOrder(root);
}
