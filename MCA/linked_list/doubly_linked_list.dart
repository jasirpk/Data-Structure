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

}

void main(){

    DoublyLinkedList list = DoublyLinkedList();

    list.insertAtEnd(10);
    list.insertAtEnd(30);
    list.insertAtEnd(40);

    list.insertAtBeginning(5);

    print("Forward:");
    list.displayForward();

    print("Backword:");
    list.displayBackword();

    print("Search 20: ${list.search(20)}");

    list.deleteFirst();

    print("After deleting first");
    list.displayForward();

    list.deleteLast();

    print("After deleting last");
    list.displayForward();
}
