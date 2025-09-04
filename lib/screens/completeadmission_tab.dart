import 'package:flutter/material.dart';

class CompleteAdmissionPage extends StatefulWidget {
  const CompleteAdmissionPage({super.key});

  @override
  State<CompleteAdmissionPage> createState() => _CompleteAdmissionPageState();
}

class _CompleteAdmissionPageState extends State<CompleteAdmissionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true, // 👈 Adjust when keyboard opens
      body: SafeArea(
        child: Column(
          children: [
            /// Padding for black space
            const Padding(padding: EdgeInsets.all(16.0)),

            /// Outer White Container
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
                    /// Scrollable content
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 16,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              /// Back + Title
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.keyboard_backspace,
                                      size: 28,
                                      color: Colors.black,
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                  const Text(
                                    "Markus",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 40),
                                ],
                              ),

                              const SizedBox(height: 40),

                              /// Text Fields
                              _buildTextField("Address Line 1"),
                              const SizedBox(height: 15),
                              _buildTextField("Address Line 2"),
                              const SizedBox(height: 15),
                              _buildTextField("Address Line 3"),
                              const SizedBox(height: 15),
                              _buildTextField("Pincode"),
                              const SizedBox(height: 30),

                              const Divider(
                                  thickness: 2, color: Color(0xFFF6F6F6)),

                              const SizedBox(height: 30),

                              _buildTextField("Alternate Phone Number"),
                              const SizedBox(height: 15),

                              /// Read-only field with dropdown icon
                              TextField(
                                readOnly: true,
                                controller: TextEditingController(),
                                decoration: InputDecoration(
                                  hintText: "Batch",
                                  hintStyle: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 15,
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFFF6F6F6),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF00C458),
                                      width: 2.5,
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 23,
                                    horizontal: 18,
                                  ),
                                  suffixIcon:
                                      const Icon(Icons.keyboard_arrow_down),
                                ),
                                onTap: () {
                                  // Open dropdown or dialog
                                },
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// Fixed Button at Bottom
                    Padding(
                      padding: const EdgeInsets.fromLTRB(25, 0, 25, 25),
                      child: Row(
                        children: [
                          _buildActionButton(
                              "Submit", const Color(0xFF052331)),
                        ],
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

  ////////////////// Reusable TextField //////////////////
  Widget _buildTextField(String label) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.grey[500],
          fontSize: 15,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        filled: true,
        fillColor: const Color(0xFFF6F6F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF00C458),
            width: 2.5,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 23, horizontal: 18),
      ),
    );
  }
}

/////////////////// Reusable Action Button //////////////////
Widget _buildActionButton(
  String text,
  Color bcolor,
) {
  return Expanded(
    child: ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(bcolor),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 17, color: Colors.white),
      ),
    ),
  );
}
