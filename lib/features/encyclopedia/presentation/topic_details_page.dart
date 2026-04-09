import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/encyclopedia/encyclopedia.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class TopicDetailsPage extends StatefulWidget {
  const TopicDetailsPage({super.key, required this.topicId, required this.title});

  final int topicId;
  final String title;

  @override
  State<TopicDetailsPage> createState() => _TopicDetailsPageState();
}

class _TopicDetailsPageState extends State<TopicDetailsPage> {
  final _topic = ValueNotifier<TopicEntity?>(null);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final t = await getIt<TopicsRepository>().getById(widget.topicId);
    _topic.value = t;
  }

  @override
  void dispose() {
    _topic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ValueListenableBuilder(
        valueListenable: _topic,
        builder: (context, topic, child) {
          if (topic == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(topic.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              Text(topic.content, style: Theme.of(context).textTheme.bodyLarge),
              if (topic.sources.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text('Источники', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final url in topic.sources)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.link),
                    title: Text(
                      url,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => _openUrl(url),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

