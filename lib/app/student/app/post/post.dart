import 'package:flip/app/student/app/post/data.dart';
import 'package:flip/utils/form_wrapper.dart';
import 'package:flip/app/student/app/post/apartment_description.dart';
import 'package:flip/app/student/app/post/apartment_features.dart';
import 'package:flip/app/student/app/post/environment.dart';
import 'package:flip/app/student/app/post/property_condition.dart';
import 'package:flip/app/student/app/post/move_out_details.dart';
import 'package:flip/app/student/app/post/final_steps.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class NewPostVacancy extends StatefulWidget {
  static const String route = 'post-v';
  const NewPostVacancy({super.key});

  @override
  State<NewPostVacancy> createState() => _NewPostVacancyState();
}

class _NewPostVacancyState extends State<NewPostVacancy> {
  late int _currentIndex;
  late final PageController controller;
  final formData = VacancyFormData();

  List<Widget> get _steps => [
    ApartmentDescriptionScreen(
      formData: formData,
      onPrev: _prevPage,
      onNext: _nextPage,
    ),
    ApartmentFeaturesScreen(
      formData: formData,
      onPrev: _prevPage,
      onNext: _nextPage,
    ),
    EnvironmentScreen(formData: formData, onPrev: _prevPage, onNext: _nextPage),
    PropertyConditionScreen(
      formData: formData,
      onPrev: _prevPage,
      onNext: _nextPage,
    ),
    MoveOutDetailsScreen(
      formData: formData,
      onPrev: _prevPage,
      onNext: _nextPage,
    ),
    FinalStepsScreen(formData: formData, onPrev: _prevPage, onNext: _nextPage),
  ];

  void _nextPage() {
    if (_currentIndex < _steps.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  void _prevPage() {
    if (_currentIndex != 0) {
      controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
    controller = PageController(initialPage: _currentIndex);
    controller.addListener(() {
      setState(() {
        _currentIndex = controller.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormWrapper(
      child: Scaffold(
        appBar: AppBar(title: const Text('Post a Vacancy'), centerTitle: true),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Your answers to the next few questions will help people find your listing faster.',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Step ${_currentIndex + 1} of ${_steps.length}'),
                  SmoothPageIndicator(
                    controller: controller,
                    count: _steps.length,
                    effect: WormEffect(
                      type: WormType.underground,
                      dotHeight: 5,
                      dotWidth: 16,
                      activeDotColor: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                physics: const NeverScrollableScrollPhysics(),
                controller: controller,
                itemCount: _steps.length,
                itemBuilder: (context, index) {
                  return _steps[index];
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
