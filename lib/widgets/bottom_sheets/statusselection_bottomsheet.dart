import 'package:edu_app/widgets/bottom_sheets/successpayment_bottomsheet.dart';
import 'package:flutter/material.dart';

class ChangeStatusLeads extends StatelessWidget {
  const ChangeStatusLeads({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              height: 4,
              width: 40,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Title
          const Center(
            child: Text(
              "Choose Status",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 30),
          //
          //
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Phone Switched Off",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          //
          //
          Divider(height: 1, color: Colors.grey[300]),
          //
          //
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15, top: 15),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Didn't Pickup",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          //
          //
          Divider(height: 1, color: Colors.grey[300]),
          //
          //
          InkWell(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const ChangeStatusBottomSheet(),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15, top: 15),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Success",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          //
          //
          Divider(height: 1, color: Colors.grey[300]),
          //
          //
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15, top: 15),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Option 4",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
