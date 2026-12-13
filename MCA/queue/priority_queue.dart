class PrioriyItem {
  String data;
  int priority;

  PrioriyItem(this.data, this.priority);
}

class PrioriyQueue {
  List<PrioriyItem> items = [];

  bool isEmpty() {
    return items.isEmpty;
  }

  // Insert an items

  void enqueue(String data, int priority) {
    items.add(PrioriyItem(data, priority));
    print('$data inserted with priority $priority');
  }

  // Remove the highest-priority item

  PrioriyItem? dequeue() {
    if (isEmpty()) {
      print('Priority Queue is Emtpy');
      return null;
    }
    int prioriyIndex = 0;

    for (int i = 1; i < items.length; i++) {
      if (items[i].priority < items[prioriyIndex].priority) {
        prioriyIndex = i;
      }
    }
    return items.removeAt(prioriyIndex);
  }
  // View the highest priority item

  PrioriyItem? peek() {
    if (isEmpty()) {
      return null;
    }

    int priorityIndex = 0;

    for (int i = 1; i < items.length; i++) {
      if (items[i].priority < items[priorityIndex].priority) {
        priorityIndex = i;
      }
    }
    return items[priorityIndex];
  }

  // Display all items

  void display() {
    if (isEmpty()) {
      print('Priority Queue is Empty');
      return;
    }
    for (var item in items) {
      print('${item.data} - Priority: ${item.priority}');
    }
  }

  // Return number of items

  int? size() {
    return items.length;
  }
}

void main() {
  PrioriyQueue queue = PrioriyQueue();

  queue.enqueue("Patient A", 3);
  queue.enqueue("Patient B", 1);
  queue.enqueue("Patient C", 2);
  queue.enqueue("Patient D", 1);

  print('\nQueue contents:');
  queue.display();

  print('\nNext Patient:');
  print(queue.peek()!.data);

  print('\nServing patients:');

  while (!queue.isEmpty()) {
    PrioriyItem removed = queue.dequeue()!;

    print("${removed.data} - Priority: ${removed.priority}");
  }
}
