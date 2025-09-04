import 'package:edu_app/widgets/payment_tab.dart';
import 'package:edu_app/widgets/saleclosed_tab.dart';
import 'package:edu_app/widgets/search_admissions.dart';
import 'package:flutter/material.dart';

/// 🔹 Main Page (Follow Up + Search toggle)
class FollowUpPage extends StatefulWidget {
  const FollowUpPage({super.key});

  @override
  State<FollowUpPage> createState() => _FollowUpPageState();
}

class _FollowUpPageState extends State<FollowUpPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool showSearch = false;
  String _pageTitle = "Follow Up"; // 👈 dynamic title

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // 👇 Listen for tab changes
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return; // ignore animation
      setState(() {
        switch (_tabController.index) {
          case 0:
            _pageTitle = "Follow Up";
            break;
          case 1:
            _pageTitle = "Payment Completed";
            break;
          case 2:
            _pageTitle = "Sale Closed";
            break;
        }
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
                  color: Colors.white,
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
                          const SizedBox(width: 50),
                          Text(
                            _pageTitle, // 👈 dynamic title here
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
                        ],
                      ),
                    ),

                    // 🔹 Switch Section
                    Expanded(
                      child: showSearch
                          ? SearchWidget(controller: _tabController)
                          : FollowUpTabs(tabController: _tabController),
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

/// ----------------------------------------------------------
/// 🔹 FOLLOW UP TAB SECTION
/// ----------------------------------------------------------
class FollowUpTabs extends StatelessWidget {
  final TabController tabController;
  const FollowUpTabs({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFF6F6F6), // Off-white background
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          //
          ///TabBar///
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: TabBar(
              controller: tabController,
              indicator: const BoxDecoration(), // Remove underline indicator
              dividerColor: Colors.transparent,
              labelColor: const Color(0xFF00C458), // Active color
              unselectedLabelColor: Colors.grey[600],
              tabs: const [
                Tab(icon: Icon(Icons.loop_rounded, size: 21)),
                Tab(icon: Icon(Icons.credit_card_rounded, size: 22)),
                Tab(icon: Icon(Icons.task_alt_rounded, size: 20)),
              ],
            ),
          ),
          //
          //
          Divider(height: 1, color: Colors.grey[300]),
          //
          //
          const SizedBox(height: 10),
          //
          // 🔹 TabBar Views
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: const [FollowUpList(), PaymentList(), SaleClosedList()],
            ),
          ),
        ],
      ),
    );
  }
}
