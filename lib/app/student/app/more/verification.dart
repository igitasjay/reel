import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class SubmitIDScreen extends StatefulWidget {
  static const String route = '/submit-id';
  const SubmitIDScreen({super.key});

  @override
  SubmitIDScreenState createState() => SubmitIDScreenState();
}

class SubmitIDScreenState extends State<SubmitIDScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Get Verified"),
            SizedBox(width: 8),
            Icon(IconsaxPlusBold.verify, color: Colors.blueAccent),
          ],
        ),
        actions: [SizedBox(width: 50)],
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Enter your National Identity Number (NIN)"),
                      SizedBox(height: 8),
                      TextField(
                        controller: _controller,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 12,
                          ),
                          hintText: 'Your NIN is 11-digit long',
                          hintMaxLines: 5,
                          hintFadeDuration: Duration(seconds: 1),
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixStyle: TextStyle(color: Colors.black),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            borderSide: BorderSide(
                              color: Colors.grey,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(IconsaxPlusLinear.information, size: 14),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              "We use your NIN to ensure security and that your account belongs to you. Flip securely encrypts all personal details provided during verification. We do not have access to or share this information.",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              FilledButton(onPressed: () {}, child: Text("Verify NIN")),
              SizedBox(height: 10),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text("Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
