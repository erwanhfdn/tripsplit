import 'package:flutter/material.dart';
import '../../../services/trip_service.dart';

class CreateTripScreen extends StatefulWidget {
  const CreateTripScreen({
    super.key,
  });

  @override
  State<CreateTripScreen> createState() =>
      _CreateTripScreenState();
}

class _CreateTripScreenState
    extends State<CreateTripScreen> {
  final tripName =
      TextEditingController();

  final destination =
      TextEditingController();

  final budget =
      TextEditingController();

  DateTime? startDate;
  DateTime? endDate;

  bool loading = false;

  String currency = 'IDR';

  Future<void> saveTrip() async {
    if (tripName.text.isEmpty ||
        destination.text.isEmpty ||
        budget.text.isEmpty ||
        startDate == null ||
        endDate == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Lengkapi semua data.',
          ),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await TripService().createTrip(
        tripName:
            tripName.text.trim(),
        destination:
            destination.text.trim(),
        budget: double.parse(
          budget.text,
        ),
        baseCurrency: currency,
        startDate: startDate!,
        endDate: endDate!,
      );

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> pickStart() async {
    final picked =
        await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        startDate = picked;
      });
    }
  }

  Future<void> pickEnd() async {
    final picked =
        await showDatePicker(
      context: context,
      initialDate:
          startDate ?? DateTime.now(),
      firstDate:
          startDate ?? DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        endDate = picked;
      });
    }
  }

  @override
  void dispose() {
    tripName.dispose();
    destination.dispose();
    budget.dispose();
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
          'Create Trip',
          style: TextStyle(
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
              controller: tripName,
              decoration:
                  InputDecoration(
                labelText:
                    'Trip Name',
                prefixIcon:
                    const Icon(
                  Icons.luggage,
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          15),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller:
                  destination,
              decoration:
                  InputDecoration(
                labelText:
                    'Destination',
                prefixIcon:
                    const Icon(
                  Icons.location_on,
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          15),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(
              controller: budget,
              keyboardType:
                  TextInputType.number,
              decoration:
                  InputDecoration(
                labelText:
                    'Budget',
                prefixIcon:
                    const Icon(
                  Icons.payments,
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          15),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            DropdownButtonFormField(
              value: currency,
              items: const [
                DropdownMenuItem(
                  value: 'IDR',
                  child: Text(
                    'IDR',
                  ),
                ),
                DropdownMenuItem(
                  value: 'USD',
                  child: Text(
                    'USD',
                  ),
                ),
                DropdownMenuItem(
                  value: 'EUR',
                  child: Text(
                    'EUR',
                  ),
                ),
              ],
              decoration:
                  InputDecoration(
                labelText:
                    'Base Currency',
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          15),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  currency =
                      value!;
                });
              },
            ),

            const SizedBox(
              height: 20,
            ),

            ListTile(
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                        15),
                side: BorderSide(
                  color:
                      Colors.grey.shade400,
                ),
              ),
              title: Text(
                startDate == null
                    ? 'Start Date'
                    : '${startDate!.day}/${startDate!.month}/${startDate!.year}',
              ),
              trailing: const Icon(
                Icons.calendar_month,
              ),
              onTap: pickStart,
            ),

            const SizedBox(
              height: 15,
            ),

            ListTile(
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                        15),
                side: BorderSide(
                  color:
                      Colors.grey.shade400,
                ),
              ),
              title: Text(
                endDate == null
                    ? 'End Date'
                    : '${endDate!.day}/${endDate!.month}/${endDate!.year}',
              ),
              trailing: const Icon(
                Icons.calendar_month,
              ),
              onTap: pickEnd,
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
                        : saveTrip,
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(
                          0xffFF6B35),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                                15),
                  ),
                ),
                child:
                    loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            'Create Trip',
                            style:
                                TextStyle(
                              color:
                                  Colors.white,
                              fontSize:
                                  18,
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