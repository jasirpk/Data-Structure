class StackArray {
  late List<int?> items;
  final int capacity;
  int top = -1;
  StackArray(this.capacity) {
    items = List<int?>.filled(capacity, null);
  }

  bool isEmpty() {
    return top == -1;
  }

  // Check whether stack is full

  bool isFull() {
    return top == capacity - 1;
  }
  // insert an element

  void push(int value) {
    if (isFull()) {
      print('start overflow');
      return;
    }
    top++;
    items[top] = value;
    print('$value pushed');
  }

  // Remove the top element
  int? pop() {
    if (isEmpty()) {
      print('stak underflow');
      return null;
    }
    int removedValue = items[top]!;
    items[top] = null;
    top--;

    return removedValue;
  }

  int? peek() {
    if (isEmpty()) {
      print('stack is empty');
      return null;
    }
    return items[top];
  }
  // Display stack top to bottom

  void display() {
    if (isEmpty()) {
      print('stack is empty');
      return;
    }
    for (int i = top; i >= 0; i--) {
      print(items[i]);
    }
  }
}

void main() {
  StackArray stack = StackArray(5);

  stack.push(10);
  stack.push(20);
  stack.push(30);

  print('\nStack elements:');
  stack.display();

  print('\nTop element: ${stack.peek()}');
  print('\nRemoved element: ${stack.pop()}');
}
