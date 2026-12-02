import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/premier_league_controller.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TeamController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Premier League Teams'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.teamList.length,
          itemBuilder: (context, index) {
            final team = controller.teamList[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Image.network(
                  team.strBadge,
                  width: 50,
                  height: 50,
                ),
                title: Text(
                  team.strTeam,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(team.strStadium),
              ),
            );
          },
        );
      }),
    );
  }
}