/*
 * Dart program to demonstrate asynchronous programming using Future and async/await.
 * author: Sophia
* Description: This program simulates ordering a pizza using future, async, awaits.
* and . then() .This demonstrates programming for tasks with delays, such as 
* placing and order, waiting for it to be prepared, and delevered.
*
* Date: 2026-06-10

 */

//import required dart libraries
import 'dart:math';

void main() {
  print("Welcome to Dart pizzeria!");

  //using then() for basic future handling
  placeOrder("Pepperoni")
      .then((orderNumber) {
        print("Order #$orderNumber is ready for delivery!");
      })
      .catchError((error) {
        print("order failed: $error");
      });

  //using async/awaits for more readable code
  processMultipleOrders();
}

/// place an order for a pizza and returns a future<int> representing the order number.
/// [pizzaType] is the type of pizza being ordered.
Future<int> placeOrder(String pizzaType) async {
  print("\nPlacing order for $pizzaType pizza...");
  try {
    //Simulates async steps in pizza preparation
    await checkIngredients(pizzaType);
    // ignore: unused_local_variable
    final prepTime = await preparePizza(pizzaType);
    await deliverPizza();

    //Generate a random  order number
    final orderNumber = Random().nextInt(90000) + 10000;
    return orderNumber;
  } catch (e) {
    print("❌Errorin order processing:\n$e");
    throw Exception("Failed to complete order: $e");
  }
}

///Checks if pizza ingredients are available.
///[pizzaType] is the type of pizza being ordered.
Future<void> checkIngredients(String pizzaType) {
  return Future.delayed(const Duration(seconds: 1), () {
    if (pizzaType == "Anchovy" && Random().nextDouble() > 0.3) {
      throw Exception("Ingredients for $pizzaType pizza are not available.");
    }
    print("Ingredients for $pizzaType pizza are available!  .");
  });
}

///prepare the pizza and returns the time taken.
///[pizzaType] is the type of pizza being prepared.
Future<int> preparePizza(String pizzaType) {
  final prepTime =
      Random().nextInt(5) +
      2; // Simulated preparation time between 2 to 7 seconds

  return Future.delayed(Duration(seconds: prepTime), () {
    print("Preparing $pizzaType pizza in $prepTime seconds...");
    return prepTime; // Simulated preparation time in seconds
  });
}

///Simulates pizza delivery (async operation)
Future<void> deliverPizza() {
  return Future.delayed(const Duration(seconds: 3), () {
    print("Pizza delivery to customer! 🚚");
  });
}

///Demonstrate handling multiple orders with async/awaits
Future<void> processMultipleOrders() async {
  print("\nProcessing multiple pizza orders...");

  try {
    //process orders concurrently
    final order1 = placeOrder("Margherita");
    final order2 = placeOrder("Anchovy"); //might fail
    final order3 = placeOrder("Pepperoni");

    //Wait for all orders to complete
    final results = await Future.wait([
      order1,
      order2,
      order3,
    ], eagerError: true);

    print("\nAll orders processed successfully!");
    print("Complete order numbers: ${results.join(", ")}");
  } catch (e) {
    print("❌some orders failed:\n$e");
    print("Other order may have completed successfully.");
  }

  //Sequential processing examples
  print("\nProcessing orders sequentially...");
  await placeOrder("Peri Peri");
  await placeOrder("Hawaiian");
  await placeOrder("BBQ Chicken");
}
