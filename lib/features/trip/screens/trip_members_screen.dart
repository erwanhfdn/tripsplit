import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TripMembersScreen extends StatefulWidget {
  final String tripId;

  const TripMembersScreen({
    super.key,
    required this.tripId,
  });

  @override
  State<TripMembersScreen> createState() =>
      _TripMembersScreenState();
}

class _TripMembersScreenState
    extends State<TripMembersScreen> {
  final codeController =
      TextEditingController();

  bool loading = false;

  Future<void> addMember() async {
    if (codeController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final userQuery =
          await FirebaseFirestore.instance
              .collection('users')
              .where(
                'email',
                isEqualTo:
                    codeController.text.trim(),
              )
              .get();

      if (userQuery.docs.isEmpty) {
        if (!mounted) return;

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              'User tidak ditemukan',
            ),
          ),
        );

        setState(() {
          loading = false;
        });

        return;
      }

      final user =
          userQuery.docs.first;

      await FirebaseFirestore.instance
          .collection('trips')
          .doc(widget.tripId)
          .update({
        'members':
            FieldValue.arrayUnion(
          [user['uid']],
        ),
      });

      if (!mounted) return;

      codeController.clear();

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Member berhasil ditambahkan',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        title: const Text(
          "Trip Members",
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller:
                  codeController,
              decoration:
                  InputDecoration(
                hintText:
                    'Masukkan Email Member',
                filled: true,
                fillColor:
                    Colors.white,
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          15),
                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
              height: 15,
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
                        : addMember,
                style:
                    ElevatedButton
                        .styleFrom(
                  backgroundColor:
                      const Color(
                          0xffFF6B35),
                ),
                child:
                    loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            "Add Member",
                            style:
                                TextStyle(
                              color:
                                  Colors.white,
                            ),
                          ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            Expanded(
              child:
                  StreamBuilder<
                      DocumentSnapshot>(
                stream:
                    FirebaseFirestore
                        .instance
                        .collection(
                            'trips')
                        .doc(widget
                            .tripId)
                        .snapshots(),
                builder:
                    (context,
                        snapshot) {
                  if (!snapshot
                          .hasData ||
                      !snapshot
                          .data!
                          .exists) {
                    return const SizedBox();
                  }

                  final trip =
                      snapshot.data!;

                  final members =
                      List<String>.from(
                    trip['members'],
                  );

                  return ListView.builder(
                    itemCount:
                        members.length,
                    itemBuilder:
                        (context,
                            index) {
                      return Card(
                        child:
                            ListTile(
                          leading:
                              CircleAvatar(
                            backgroundColor:
                                const Color(
                              0xffFF6B35,
                            ),
                            child:
                                Text(
                              '${index + 1}',
                              style:
                                  const TextStyle(
                                color:
                                    Colors.white,
                              ),
                            ),
                          ),
                          title:
                              Text(
                            members[
                                index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}