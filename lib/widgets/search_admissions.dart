import 'package:edu_app/screens/lead_details.dart';
import 'package:edu_app/widgets/bottom_sheets/admissionfilter_bottomsheet.dart';
import 'package:edu_app/widgets/payment_tab.dart';
import 'package:edu_app/widgets/saleclosed_tab.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// ----------------------------------------------------------
/// 🔹 SEARCH WIDGET 
/// ----------------------------------------------------------
class SearchWidget extends StatefulWidget {
  final TabController controller;

  const SearchWidget({super.key, required this.controller});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {

  String? selectedValue;
    String? selectedOption;


   final List<String> paymentOptions = [
    "Full Payment",
    "Partial Payment",
    "Offline Payment",
  ];


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFF6F6F6),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // 🔹 TabBar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: TabBar(
              controller: widget.controller,
              indicator: const BoxDecoration(),
              dividerColor: Colors.transparent,
              labelColor: const Color(0xFF00C458),
              unselectedLabelColor: Colors.grey[600],
              tabs: const [
                Tab(icon: Icon(Icons.loop_rounded, size: 21)),
                Tab(icon: Icon(Icons.credit_card_rounded, size: 22)),
                Tab(icon: Icon(Icons.task_alt_rounded, size: 20)),
              ],
            ),
          ),

          Divider(height: 1, color: Colors.grey[300]),

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              // controller: searchController,
              // onChanged: (){},
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 12),
                filled: true,
                fillColor: Colors.white,
                suffixIcon: IconButton(
                  icon: Icon(Icons.filter_list, color: Colors.grey[400]),
                  onPressed: () {
                    showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const AdmissionSearchBottomSheet(),
              );
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 0,
                ),
              ),
            ),
          ),
          //
          //
          Divider(height: 1, color: Colors.grey[300]),
          // 
          // 
          const SizedBox(height: 10),
          //
          ///Tab Views for Search///
          Expanded(
            child: TabBarView(
              controller: widget.controller,
              children: const [
                FollowUpList(),
                PaymentList(),
                SaleClosedList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//
//
/// ----------------------------------------------------------
/// 🔹 FOLLOW UP LIST + CARD
/// ----------------------------------------------------------
class FollowUpList extends StatelessWidget {
  
  const FollowUpList({super.key,});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 5,
      itemBuilder: (context, index) {
        return _buildLeadCard(index, context);
      },
    );
  }
  ////////////////////////Lead Card Widget////////////////////////
  Widget _buildLeadCard(int index, context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //
          ///Top Row (Name + Arrow)///
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Jestin Varghese",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              IconButton(
              // color: Color(0xFFD4D4D4),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LeadDetailsPage(),
                  ),
                );
              },
              icon: Icon(
                FontAwesomeIcons.circleChevronRight,
                size: 23,
                color: Color(0xFFD4D4D4),
              ),
            ),
            ],
          ),
          //
          ///Text Product Name///
          Text(
            "Product name",
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          //
          //
          const SizedBox(height: 15),
          //
          ///Date + Status Labels///
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Created on 18-10-2021",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C458),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "New Lead",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          //
          //
          const SizedBox(height: 16),
          //
          ///Action Buttons Row///
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildActionButton(
                FontAwesomeIcons.whatsapp,
                const Color(0xFF158B7F),
              ),
              _buildActionButton(Icons.phone, const Color(0xFFFF891D)),
              _buildActionButton(Icons.email, const Color(0xFF3F74FA)),
            ],
          ),
        ],
      ),
    );
  }
  ////////////////////////////////////////////////////////
  //
  //
  ////////////////Reusable Action Button//////////////////
  Widget _buildActionButton(IconData icon, Color bcolor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: bcolor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
///////////////////////////////////////////////////////////