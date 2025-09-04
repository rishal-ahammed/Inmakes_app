import 'package:edu_app/screens/lead_details.dart';
import 'package:edu_app/widgets/bottom_sheets/statusselection_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

///////////////////////////////////////////////////////////////
/// 🔹 Search Leads Section
///////////////////////////////////////////////////////////////
class SearchLeadsWidget extends StatefulWidget {
  const SearchLeadsWidget({super.key});

  @override
  State<SearchLeadsWidget> createState() => _SearchLeadsWidgetState();
}

class _SearchLeadsWidgetState extends State<SearchLeadsWidget> {
  String? selectedValue;

  final List<String> items = [
    "Phone Switched Off,",
    "Don't Pickup",
    "Success",
    "Option 4",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFF6F6F6), // off-white
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // 🔎 Search bar with filter button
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
                  icon: const Icon(Icons.filter_list),
                  onPressed: _openFilter,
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

          Divider(height: 1, color: Colors.grey[300]),

          // Leads List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 6,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildLeadCardStatus(index, context);
                }
                return _buildLeadCard(index, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color.fromARGB(255, 244, 244, 244),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Filter",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "Start Date.",
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
                  filled: true,
                  fillColor: Color(0xFFF6F6F6),
                  prefixIcon: Icon(
                    Icons.calendar_month_outlined,
                    color: Colors.grey[400],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 20),
                ),
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  hintText: "End Date",
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
                  filled: true,
                  fillColor: Color(0xFFF6F6F6),
                  prefixIcon: Icon(
                    Icons.calendar_month_outlined,
                    color: Colors.grey[400],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 20),
                ),
              ),
              SizedBox(height: 15),
              //
              //
              //
              //
              //
              TextField(
                readOnly: true,
                controller: TextEditingController(text: selectedValue ?? ""),
                decoration: InputDecoration(
                  hintText: "Lead Status",
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
                  filled: true,
                  fillColor: Color(0xFFF6F6F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 18,
                  ),
                  suffixIcon: const Icon(Icons.arrow_drop_down),
                ),
                onTap: () async {
                  // Open dropdown dialog
                  final String? value = await showDialog<String>(
                    context: context,
                    builder: (BuildContext context) {
                      return SimpleDialog(
                        title: const Text("Choose status"),
                        children: items.map((e) {
                          return SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, e),
                            child: Text(e),
                          );
                        }).toList(),
                      );
                    },
                  );

                  if (value != null) {
                    setState(() {
                      selectedValue = value;
                    });
                  }
                },
              ),
              //
              //
              //
              //
              //
              //
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFF052331),
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 25,
                        ),
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF052331),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          Color(0xFF052331),
                        ),
                        padding: WidgetStateProperty.all(
                          const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 25,
                          ),
                        ),
                        shape: WidgetStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              15,
                            ), // 👈 Adjust radius here
                          ),
                        ),
                      ),
                      child: const Text(
                        "Search",
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

//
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

////////////////// Lead card With Status Box /////////////////////
Widget _buildLeadCardStatus(int index, context) {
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
        const SizedBox(height: 16),
        TextField(
          readOnly: true,
          controller: TextEditingController(),
          decoration: InputDecoration(
            hintText: "Status",
            hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
            filled: true,
            fillColor: Color(0xFFF6F6F6),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
            suffixIcon: const Icon(Icons.keyboard_arrow_down),
          ),
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => const ChangeStatusLeads(),
            );
          },
        ),
      ],
    ),
  );
}

//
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
///////////////////////////////////////////////////////