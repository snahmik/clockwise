import 'package:computing_project/widgets/action_dialog.widget.dart';
import 'package:computing_project/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';
import '../navigation/app_routes.dart';
import '../widgets/app_bar_widget.dart';

class StudyMethodPage extends StatefulWidget {
  const StudyMethodPage({super.key});

  @override
  State<StudyMethodPage> createState() => _StudyMethodPageState();
}

class _StudyMethodPageState extends State<StudyMethodPage> {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBarWidget(
          title: "Choose Your Study Method",
          colorScheme: Theme.of(context).colorScheme,
          backTargetRoute: AppRoutes.home),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            ButtonWidget(
                colorScheme: colorScheme,
                onPressed: () {
                  final Uri url =
                      Uri.parse("https://www.youtube.com/watch?v=WIt8cNOMkwc");
                  launchUrl(url);
                },
                child: const Text("Pomorodo Timer")),
            const SizedBox(height: 20),
            ButtonWidget(
                colorScheme: colorScheme,
                onPressed: () {
                  Get.dialog(ActionDialogWidget(title: "Work In Progress", body: Text("Look out for new updates where this feature is available!",textAlign: TextAlign.center,), actionText: "OK", onActionPressed: () {
                    Get.back();
                  }));
                },
                child: Text("Plan your own Schedule")),
          ],
        ),
      ),
    );
    // });
  }
}
