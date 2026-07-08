/*
*Dart program to demonstrate arithmetic operators.
*Author: Safa
*Describsion:This program demonstrates the various dart arithmetic operators.
*Date: 2026-06-25
*/

import 'dart:math'; //import the dart math library

void main(){
  // variables to be used in the program
  int num1 = 5, num2 = 3;
  //program header
  print("addition: ${num1 + num2}");
  print("subtraction: ${num1 - num2}");
  print("multiplication: ${num1 * num2}");
  print("division: ${num1 ~/ num2}");
  print("modulo: ${num1 % num2}");

  print("\nExponentiation");
  print("$num1 raised to the power of $num2 is ${pow(num1, num2)}");

  print("\nIncrement Operators '++'");
  int n = num1; //n is assigned 5
  print("original value of 'n' is: $n");
  print("post increment(n++): ${n++}"); //post increment
  print("Current value of 'n' is: $n");
  print("pre-increment(++n): ${++n}"); //pre increment
  print("Current value of 'n' is: $n");

  print("\nDecrement Operators '--'");
  n = num1; //n is reassigned to 5
  print("Original value of 'n' is: $n");
  print("post-decrement(n--): ${n--}"); //post decrement
  print("Current value of 'n' is: $n");
  print("pre-decrement(--n): ${--n}"); //pre decrement
  print("Current value of 'n' is: $n");
  print("\n==== END OF DART ARITHMETIC OPERATORS DEMONSTRATION ====");


}