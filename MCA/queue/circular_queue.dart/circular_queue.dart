class CircularQueue {
  late List<int?> items;
  int capacity;
  int front = -1;
  int rear = -1;

  CircularQueue(this.capacity) {
    if (capacity <= 0) {
      throw ArgumentError('Capacity must be greater than zero');
    }
    items = List<int?>.filled(capacity, null);
  }

  // check whethere queue is empty

  bool isEmpty() {
    return rear == -1;
  }

  bool isFull() {
    return (rear + 1) % capacity == front;
  }

  // Insert an element

  void enqueue(int value) {
    if (isFull()) {
      print('Queue is Full');
      return;
    }
    if (isEmpty()) {
      print('Queue is Empty');
      return;
    }

    rear = (rear + 1) % capacity;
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

    // if only one element exists

    if (front == rear) {
      front = -1;
      rear = -1;
    } else {
      front = (front + 1) % capacity;
    }
    return removedValue;
  }

  int? peek(){
    if(isFull()){
      return null;
    }

    return items[front];
  }

   // Count elements

   
}
