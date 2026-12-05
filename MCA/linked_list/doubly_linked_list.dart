class Node {
  int data;
  Node? next;
  Node? prev;

  Node(this.data);
}

class DoublyLinkedList {
  Node? head;
  Node? tail;

  // Insert at beginning

  void insertAtBeginning(int data) {
    Node newNode = Node(data);

    if (head == null) {
      head = tail = newNode;
      return;
    }

    newNode.next = head;
    head!.prev = newNode;
    head = newNode;
  }

  // insert at end

  void insertAtEnd(int data) {
    Node newNode = Node(data);

    if (tail == null) {
      head = tail = newNode;
      return;
    }

    tail!.next = newNode;
    newNode.prev = tail;
    tail = newNode;
  }

  // Display forward

  void displayForward() {
    Node? current = head;

    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }

  // Display backword

  void displayBackword() {
    Node? current = tail;

    while (current != null) {
      print(current.data);
      current = current.prev;
    }
  }

  // Search

  bool search(int data) {
    Node? current = head;

    while (current != null) {
      if (current.data == data) {
        return true;
      }

      current = current.next;
    }

    return false;
  }

// Delete First

  void deleteFirst() {
    if (head == null) return;

    if (head == tail) {
      head = tail = null;
      return;
    }

    head = head!.next;
    head!.prev = null;
  }

  // Delete Last

  void deleteLast() {
    if (tail == null) return;

    if (head == tail) {
      head = tail = null;
      return;
    }

    tail = tail!.prev;
    tail!.next = null;
  }

  // Add a method to insert a node after a given value.

  void insertAtTarget(int data, int target) {
    Node? current = head;

    while (current != null && current.data != target) {
      current = current.next;
    }

    if (current == null) {
      print('target not found');
      return;
    }

    Node newNode = Node(data);

    newNode.next = current.next;
    newNode.prev = current;
    if (current.next != null) {
      current.next!.prev = newNode;
    }
    current.next = newNode;
  }

//   Add a method to delete a node containing a given value, including first and last node cases.

  void deleteAfterTarget(int target) {
    Node? current = head;

    while (current != null && current.data != target) {
      current = current.next;
    }

    if (current == null) {
      print('target not found');
      return;
    }

    current.next = current.next!.next;
    current.next!.prev = current;
  }

  void countMethod(){
    int count = 0;

    Node? current = head;

    while(current != null){
        count+=1;
        current = current.next;
    }

    print('counte of nodes is $count');
  }
}

void main() {
  DoublyLinkedList list = DoublyLinkedList();

  list.insertAtEnd(10);
  list.insertAtEnd(30);
  list.insertAtEnd(40);

  list.insertAtBeginning(5);
  list.insertAtTarget(15, 10);

  print("Forward:");
  list.displayForward();

  list.countMethod();

  print("Backword:");
  list.displayBackword();

  print("Search 20: ${list.search(20)}");

  list.deleteFirst();

  print("After deleting first"); 
  list.displayForward();

  list.deleteLast();

  print("After deleting last");
  list.displayForward();

  print("After deleting target");
  list.deleteAfterTarget(10);
  list.displayForward();
}
