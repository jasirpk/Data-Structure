// class Node {
//   int data;
//   Node? next;

//   Node(this.data);
// }

// class SinglyLinkedList {
//   Node? head;

//   // Insert at beginning
//   void insertAtBeginning(int value) {
//     Node newNode = Node(value);

//     newNode.next = head;
//     head = newNode;
//   }

//   // Insert at end
//   void insertAtEnd(int value) {
//     Node newNode = Node(value);

//     if (head == null) {
//       head = newNode;
//       return;
//     }

//     Node current = head!;

//     while (current.next != null) {
//       current = current.next!;
//     }

//     current.next = newNode;
//   }

//   // Traverse
//   void display() {
//     Node? current = head;

//     while (current != null) {
//       print(current.data);
//       current = current.next;
//     }
//   }

//   // Search
//   bool search(int value) {
//     Node? current = head;

//     while (current != null) {
//       if (current.data == value) {
//         return true;
//       }

//       current = current.next;
//     }

//     return false;
//   }

//   // Delete first node
//   void deleteFirst() {
//     if (head != null) {
//       head = head!.next;
//     }
//   }
// }

// void main() {
//   SinglyLinkedList list = SinglyLinkedList();

//   list.insertAtEnd(10);
//   list.insertAtEnd(20);
//   list.insertAtEnd(30);

//   list.insertAtBeginning(5);

//   print("Original List:");
//   list.display();

//   print("\nSearching for 20:");
//   print(list.search(20));

//   list.deleteFirst();

//   print("\nAfter deleting first node:");
//   list.display();
// }

// insertAtBeginning
// insertAtEnd
// display
// search
// deleteFirst

// class Node {
//   int data;
//   Node? next;

//   Node(this.data);
// }

// class SinglyLinkedList {
//   Node? head;

//   void insertAtBeginning(int value) {
//     Node newValue = Node(value);
//     newValue.next = head;
//     head = newValue;
//   }

//   void insertAtEnd(int data) {
//     Node newValue = Node(data);

//     if (head == null) {
//       head = newValue;
//       return;
//     }

//     Node current = head!;

//     while (current.next != null) {
//       current = current.next!;
//     }
//     current.next = newValue;
//   }

//   void display() {
//     Node? current = head!;

//     while (current != null) {
//       print(current.data);
//       current = current.next;
//     }
//   }

//   bool search(int value) {
//     Node? current = head;

//     while (current != null) {
//       if (current.data == value) {
//         return true;
//       }
//       current = current.next;
//     }
//     return false;
//   }

//   void deleteFirst() {
//     if (head != null) {
//       head = head!.next;
//     }
//   }
// }

// void main() {
//   SinglyLinkedList list = SinglyLinkedList();

//   list.insertAtEnd(10);
//   list.insertAtEnd(20);
//   list.insertAtEnd(30);
//   print('added end vlaues');

//   list.display();

//   list.insertAtBeginning(5);
//   print('listed at beginning');
//   list.display();

//   print(list.search(30));

//   list.deleteFirst();

//   print('dlete at first node');
//   list.display();
// }

class Node {
  int data;
  Node? next;

  Node(this.data);
}

class SinglyLinkedList {
  Node? head;

  // Draw a linked list containing 10, 20, 30, 40.

  void drawLinkedList() {
    Node? current = head;

    if (current != null) {
      print(current.data);

      current = current.next;
    }
  }

// Insert 5 at the beginning.
  void insertAtBeginning(int data) {
    Node? newValue = Node(data);

    newValue.next = head;
    head = newValue;
  }

  // Insert 50 at the end.

  void insertAtEnd(int data) {
    Node? newValue = Node(data);

    if (head == null) {
      head = newValue;
      return;
    }
    Node current = head!;

// 5,10,20,30
    while (current.next != null) {
      current = current.next!;
    }

    current.next = newValue;
  }

  // Insert 25 after 20.

  void insertAfter(int target, int data) {
    Node? newValue = Node(data);
    Node? current = head;

// 5,10,20, [25], 30
    while (current != null && current.data != target) {
      current = current.next;
    }

    if (current == null) {
      print('$target not found');
      return;
    }

    newValue.next = current.next;
    current.next = newValue;
  }

  // Delete the first node.

  void deleteFirst() {
    if (head != null) {
      head = head?.next;
    }
  }

  // Delete the last node.

  void deleteLast() {
    Node? current = head;

// 5,10,20,30
    while (current!.next!.next != null) {
      current = current.next;
    }

    current.next = null;
  }

  // Search for 30 and explain how many nodes you visit.

  void searchAndHow(int data) {
    Node? targetData = Node(data);

    if (head == targetData) {
      print('target data found');
      return;
    }
    Node? current = head;
    int count = 0;

    while (current != null) {
      count++;
      if (current.data == targetData) {
        print('target data found');
        print('we visited $count times');
        return;
      }
      current = current.next;
    }

    print('target data not found');
    print('we visited $count times');
  }
}

