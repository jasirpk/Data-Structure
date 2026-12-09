class Node {
  int data;
  Node? next;
  Node(this.data);
}

class StackLinkedList {
  Node? top;

  bool isEmpty() {
    return top == null;
  }

  // Push: Insert an element at the beginning

  void push(int data) {
    Node? newNode = Node(data);

    newNode.next = top;
    top = newNode;

    print('$data pushed');
  }
  // pop: remove the top element

  int? pop() {
    if (isEmpty()) {
      print('stack underflow');
      return null;
    }
    int removedValue = top!.data;

    top = top!.next;
    return removedValue;
  }

  int? peek() {
    if (isEmpty()) {
      print('Stack is empty');
      return null;
    }
    return top!.data;
  }
  // Display stack

  void display() {
    if (isEmpty()) {
      print('stack is empty');
      return;
    }
    Node? current = top;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }

  // Size - number of nodes
  int size(){
    int number = 0;

    Node? current = top;

    while(current != null){
      number ++;
      current = current.next;
    }
    return number;
  }

  // Clear - removes all nodes
  void clear(){
    top = null;
  }

}

void main() {
  StackLinkedList stack = StackLinkedList();

  stack.push(10);
  stack.push(20);
  stack.push(30);
  stack.push(100);
  stack.push(200);
  stack.push(300);
  stack.push(400);

  print('\nstack display:\n');
  stack.display();

  print('\nTop element: ${stack.peek()}');

  print('\nRemoved: ${stack.pop()}');
  print('\nRemoved: ${stack.pop()}');
  print('\nRemoved: ${stack.pop()}');

  print("\nAfter pop:");
  stack.display();

  print("\nIs Stack empty? ${stack.isEmpty()}");
}
