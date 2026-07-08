/*
 * Dart program to demonstrate read file asynchronously.
 * Author: Sophia
 * Description: This program demonstrates reading a file asynchronously using Dart's Future and async/await features.
 * 
 * Date: 2026-07-06
 */

//import the required modules/libraries
import 'dart:io';
import 'dart:async';
import 'dart:convert'; //library to encode and decode data (mostly json)
import 'package:path/path.dart' as p; //library to handle file paths

//main function begins program execution
void main() async {

  String filePath = p.join(Directory.current.path, 'data', 'burger_sales.json'); // Specify the path to the file
  try
  {
    final salesData = await readBurgerSales(filePath); // Read the file asynchronously
    print("🍔 Burger Sales Records:");
    print("=======================================");
    for (var sale  in salesData) {
      print("ID: ${sale['ID']}");
      print("Date: ${sale['Date']}");
      print("Location: ${sale['Location']}");
      print("Burgers Sold: ${sale['Burger_sold']}");
      print("=======================================");
    }
    print("===============================================");
  }
  catch (e) {
    print("❌Error reading file: \n$e");
  }
}

Future<List<dynamic>> readBurgerSales(String filePath) async {
  final file = File(filePath);

  // Read file contents asynchronously
  final contents = await file.readAsString();

  // Decode JSON into a List of dynamic maps
  final data = jsonDecode(contents);

  // Ensure it's a List<dynamic>
  if (data is List<dynamic>) {
    return data;
  } else {
    throw FormatException("Expected a JSON list but got something else.");
  }
}




