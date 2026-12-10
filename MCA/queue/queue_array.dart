class QueueArray {
  final int capacity;
  late List<int?> items;

  int front = 0;
  int rear = -1;

  QueueArray(this.capacity) {
    items = List<int?>.filled(capacity, null);
  }

  bool isEmpty() {
    return rear == -1;
  }

  bool isFull() {
    return rear == capacity - 1;
  }

  // Insert an element at the rear

  void enqueue(int value) {
    if (isFull()) {
      print('Queue Overflow');
      return;
    }
    rear++;
    items[rear] = value;

    print('$value inserted');
  }

  // Remove an element from the front
  int? dequeue() {
    if (isEmpty()) {
      print('Queue UnderFlow');
      return null;
    }
    int removedValue = items[front]!;

    items[front] = null;
    front++;

    if (front > rear) {
      front = 0;
      rear = -1;
    }
    return removedValue;
  }

  // View the front element

  int? peak() {
    if (isEmpty()) {
      print('Queue is Empty');
      return null;
    }
    return items[front];
  }

  void display() {
    if (isEmpty()) {
      print('Queue is empty');
      return;
    }

    for (int i = front; i <= rear; i++) {
      print(items[i]);
    }
  }
}
void main(){
  QueueArray queue = QueueArray(5);

  queue.enqueue(10);
  queue.enqueue(20);
  queue.enqueue(30);
  queue.enqueue(40);

  print('\nQueue elements:');
  queue.display();

  print('\nFront elemen: ${queue.peak()}');

  print('\nRemoved: ${queue.dequeue()}');

  print('\nAfter dequeue:');
  queue.display();
}