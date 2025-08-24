// import '../../mvp/core/models/conversations.model.dart';
// import 'exports.service.dart';

// class ConversationsService with ChangeNotifier {
//   final ApiService _apiService;
//   final LocalStorageHelper _storage;
//   bool _loading = false;
//   String? _error;
//   final ValueNotifier<ConversationsData?> _conversations = ValueNotifier(null);

//   ConversationsService(this._apiService, this._storage) {
//     _initialize();
//   }

//   bool get loading => _loading;
//   String? get error => _error;
//   ValueNotifier<ConversationsData?> get conversations => _conversations;

//   Future<void> _initialize() async {
//     await _loadCachedConversations();
//     _fetchConversationsBackground();
//   }

//   Future<void> _loadCachedConversations() async {
//     final cached = await _storage.getConversations();
//     if (cached != null) {
//       _conversations.value = cached;
//       notifyListeners();
//     }
//   }

//   Future<bool> _fetchConversationsBackground() async {
//     try {
//       final response = await _apiService.get(
//         endpoint: EndpointsHelper.conversations,
//       );
//       ConversationsData data = ConversationsData.fromJson(response);
//       _conversations.value = data;
//       await _storage.saveConversations(data);
//       notifyListeners();
//       return true;
//     } catch (e) {
//       _error = e.toString();
//       notifyListeners();
//       return false;
//     }
//   }

//   Future<bool> fetchConversations() async {
//     _loading = true;
//     _error = null;
//     notifyListeners();
//     try {
//       final response = await _apiService.get(
//         endpoint: EndpointsHelper.conversations,
//       );
//       ConversationsData data = ConversationsData.fromJson(response);
//       _conversations.value = data;
//       await _storage.saveConversations(data);
//       _loading = false;
//       notifyListeners();
//       return true;
//     } catch (e) {
//       _error = e.toString();
//       _loading = false;
//       notifyListeners();
//       return false;
//     }
//   }

//   Future<bool> refresh() async {
//     return await fetchConversations();
//   }

//   @override
//   void dispose() {
//     _conversations.dispose();
//     super.dispose();
//   }
// }
