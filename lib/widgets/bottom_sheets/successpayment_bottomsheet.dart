import 'package:flutter/material.dart';

class ChangeStatusBottomSheet extends StatefulWidget {
  const ChangeStatusBottomSheet({super.key});

  @override
  State<ChangeStatusBottomSheet> createState() =>
      _ChangeStatusBottomSheetState();
}

class _ChangeStatusBottomSheetState extends State<ChangeStatusBottomSheet> {
  String? selectedOption;
  String? selectedStatus;

  final List<String> paymentOptions = [
    "Full Payment",
    "Partial Payment",
    "Offline Payment",
  ];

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
              "Change Status",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // Dropdown (Product)
          DropdownButtonFormField<String>(
            value: selectedStatus,

            hint: const Text(
              "Change Lead Status",
              style: TextStyle(fontSize: 13),
            ),

            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFF6F6F6),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 18,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.transparent),
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: "Phone Switched Off",
                child: Text("Phone Switched Off"),
              ),
              DropdownMenuItem(value: "Interested", child: Text("Interested")),
              DropdownMenuItem(
                value: "Not Interested",
                child: Text("Not Interested"),
              ),
              DropdownMenuItem(
                value: "Payment Pending",
                child: Text("Payment Pending"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                selectedStatus = value;
              });
            },
          ),

          const SizedBox(height: 20),

          // Payment Options
          ...paymentOptions.map((option) {
            bool isSelected = selectedOption == option;
            return GestureDetector(
              onTap: () {
                setState(() => selectedOption = option);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF00C458)
                        : Color(0xFFF6F6F6),
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF00C458)
                            : Color(0xFFDFDFDF),                    

                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF00C458)
                              : Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 16,
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      option,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          // Warning for Partial Payment
          if (selectedOption == "Partial Payment") ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.error_outline, color: Colors.orange, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Partial Payment\nThe remaining payment must be paid in 3 days. "
                    "Failure in fulfilling the payment will result in a fine of ₹100/day.",
                    style: TextStyle(color: Colors.orange, fontSize: 13),
                  ),
                ),
              ],
            ),
          ] else if (selectedOption == "Offline Payment") ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.info_outline, color: Colors.orange, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Offline Payment\nPayments that are made offline won’t be approved until accounts verify them.",
                    style: TextStyle(color: Colors.orange, fontSize: 13),
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 25),

          // Bottom Buttons
           Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
                        "Cancel",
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
                      onPressed: () {
                        
                      },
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
                        "Continue",
                        style: TextStyle(fontSize: 15, color: Colors.white),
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
