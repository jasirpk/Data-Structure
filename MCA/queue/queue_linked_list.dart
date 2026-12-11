class Node {
  int data;
  Node? next;

  Node(this.data);
}

class QueueLinkedList {
  Node? front;
  Node? rear;

  bool isEmpty() {
    return rear == null;
  }

  // Add an element at ther rear
  void enque(int value) {
    Node? newNode = Node(value);

    if (isEmpty()) {
      front = newNode;
      rear = newNode;
    } else {
      rear!.next = newNode;
      rear = newNode;
    }
    print('$value inserted');
  }

  int? dequeue() {
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }
    int removedValue = front!.data;
    front = front!.next;

    if (front == null) {
      rear = null;
    }

    return removedValue;
  }

  int? peek() {
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }
    return front!.data;
  }

  int? size() {
    int count = 0;
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }

    Node? current = front;

    while (current != null) {
      count++;
      current = current.next;
    }
    return count;
  }

  void display() {
    if (isEmpty()) {
      print('Queue is Empty');
      return;
    }
    Node? current = front;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }
}

void main() {
  QueueLinkedList queue = QueueLinkedList();

  queue.enque(10);
  queue.enque(20);
  queue.enque(30);

  print('\nelements:');
  queue.display();

  print('\nelements size: ${queue.size()}');
  print('\ntop view element ${queue.peek()}');
  print('Removed after');
  queue.dequeue();
  queue.display();
}
