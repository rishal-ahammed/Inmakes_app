import 'package:flutter/material.dart';

/// ----------------------------------------------------------
/// 🔹 FOLLOW UP LIST + CARD (Expandable)
/// ----------------------------------------------------------
class SaleClosedList extends StatelessWidget {
  const SaleClosedList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 2,
      itemBuilder: (context, index) {
        return ExpandableLeadCard(index: index);
      },
    );
  }
}

/// ----------------------------------------------------------
/// 🔹 Expandable Lead Card
/// ----------------------------------------------------------
class ExpandableLeadCard extends StatefulWidget {
  final int index;
  const ExpandableLeadCard({super.key, required this.index});

  @override
  State<ExpandableLeadCard> createState() => _ExpandableLeadCardState();
}

class _ExpandableLeadCardState extends State<ExpandableLeadCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //
          /// 🔹 Top Row (Name + Arrow)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Jestin Varghese",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  Text(
            "Product name",
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
                ],
              ),
              IconButton(
                icon: Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: const Color(0xFFD4D4D4),
                  size: 22,
                ),
                onPressed: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
              ),
            ],
          ),

          /// 🔹 Always visible product name
          

          /// 🔹 Expanded content
          if (_isExpanded) ...[
            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Email",
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const Text(
                      "@gmail.com",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Phone number",
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const Text(
                      "+91 987654321",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            //
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Batch",
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const Text(
                      "2021-2022",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Alt. Phone number",
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const Text(
                      "+91 987654321",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            //
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Address",
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const Text(
                      "House No 321, Street, Town, 06789",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
            
          ],
          SizedBox(height: 15),
          Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    "Created on 18-10-2021",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
