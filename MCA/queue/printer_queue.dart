

import 'dart:collection';

void main(){

  Queue<String> printerQueue = Queue();

  printerQueue.addLast('Document A');
  printerQueue.addLast('Document B');
  printerQueue.addLast('Document C');
  printerQueue.addLast('Document D');

  while(printerQueue.isNotEmpty){

    String document = printerQueue.removeFirst();

    print("printing: $document");
  }
}