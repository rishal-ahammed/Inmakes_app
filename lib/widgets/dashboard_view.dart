import 'package:flutter/material.dart';

class DashboardContent extends StatefulWidget {
  const DashboardContent({super.key});

  @override
  State<DashboardContent> createState() => _DashboardContentState();
}

class _DashboardContentState extends State<DashboardContent> {
  bool isNewLeadsOn = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Color(0xFFF6F6F6),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // New Leads Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "New Leads",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: isNewLeadsOn,
                    activeColor: Colors.white,
                    activeTrackColor: Color(0xFF00C458),
                    inactiveTrackColor: Colors.white,
                    inactiveThumbColor: Colors.grey[400],
                    onChanged: (val) {
                      setState(() {
                        isNewLeadsOn = val;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Stats Cards
            _buildStatsCards(),

            const SizedBox(height: 20),

            // Performance chart placeholder
            _buildChartCard1("Performance", "90%"),

            const SizedBox(height: 20),

            // This month chart placeholder
            _buildChartCard2("This month", "₹36,000", "Mar"),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- Helper widgets (keep them private here) ---
  Widget _buildStatsCards() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(31, 60, 60, 60),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildBigStatCard(
                  Icons.trending_up,
                  "Sales closed today",
                  "14",
                  const Color(0xFF00C458),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildBigStatCard(
                  Icons.trending_down,
                  "Cold leads",
                  "2",
                  const Color(0xFFFFA928),
                ),
              ),
            ],
          ),
          const SizedBox(height: 23),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStat(
                Icons.link,
                "Payment links",
                "14",
                const Color(0xFFEB71FF),
              ),
              _buildStat(
                Icons.payments,
                "Partial Payment",
                "4",
                const Color(0xFFFF8989),
              ),
            ],
          ),
          const SizedBox(height: 23),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStat(
                Icons.star,
                "Expected sale",
                "₹1,10,000",
                const Color(0xFF00C458),
              ),
              _buildStat(
                Icons.arrow_forward,
                "Actual Sale",
                "₹80,000",
                const Color(0xFF5EBBFF),
              ),
            ],
          ),
          const SizedBox(height: 23),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStat(
                Icons.flag,
                "Pending target",
                "₹1,10,000",
                const Color(0xFFFA8700),
              ),
              _buildStat(
                Icons.percent,
                "Performance",
                "90%",
                const Color(0xFFFFC700),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBigStatCard(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(IconData icon, String title, String value, Color color) {
    return SizedBox(
      width: 150,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard1(String title, String value) {
    return Container(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
        image: const DecorationImage(
          image: AssetImage("assets/images/perfomance_img.png"),
          fit: BoxFit.fill, // covers full background
          // opacity: 0.1,      // 👈 keep text visible
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 16),
          Center(
            child: Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard2(String title, String value, String month) {
    return Container(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
        image: const DecorationImage(
          image: AssetImage("assets/images/perfomance_img.png"),
          fit: BoxFit.cover, // covers full background
          // opacity: 0.1,      // 👈 keep text visible
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: const TextStyle(fontSize: 15)),
              const Icon(Icons.keyboard_arrow_down, color: Colors.black45),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
