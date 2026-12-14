class Node {
  int data;
  Node? left;
  Node? right;

  Node(this.data);
}

void main() {
  Node root = Node(10);

  root.left = Node(20);
  root.right = Node(30);

  root.left!.left = Node(40);
  root.left!.right = Node(50);

  print(root.data);
  print(root.left!.data);
  print(root.right!.data);
}
