import 'package:flutter/material.dart';

class Mainapp extends StatefulWidget {
  const Mainapp({super.key});

  @override
  State<Mainapp> createState() => _MainappState();
}

class _MainappState extends State<Mainapp> {
  double result = 0;
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();
  String selectedOperator = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calculator",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.black,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Result Display
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '$result',
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Horizontal Input Fields
                Row(
                  children: [
                    // First Input
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 2)),
                          ],
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: TextField(
                          controller: firstController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "First Number",
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Second Input
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 2)),
                          ],
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: TextField(
                          controller: secondController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Second Number",
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Calculator Button Grid
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  childAspectRatio: 1.2,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("/"),
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("*"),
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("-"),
                    buildButton("0"),
                    buildButton("C"),
                    buildButton("="),
                    buildButton("+"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void handleButton(String value) {
    setState(() {
      // Clear
      if (value == 'C') {
        result = 0;
        firstController.clear();
        secondController.clear();
        selectedOperator = '';
        return;
      }

      // Operator selected
      if (value == '+' || value == '-' || value == '*' || value == '/') {
        selectedOperator = value;
        return;
      }

      // Equals: compute result
      if (value == '=') {
        double a = double.tryParse(firstController.text) ?? 0;
        double b = double.tryParse(secondController.text) ?? 0;
        switch (selectedOperator) {
          case '+':
            result = a + b;
            break;
          case '-':
            result = a - b;
            break;
          case '*':
            result = a * b;
            break;
          case '/':
            result = b != 0 ? a / b : double.infinity;
            break;
          default:
            break;
        }
        selectedOperator = '';
        return;
      }

      // Numeric input (digits)
      if (RegExp(r'^[0-9\.]$').hasMatch(value)) {
        if (selectedOperator.isEmpty) {
          firstController.text = firstController.text + value;
        } else {
          secondController.text = secondController.text + value;
        }
      }
    });
  }

  Widget buildButton(String label) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isOperator(label) ? Colors.orange : Colors.grey[300],
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: () {
          handleButton(label);
        },
        child: Text(
          label,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  bool isOperator(String x) {
    return x == "+" || x == "-" || x == "*" || x == "/" || x == "=";
  }
}
