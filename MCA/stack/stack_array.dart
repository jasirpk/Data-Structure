class StackArray {
  late List<int?> items;
  final int capacity;
  int top = -1;
  StackArray(this.capacity) {
    items = List<int?>.filled(capacity, null);
  }

  bool isEmpty(){
    return top == -1;
  }

  // Check whether stack is full 

  bool isFull(){
   return top == capacity-1;
  }
  // insert an element

  void push(int value){
    
  }
}
