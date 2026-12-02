import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:project_pas/models/team_model.dart'; // sesuaikan path file model

class TeamController extends GetxController {
  var isLoading = true.obs;
  var teamList = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  void fetchTeams() async {
    try {
      isLoading(true);
      final uri = Uri.parse(
        'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League',
      );
      final response = await http.get(
        uri,
        headers: const {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = premierLeagueModelFromJson(response.body);
        teamList.assignAll(data.teams);
      } else {
        Get.snackbar(
          'Error',
          'Gagal mengambil data (${response.statusCode}): ${response.body}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }
}
