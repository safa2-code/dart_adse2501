/*
*Dart program to demonstrate asynchronous programming.
* Author: Sophia
* Description: This program demonstrates an asynchronous function simulating
* network request.
*
* Date: 2026-07-06
* */

//import the required  modules
import 'dart:async';
// ignore: unused_import
import 'dart:io';

//Asynchronous function to simulate network request
Future<void> fetchData() async
{
  print('fetching data, please wait...');
  // await Future.delayed(const Duration(seconds: 2)); // simulates network delay
  Future.delayed(const Duration(seconds: 2)); // simulates network delay
  print('Data fetched successfully');
}

void main()
{
  print("Task 1");
  fetchData(); //fetchData() is an asynchronous function
  print('Task 2');
  print('Task 3');


}