import 'package:flutter/material.dart';
import '../../../services/trip_service.dart';

class JoinTripScreen
    extends StatefulWidget {
  const JoinTripScreen({
    super.key,
  });

  @override
  State<JoinTripScreen>
      createState() =>
          _JoinTripScreenState();
}

class _JoinTripScreenState
    extends State<JoinTripScreen> {
  final codeController =
      TextEditingController();

  bool loading = false;

  Future<void> joinTrip() async {
    if (codeController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Masukkan kode trip'),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final result =
        await TripService().joinTrip(
      codeController.text
          .trim()
          .toUpperCase(),
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (result == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Berhasil bergabung'),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Join Trip'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller:
                  codeController,
              textCapitalization:
                  TextCapitalization
                      .characters,
              decoration:
                  const InputDecoration(
                labelText:
                    'Trip Code',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 30,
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
                        : joinTrip,
                child:
                    loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            'Join Trip',
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}