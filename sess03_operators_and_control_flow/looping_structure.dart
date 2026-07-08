/*
Dart program to demonstrate looping structures in Dart.
author: sophia
Description: This program demonstrates the use of different looping structures in Dart, including for loops, while loops, and do-while loops.
date: 2026-06-29

*/

void main() {
  //program hrader
  print(
    "=========================DART LOOPING STRUCTURES=========================",
  );
  //---------------------------------------------------------
  //1. For Loop
  // The for loop is used to execute a block of code a specific number of times.
  print("\n1. for loop");
  int n = 1; //looping variable
  for (; n <= 7; n++) //looping condition
  {
    print("Currently on iteration $n");
    print("for loop iteration: $n");
  }

  //---------------------------------------------------------
  //2. While Loop
  // The while loop is used to execute a block of code as long as a specified condition is true.
  print("\n2. while loop");
  int m = 1;
  while (m <= 7) {
    print("Currently on iteration $m");
    print("while loop iteration: $m");
    m++;
  }

  //---------------------------------------------------------
  //3. Do-While Loop
  // The do-while loop is used to execute a block of code at least once, and then repeatedly as long as a specified condition is true.
  print("\n3. do-while loop");
  int p = 1;
  do {
    print("Currently on iteration $p");
    print("do-while loop iteration: $p");
    p++;
  } while (p <= 7);

  //---------------------------------------------------------
  //4. For...In Loop
  // The for...in loop is used to iterate over the elements of a collection.
  print("\n4. for...in loop");
  List<String> fruits = [
    "apple",
    "banana",
    "orange",
    "grape",
    "kiwi",
    "mango",
    "pineapple",
  ];
  for (String fruit in fruits) {
    print("Currently on iteration $fruit");
    print("for...in loop iteration: $fruit");
  }

  //---------------------------------------------------------
  //5. ForEach() method
  // --------------------------------------------------------
  print("\n5. forEach() method");
  // ignore: avoid_function_literals_in_foreach_calls
  fruits.forEach((fruit) => print(fruit));

  /// -------------------------------------------
  /// 6. Break statement
  /// -----------------------------------------
  print("\n6. break statement");
  n = 1;
  for (; n <= 10; n++) {
    if (n == 5) {
      print("loop terminated at n = $n");
      break;
    }
    print("n = $n");
  }

  /// -------------------------------------------
  /// 7.Continue statement
  /// -------------------------------------------
  print("\n7. continue statement");
  n = 1;
  for (; n <= 10; n++) {
    if (n == 6) {
      print("Skipped n $n");
      continue;
    }
    print("n = $n");
  }

  /// -------------------------------------------
  /// 8. Nested loops
  /// -----------------------------------------
  print("\n8. Nested loops");

  for (int row = 1; row <= 3; row++) {
    for (int col = 1; col <= 3; col++) {
      print("Row: $row, Column: $col");
    }
  }

  print(
    "\n=========================END OF DART LOOPING CONSTRUCTOR DEMONSTRATION=========================",
  );
}
