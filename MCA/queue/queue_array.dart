// class QueueArray {
//   final int capacity;
//   late List<int?> items;

//   int front = 0;
//   int rear = -1;

//   QueueArray(this.capacity) {
//     items = List<int?>.filled(capacity, null);
//   }

//   bool isEmpty() {
//     return rear == -1;
//   }

//   bool isFull() {
//     return rear == capacity - 1;
//   }

//   // Insert an element at the rear

//   void enqueue(int value) {
//     if (isFull()) {
//       print('Queue Overflow');
//       return;
//     }
//     rear++;
//     items[rear] = value;

//     print('$value inserted');
//   }

//   // Remove an element from the front
//   int? dequeue() {
//     if (isEmpty()) {
//       print('Queue UnderFlow');
//       return null;
//     }
//     int removedValue = items[front]!;

//     items[front] = null;
//     front++;

//     if (front > rear) {
//       front = 0;
//       rear = -1;
//     }
//     return removedValue;
//   }

//   // View the front element

//   int? peak() {
//     if (isEmpty()) {
//       print('Queue is Empty');
//       return null;
//     }
//     return items[front];
//   }

//   void display() {
//     if (isEmpty()) {
//       print('Queue is empty');
//       return;
//     }

//     for (int i = front; i <= rear; i++) {
//       print(items[i]);
//     }
//   }
// }

// void main() {
//   QueueArray queue = QueueArray(5);

//   queue.enqueue(10);
//   queue.enqueue(20);
//   queue.enqueue(30);
//   queue.enqueue(40);

//   print('\nQueue elements:');
//   queue.display();

//   print('\nFront elemen: ${queue.peak()}');

//   print('\nRemoved: ${queue.dequeue()}');

//   print('\nAfter dequeue:');
//   queue.display();
// }

class Queue {
  late List<int?> items;
  final int opacity;

  int rear = -1;
  int front = 0;

  Queue(this.opacity) {
    items = List<int?>.filled(opacity, null);
  }

  bool isEmpty() {
    return rear == -1;
  }

  bool isFull() {
    return rear == opacity - 1;
  }

  void enqueue(int value) {
    if (isFull()) {
      print('Queue OverFlow');
      return;
    }
    rear++;
    items[rear] = value;
    print('$value inserted');
  }

  int? dequeue() {
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }
    int removedValue = items[front]!;
    items[front] = null;
    front++;

    if (front > rear) {
      rear = -1;
      front = 0;
    }
    return removedValue;
  }

  void display() {
    if (isEmpty()) {
      print('Queue is Empty');
      return;
    }

    for (int i = front; i <= rear; i++) {
      print(items[i]);
    }
  }

  int? size() {
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }
    int number = 0;

    for (int i = front; i <= rear; i++) {
      number++;
    }
    return number;
  }
}

void main() {
  Queue queue = Queue(5);

  queue.enqueue(50);
  queue.enqueue(60);

  print('\ndded elements:');
  queue.display();

  queue.enqueue(70);
  print('inserted 70 element:');
  queue.display();

  print('elements count ${queue.size()}');

  queue.dequeue();
  queue.dequeue();
  print('\nafter removed elements:');
  queue.display();
}
