import 'package:flutter/material.dart';

class AdmissionSearchBottomSheet extends StatefulWidget {
  const AdmissionSearchBottomSheet({super.key});

  @override
  State<AdmissionSearchBottomSheet> createState() =>
      _AdmissionSearchBottomSheetState();
}

class _AdmissionSearchBottomSheetState
    extends State<AdmissionSearchBottomSheet> {
  String? selectedOption;
  String? selectedValue;

  final List<String> paymentOptions = [
    "Full Payment",
    "Partial Payment",
    "Offline Payment",
  ];

  @override
  Widget build(BuildContext context) {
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
          //
          //
          SizedBox(height: 15),
          //
          //
          Text(
            "Filter",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          //
          //
          SizedBox(height: 20),
          //
          //
          TextField(
            decoration: InputDecoration(
              hintText: "Name",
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
            ),
          ),
          //
          //
          SizedBox(height: 15),
          //
          //
          TextField(
            decoration: InputDecoration(
              hintText: "Date",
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
          //
          //
          SizedBox(height: 15),
          //
          //
          TextField(
            readOnly: true,
            controller: TextEditingController(text: selectedValue ?? ""),
            decoration: InputDecoration(
              hintText: "Product",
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
            onTap: () {},
          ),
          //
          ///Payment type Containers///
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "Payment Type",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),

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
              //
              //
              SizedBox(height: 25),
              //
              ///Buttons on bottom///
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
                  //
                  //
                  SizedBox(width: 15),
                  //
                  //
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
                        "Continue",
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
