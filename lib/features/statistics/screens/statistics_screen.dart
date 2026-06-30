import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({
    super.key,
  });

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
          'Statistics',
          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collectionGroup('expenses')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final expenses =
              snapshot.data!.docs;

          double totalExpense = 0;

          double food = 0;
          double transport = 0;
          double hotel = 0;
          double ticket = 0;
          double shopping = 0;
          double other = 0;

          for (var doc in expenses) {
            final data =
                doc.data()
                    as Map<String, dynamic>;

            final amount =
                (data['amount']
                        as num)
                    .toDouble();

            totalExpense += amount;

            final category =
                data['category'] ??
                    'Other';

            switch (category) {
              case 'Food':
                food += amount;
                break;

              case 'Transport':
                transport += amount;
                break;

              case 'Hotel':
                hotel += amount;
                break;

              case 'Ticket':
                ticket += amount;
                break;

              case 'Shopping':
                shopping += amount;
                break;

              default:
                other += amount;
            }
          }

          return SingleChildScrollView(
            padding:
                const EdgeInsets.all(
                    20),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Container(
                  width:
                      double.infinity,
                  padding:
                      const EdgeInsets
                          .all(25),
                  decoration:
                      BoxDecoration(
                    color:
                        const Color(
                      0xffFF6B35,
                    ),
                    borderRadius:
                        BorderRadius
                            .circular(
                                25),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Total Expense',
                        style:
                            TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Rp ${totalExpense.toStringAsFixed(0)}',
                        style:
                            const TextStyle(
                          color:
                              Colors
                                  .white,
                          fontSize:
                              30,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                const Text(
                  'Expense Categories',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                SizedBox(
                  height: 250,
                  child: PieChart(
                    PieChartData(
                      sections: [
                        _section(
                          food,
                          Colors.orange,
                          'Food',
                        ),
                        _section(
                          transport,
                          Colors.blue,
                          'Transport',
                        ),
                        _section(
                          hotel,
                          Colors.green,
                          'Hotel',
                        ),
                        _section(
                          ticket,
                          Colors.red,
                          'Ticket',
                        ),
                        _section(
                          shopping,
                          Colors.purple,
                          'Shopping',
                        ),
                        _section(
                          other,
                          Colors.grey,
                          'Other',
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                _categoryCard(
                  'Food',
                  food,
                ),
                _categoryCard(
                  'Transport',
                  transport,
                ),
                _categoryCard(
                  'Hotel',
                  hotel,
                ),
                _categoryCard(
                  'Ticket',
                  ticket,
                ),
                _categoryCard(
                  'Shopping',
                  shopping,
                ),
                _categoryCard(
                  'Other',
                  other,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  PieChartSectionData _section(
    double value,
    Color color,
    String title,
  ) {
    return PieChartSectionData(
      color: color,
      value: value == 0 ? 1 : value,
      title: title,
      radius: 70,
      titleStyle:
          const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight:
            FontWeight.bold,
      ),
    );
  }

  Widget _categoryCard(
    String title,
    double value,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 15),
      padding:
          const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
                20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Text(
            'Rp ${value.toStringAsFixed(0)}',
            style:
                const TextStyle(
              color:
                  Color(0xffFF6B35),
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}