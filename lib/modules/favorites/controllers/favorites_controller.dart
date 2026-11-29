import 'dart:convert';

import 'package:get/get.dart';
import 'package:lms/core/network/api_endpoints.dart';
import 'package:lms/core/network/api_services.dart';
import 'package:lms/modules/favorites/models/favorite_model.dart';

import '../../home/controllers/home_controller.dart';

class FavoritesController extends GetxController {
  final ApiServices _apiServices = ApiServices();

  final RxList<FavoriteModel> favoritesList = <FavoriteModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isUpdating = false.obs;
  final RxString errorMessage = ''.obs;

  Worker? _favoriteIdsWorker;

  @override
  void onInit() {
    super.onInit();

    fetchFavorites();
    _listenToHomeFavorites();
  }

  // LISTEN TO FAVORITE CHANGES FROM HOME SCREEN
  void _listenToHomeFavorites() {
    if (!Get.isRegistered<HomeController>()) return;

    final homeController = Get.find<HomeController>();

    _favoriteIdsWorker = ever<List<int>>(homeController.favoriteCourseIds, (_) {
      fetchFavorites();
    });
  }

  // FETCH FAVORITES FROM API
  Future<void> fetchFavorites() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _apiServices.getMethod(
        ApiEndpoints.studentFavoritesUrl,
        true,
      );

      final decodedResponse = jsonDecode(response);

      if (decodedResponse is Map && decodedResponse['success'] == true) {
        final responseData = decodedResponse['data'];

        final List<dynamic> favorites =
            responseData is Map && responseData['data'] is List
            ? responseData['data']
            : [];

        favoritesList.assignAll(
          favorites.map(
            (item) => FavoriteModel.fromJson(Map<String, dynamic>.from(item)),
          ),
        );
      } else {
        errorMessage.value =
            decodedResponse['message']?.toString() ??
            'Unable to load favorites.';
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  // ADD FAVORITE
  Future<bool> addFavorite(int courseId) async {
    return _updateFavorite(courseId: courseId, isAdding: true);
  }

  // REMOVE FAVORITE
  Future<bool> removeFavorite(int courseId) async {
    return _updateFavorite(courseId: courseId, isAdding: false);
  }

  // ADD / REMOVE FAVORITE API
  Future<bool> _updateFavorite({
    required int courseId,
    required bool isAdding,
  }) async {
    if (courseId <= 0 || isUpdating.value) return false;

    try {
      isUpdating.value = true;
      errorMessage.value = '';

      final url = isAdding
          ? ApiEndpoints.addCourseFavoriteUrl(courseId)
          : ApiEndpoints.removeCourseFavoriteUrl(courseId);

      final response = isAdding
          ? await _apiServices.postMethod(url, {}, true)
          : await _apiServices.deleteMethod(url, true);

      final decodedResponse = jsonDecode(response);

      if (decodedResponse is Map && decodedResponse['success'] == true) {
        // Update HomeScreen favorite state immediately
        if (Get.isRegistered<HomeController>()) {
          final homeController = Get.find<HomeController>();

          if (isAdding) {
            if (!homeController.favoriteCourseIds.contains(courseId)) {
              homeController.favoriteCourseIds.add(courseId);
            }
          } else {
            homeController.favoriteCourseIds.remove(courseId);
          }
        }

        // Refresh FavoritesScreen list
        await fetchFavorites();

        return true;
      }

      errorMessage.value =
          decodedResponse['message']?.toString() ??
          'Unable to update favorite.';

      return false;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  // CHECK FAVORITE
  bool isFavorite(int courseId) {
    return favoritesList.any((favorite) => favorite.courseId == courseId);
  }

  @override
  void onClose() {
    _favoriteIdsWorker?.dispose();
    super.onClose();
  }
}
