class Node {
  int data;
  Node? next;

  Node(this.data);
}

class CircularLinkedLists {
  Node? head;

  // Insert At beginning

  void insertAtBeginning(int data) {
    Node newNode = Node(data);

    if (head == null) {
      head = newNode;
      newNode.next = head;
      return;
    }

    Node? last = head;

    while (last!.next != head) {
      last = last.next;
    }
    last.next = newNode;
    newNode.next = head;
    head = newNode;
  }

  // Insert At End

  void insertAtEnd(int data) {
    Node newNode = Node(data);

    if (head == null) {
      head = newNode;
      newNode.next = head;
      return;
    }

    Node? current = head;

    while (current!.next != head) {
      current = current.next;
    }
    current.next = newNode;
    newNode.next = head;
  }

  // Display list

  void display() {
    if (head == null) {
      print("list is empty");
      return;
    }
    Node? current = head;

    do {
      print(current!.data);
      current = current.next;
    } while (current != head);
  }

  // Search

  bool search(int data) {
    if (head == null) return false;

    Node? current = head;

    do {
      if (current!.data == data) return true;

      current = current.next;
    } while (current!.next != head);
    return false;
  }

  // Delete At first node

  void deleteAtFirst() {
    if (head == null) return;

    if (head!.next == head) {
      head = null;
      return;
    }
    Node? last = head;

    while (last!.next != head) {
      last = last.next;
    }

    head = head!.next;
    last.next = head;
  }

  // Delete Last node

  void deleteLastNode() {
    if (head == null) return;

    if (head!.next == head) {
      head = null;
      return;
    }
    Node? current = head;

    while (current!.next!.next != head) {
      current = current.next;
    }
    current.next = head;
  }
}

void main() {
  CircularLinkedLists list = CircularLinkedLists();

  list.insertAtEnd(10);
  list.insertAtEnd(20);
  list.insertAtEnd(30);

  print('Original list: ');

  list.display();

  print('search 20: ${list.search(20)}');

  list.insertAtBeginning(5);

  print('After iserting 5"');
  list.display();

  list.deleteAtFirst();

  print('after dlete first node:');
  list.display();

  list.deleteLastNode();

  print('After delete laste node: ');
  list.display();
}
