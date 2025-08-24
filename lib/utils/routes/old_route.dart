import '../exports.util.dart';

mixin class RouteTo {
  static const String intro = '/intro';
  static const String index = '/index';
  static const String agencyPlatform = '/agency';
  static const String studentPlatorm = '/';
  static const String otp = '/otp';
  static const String agencyOTP = '/agency-otp';
  static const String accountType = '/account-type';
  static const String loginStudent = '/login-student';
  static const String loginAgency = '/login-agency';
  static const String registerStudent = '/register-student';
  static const String registerAgency = '/register-agency';
  static const String inbox = '/inbox';
  static const String agencyInbox = '/agency-inbox';
  static const String agencyDetail = '/agency-detail';
  static const String detail = '/detail';
  static const String find = '/find';
  static const String searchResults = '/search-results';
  static const String agencyPostVacancy = '/agency-post-vacancy';
  static const String studentPostVacancy = '/student-post-vacancy';
  static const String shareSpace = '/share-space';
  static const String search = '/share';
  static const String requestFeature = '/request-feature';
  static const String receipt = '/receipt';
  static const String verification = '/verification';
  static const String error = '/error';
}

Route<dynamic> _buildPageRoute(Widget screen, RouteSettings? settings) {
  return CupertinoPageRoute(settings: settings, builder: (context) => screen);
}

mixin class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case RouteTo.agencyPlatform:
      // return _buildPageRoute(const AgencyPlatform(), settings);
      case RouteTo.studentPlatorm:
        return _buildPageRoute(const StudentPlatform(), settings);
      case RouteTo.registerStudent:
        return _buildPageRoute(const RegisterStudentScreen(), settings);
      case RouteTo.loginStudent:
        return _buildPageRoute(const LoginStudentScreen(), settings);
      case RouteTo.otp:
        return _buildPageRoute(const OTPScreen(), settings);
      case RouteTo.find:
        return _buildPageRoute(const FindViewScreen(), settings);
      case RouteTo.shareSpace:
        return _buildPageRoute(const ShareSpaceScreen(), settings);
      // case RouteTo.agencyPostVacancy:
      //   return _buildPageRoute(const AgencyPostVacancyScreen(), settings);
      case RouteTo.studentPostVacancy:
        return _buildPageRoute(const PostVacancyScreen(), settings);
      case RouteTo.searchResults:
        return _buildPageRoute(const SearchResultsScreen(), settings);
      case RouteTo.requestFeature:
        return _buildPageRoute(const RequestFeatureScreen(), settings);
      case RouteTo.receipt:
        return _buildPageRoute(const ReceiptScreen(), settings);
      case RouteTo.verification:
        return _buildPageRoute(const SubmitIDScreen(), settings);
      case RouteTo.error:
        return _buildPageRoute(const ErrorScreen(), settings);

      default:
        return _buildPageRoute(StudentPlatform(), settings);
    }
  }
}
