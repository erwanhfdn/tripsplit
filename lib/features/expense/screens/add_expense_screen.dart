import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../services/expense_service.dart';

class AddExpenseScreen extends StatefulWidget {
  final String tripId;

  const AddExpenseScreen({
    super.key,
    required this.tripId,
  });

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {
  final title =
      TextEditingController();

  final amount =
      TextEditingController();

  bool loading = false;

  String selectedCategory = 'Food';

  List<String> participants = [];

  final List<String> categories = [
    'Food',
    'Transport',
    'Hotel',
    'Ticket',
    'Shopping',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    loadMembers();
  }

  Future<void> loadMembers() async {
    try {
      final trip =
          await FirebaseFirestore.instance
              .collection('trips')
              .doc(widget.tripId)
              .get();

      if (!trip.exists) return;

      final data =
          trip.data()!;

      setState(() {
        participants =
            List<String>.from(
          data['members'] ?? [],
        );
      });
    } catch (e) {
      debugPrint(
        'Load members error: $e',
      );
    }
  }

  Future<void> save() async {
    FocusScope.of(context).unfocus();

    if (title.text.trim().isEmpty ||
        amount.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Lengkapi data'),
        ),
      );
      return;
    }

    final expenseAmount =
        double.tryParse(
      amount.text.trim(),
    );

    if (expenseAmount == null ||
        expenseAmount <= 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text(
            'Nominal tidak valid',
          ),
        ),
      );
      return;
    }

    if (participants.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Tidak ada member dalam trip',
          ),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await ExpenseService().addExpense(
        tripId: widget.tripId,
        title: title.text.trim(),
        amount: expenseAmount,
        category: selectedCategory,
        participants: participants,
      );

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(e.toString()),
        ),
      );
    }

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    title.dispose();
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
        title: const Text(
          'Add Expense',
          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration:
                  InputDecoration(
                labelText:
                    'Expense Title',
                filled: true,
                fillColor:
                    Colors.white,
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller: amount,
              keyboardType:
                  TextInputType.number,
              decoration:
                  InputDecoration(
                labelText:
                    'Amount',
                prefixText:
                    'Rp ',
                filled: true,
                fillColor:
                    Colors.white,
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Container(
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 15,
              ),
              decoration:
                  BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        18),
              ),
              child:
                  DropdownButtonHideUnderline(
                child:
                    DropdownButton<String>(
                  value:
                      selectedCategory,
                  isExpanded: true,
                  items:
                      categories.map(
                    (e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    },
                  ).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory =
                          value!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Container(
              width:
                  double.infinity,
              padding:
                  const EdgeInsets.all(
                      15),
              decoration:
                  BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        18),
              ),
              child: Text(
                'Split to ${participants.length} member(s)',
                style:
                    const TextStyle(
                  fontWeight:
                      FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(
              height: 35,
            ),

            SizedBox(
              width:
                  double.infinity,
              height: 55,
              child:
                  ElevatedButton(
                onPressed:
                    loading
                        ? null
                        : save,
                style:
                    ElevatedButton
                        .styleFrom(
                  backgroundColor:
                      const Color(
                    0xffFF6B35,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                            18),
                  ),
                ),
                child:
                    loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            'Save Expense',
                            style:
                                TextStyle(
                              color:
                                  Colors.white,
                              fontSize:
                                  16,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}