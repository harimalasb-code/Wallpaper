import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../widgets/currency_dropdown.dart';
import '../widgets/amount_textfield.dart';
import '../widgets/convert_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // API service object
  final ApiService _apiService = ApiService();

  // Controller for amount text field
  final TextEditingController _amountController =
      TextEditingController();

  // List of currencies
  final List<String> currencies = [
    'USD',
    'EUR',
    'INR',
    'GBP',
    'JPY',
    'AUD',
    'CAD',
  ];

  // Default From currency
  String fromCurrency = 'USD';

  // Default To currency
  String toCurrency = 'INR';

  // Converted result
  double? convertedAmount;

  // Loading status
  bool isLoading = false;

  // Convert currency function
  Future<void> convertCurrency() async {

    // Get amount from text field
    final amount = double.tryParse(
      _amountController.text,
    );

    // Check amount
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
        ),
      );
      return;
    }

    // Start loading
    setState(() {
      isLoading = true;
    });

    try {

      // Call API service
      final result = await _apiService.convertCurrency(
        fromCurrency,
        toCurrency,
        amount,
      );

      // Update result
      setState(() {
        convertedAmount = result;
      });

    } catch (error) {

      // Show error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error: $error',
          ),
        ),
      );

    } finally {

      // Stop loading
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            const SizedBox(height: 20),

            // From Currency
            CurrencyDropdown(
              selectedCurrency: fromCurrency,
              currencies: currencies,

              onChanged: (value) {

                if (value != null) {
                  setState(() {
                    fromCurrency = value;
                  });
                }

              },
            ),

            const SizedBox(height: 20),

            // To Currency
            CurrencyDropdown(
              selectedCurrency: toCurrency,
              currencies: currencies,

              onChanged: (value) {

                if (value != null) {
                  setState(() {
                    toCurrency = value;
                  });
                }

              },
            ),

            const SizedBox(height: 20),

            // Amount
            AmountTextField(
              controller: _amountController,
            ),

            const SizedBox(height: 25),

            // Convert Button
            ConvertButton(
              onPressed: convertCurrency,
              isLoading: isLoading,
            ),

            const SizedBox(height: 30),

            // Result
            if (convertedAmount != null)

              Card(
                elevation: 4,

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [

                      const Text(
                        'Converted Amount',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '$convertedAmount $toCurrency',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}