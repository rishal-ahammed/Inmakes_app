import 'package:edu_app/screens/create_lead.dart';
import 'package:edu_app/screens/lead_details.dart';
import 'package:edu_app/widgets/search_leads.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LeadsPage extends StatefulWidget {
  const LeadsPage({super.key});

  @override
  State<LeadsPage> createState() => _LeadsPageState();
}

class _LeadsPageState extends State<LeadsPage> {
  bool showSearch = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(padding: EdgeInsets.all(16.0)),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white, // Outer white
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    // 🔹 Top Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(width: 90), // for spacing left
                          const Text(
                            "Leads",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.search,
                                  size: 26,
                                  color: showSearch
                                      ? const Color(0xFF00C458)
                                      : Colors.black,
                                ),
                                onPressed: () {
                                  setState(() {
                                    showSearch = !showSearch;
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 28),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const CreateLeadPage(),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // 🔹 Toggle between List & Search
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF6F6F6), // off-white
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        child: showSearch
                            ? const SearchLeadsWidget()
                            : const LeadsListWidget(),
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

///////////////////////////////////////////////////////////////
/// 🔹 Default Leads List
///////////////////////////////////////////////////////////////
class LeadsListWidget extends StatelessWidget {
  const LeadsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6, // sample count
      itemBuilder: (context, index) {
        return _buildLeadCard(index, context);
      },
    );
  }
}

//
////////////////////////// Lead card ///////////////////////////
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
        // Top Row: Name + Arrow
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Jestin Varghese",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
        const SizedBox(height: 8),

        // Date + Status + Social Icon
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "Created on 18-10-2021",
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xFF00C458),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "New Lead",
                style: TextStyle(fontSize: 11, color: Colors.white),
              ),
            ),
            const SizedBox(width: 8),
            Image.asset("assets/images/facebook_icon.png"),
          ],
        ),
        const SizedBox(height: 16),

        // Action Buttons Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildActionButton(FontAwesomeIcons.whatsapp, Color(0xFF158B7F)),
            SizedBox(width: 6),
            _buildActionButton(Icons.phone, Color(0xFFFF891D)),
            SizedBox(width: 6),
            _buildActionButton(Icons.email, Color(0xFF3F74FA)),
          ],
        ),
      ],
    ),
  );
}

//
//////////////////// Action Button //////////////////////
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

/////////////////////////////////////////////////////////
