class Node {
  int data;
  Node? next;

  Node(this.data);
}

class SinglyLinkedList {
  Node? head;

  // Insert at beginning
  void insertAtBeginning(int value) {
    Node newNode = Node(value);

    newNode.next = head;
    head = newNode;
  }

  // Insert at end
  void insertAtEnd(int value) {
    Node newNode = Node(value);

    if (head == null) {
      head = newNode;
      return;
    }

    Node current = head!;

    while (current.next != null) {
      current = current.next!;
    }

    current.next = newNode;
  }

  // Traverse
  void display() {
    Node? current = head;

    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }

  // Search
  bool search(int value) {
    Node? current = head;

    while (current != null) {
      if (current.data == value) {
        return true;
      }

      current = current.next;
    }

    return false;
  }

  // Delete first node
  void deleteFirst() {
    if (head != null) {
      head = head!.next;
    }
  }
}

void main() {
  SinglyLinkedList list = SinglyLinkedList();

  list.insertAtEnd(10);
  list.insertAtEnd(20);
  list.insertAtEnd(30);

  list.insertAtBeginning(5);

  print("Original List:");
  list.display();

  print("\nSearching for 20:");
  print(list.search(20));

  list.deleteFirst();

  print("\nAfter deleting first node:");
  list.display();
}