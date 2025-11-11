import 'package:flutter/material.dart';

class Podcast {
  final String title;
  final String url;

  Podcast({required this.title, required this.url});
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Podcast Player',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Podcast Player'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Podcast> podcasts = [];
  final TextEditingController searchController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController urlController = TextEditingController();
  Set<String> playingPodcasts = {};

  void addPodcast() {
    if (titleController.text.isNotEmpty && urlController.text.isNotEmpty) {
      setState(() {
        podcasts.add(Podcast(title: titleController.text, url: urlController.text));
        titleController.clear();
        urlController.clear();
      });
    }
  }

  List<Podcast> getFilteredPodcasts() {
    if (searchController.text.isEmpty) return podcasts;
    return podcasts.where((p) => p.title.toLowerCase().contains(searchController.text.toLowerCase())).toList();
  }

  void togglePlay(String title) {
    setState(() {
      if (playingPodcasts.contains(title)) {
        playingPodcasts.remove(title);
      } else {
        playingPodcasts.add(title);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: searchController,
              decoration: const InputDecoration(labelText: 'Search Podcasts'),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Podcast Title'),
            ),
            TextField(
              controller: urlController,
              decoration: const InputDecoration(labelText: 'Podcast URL'),
            ),
            ElevatedButton(
              onPressed: addPodcast,
              child: const Text('Add Podcast'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: getFilteredPodcasts().length,
                itemBuilder: (context, index) {
                  final podcast = getFilteredPodcasts()[index];
                  final isPlaying = playingPodcasts.contains(podcast.title);
                  return ListTile(
                    title: Text(podcast.title),
                    subtitle: Text(podcast.url),
                    trailing: IconButton(
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      onPressed: () => togglePlay(podcast.title),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
