import 'package:flip/utils/widgets/buttons/open_gallery.dart';
import 'package:flip/utils/widgets/containers/drops.dart';
import 'package:flutter/material.dart';

class RequestFeatureScreen extends StatefulWidget {
  static const String route = '/request-feature';
  const RequestFeatureScreen({super.key});

  @override
  State<RequestFeatureScreen> createState() => _RequestFeatureScreenState();
}

class _RequestFeatureScreenState extends State<RequestFeatureScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Request Feature')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20).copyWith(top: 0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('How can we make Flip better?'),
                      SizedBox(height: 10),
                      TextField(
                        maxLines: 5,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 12,
                          ),
                          hintText: 'What would you love to see on Flip?',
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
                      OpenGalleryWidget(),
                    ],
                  ),
                ),
              ),
              Spacer(),
              FilledButton(
                onPressed: () {
                  Drops.show(context, title: 'Request submitted');
                  Navigator.pop(context);
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
