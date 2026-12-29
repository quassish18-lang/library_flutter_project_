import 'package:get/get.dart';
import '../../services/flats_services/show_flat_average_rating.dart';
import '../../assistant/api_exception.dart';

class ShowFlatAverageRatingController extends GetxController {
  var isLoading = false.obs;
  var averageRating = 0.0.obs;
  var errorMessage = ''.obs;

  Future<void> fetchAverageRating({
    required int flatId,
    required String token,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await ShowFlatAverageRating().fetch(
        flatId: flatId,
        token: token,
      );
      averageRating.value = result;
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      Get.snackbar("Error", e.message);
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar("Error", "Unexpected error occurred");
    } finally {
      isLoading.value = false;
    }
  }
}
