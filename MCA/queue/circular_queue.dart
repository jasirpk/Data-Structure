
class CircularQueue {
  late List<int?> queue;
  int front = -1;
  int rear = -1;
  int capacity;

  CircularQueue(this.capacity) {
    if (capacity <= 0) {
      throw ArgumentError("Capacity must be greater than zero");
    }

    queue = List<int?>.filled(capacity, null);
  }

  // Check whether queue is empty
  bool isEmpty() {
    return front == -1;
  }

  // Check whether queue is full
  bool isFull() {
    return (rear + 1) % capacity == front;
  }

  // Insert an element
  void enqueue(int value) {
    if (isFull()) {
      print("Queue is full");
      return;
    }

    // First element
    if (isEmpty()) {
      front = 0;
    }

    rear = (rear + 1) % capacity;
    queue[rear] = value;

    print("$value inserted");
  }

  // Remove an element
  int? dequeue() {
    if (isEmpty()) {
      print("Queue is empty");
      return null;
    }

    int removedValue = queue[front]!;

    queue[front] = null;

    // If only one element exists
    if (front == rear) {
      front = -1;
      rear = -1;
    } else {
      front = (front + 1) % capacity;
    }

    return removedValue;
  }

  // View the front element
  int? peek() {
    if (isEmpty()) {
      return null;
    }

    return queue[front];
  }

  // Count elements
  int size() {
    if (isEmpty()) {
      return 0;
    }

    if (rear >= front) {
      return rear - front + 1;
    }

    return capacity - front + rear + 1;
  }

  // Display elements
  void display() {
    if (isEmpty()) {
      print("Queue is empty");
      return;
    }

    int i = front;

    while (true) {
      print(queue[i]);

      if (i == rear) {
        break;
      }

      i = (i + 1) % capacity;
    }
  }
}

void main() {
  CircularQueue queue = CircularQueue(5);

  queue.enqueue(10);
  queue.enqueue(20);
  queue.enqueue(30);
  queue.enqueue(40);
  queue.enqueue(50);

  print("\nInitial queue:");
  queue.display();

  print("\nRemoved: ${queue.dequeue()}");
  print("Removed: ${queue.dequeue()}");

  print("\nInserting new elements:");
  queue.enqueue(60);
  queue.enqueue(70);

  print("\nFinal queue:");
  queue.display();

  print("\nFront element: ${queue.peek()}");
  print("Queue size: ${queue.size()}");
}
