import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import '../ad_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    AdManager.loadBannerAd();
    AdManager.loadInterstitialAd();
  }

  void _addTask(BuildContext context) {
    final title = _controller.text.trim();
    if (title.isEmpty) return;

    final task = Task(title: title);
    Provider.of<TaskProvider>(context, listen: false).addTask(task);
    _controller.clear();
    AdManager.showInterstitialAd();
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
      ),
      body: Column(
        children: [
          if (AdManager.bannerAd != null)
            SizedBox(
              height: AdManager.bannerAd!.size.height.toDouble(),
              child: AdManager.bannerAdWidget(),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Add a task...',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => _addTask(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: taskProvider.tasks.length,
              itemBuilder: (context, index) {
                final task = taskProvider.tasks[index];
                return TaskTile(task: task);
              },
            ),
          ),
        ],
      ),
    );
  }
}
