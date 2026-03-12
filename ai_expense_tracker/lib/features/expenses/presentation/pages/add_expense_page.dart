import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:io';

import '../../domain/entities/expense.dart';
import '../bloc/expense_bloc.dart';
import 'package:ai_expense_tracker/features/expenses/data/datasource/ai_datasource.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {

  final _formKey = GlobalKey<FormState>();

  final storeController = TextEditingController();
  final amountController = TextEditingController();

  final ai = AiDataSource();

  String category = "Other";

  Future<void> scanReceipt() async {

    final picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (image == null) return;

    final inputImage = InputImage.fromFile(File(image.path));

    final textRecognizer = TextRecognizer();

    final RecognizedText recognizedText =
        await textRecognizer.processImage(inputImage);

    String text = recognizedText.text;

    /// ใส่ชื่อร้าน
    storeController.text = text.split('\n').first;

    /// เรียก AI วิเคราะห์หมวดหมู่
    category = await ai.categorizeExpense(text);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("AI Category: $category")),
    );
  }

  void saveExpense() {

    if (_formKey.currentState!.validate()) {

      final expense = Expense(
        store: storeController.text,
        amount: double.parse(amountController.text),
        category: category,
        date: DateTime.now(),
      );

      context.read<ExpenseBloc>().addExpense(expense);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              /// Store Name
              TextFormField(
                controller: storeController,
                decoration: const InputDecoration(
                  labelText: "Store Name",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter store name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              /// Amount
              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter amount";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// Scan Receipt
              ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                onPressed: scanReceipt,
                label: const Text("Scan Receipt"),
              ),

              const SizedBox(height: 10),

              /// Save
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                onPressed: saveExpense,
                label: const Text("Save Expense"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}