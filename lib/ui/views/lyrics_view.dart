import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:worship_songs/i18n/strings.g.dart';
import 'package:worship_songs/ui/components/custom_card.dart';
import 'package:worship_songs/ui/view_models/lyrics_view_view_model.dart';

class LyricsView extends ConsumerWidget {
  LyricsView({super.key, required this._songId});

  final int _songId;
  late ThemeData _themeData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    _themeData = Theme.of(context);
    var lyricsView = ref.watch(lyricsViewViewModelProvider(_songId));

    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: lyricsView.when(
        data: (data) {
          var ordering = data.verseOrdering!;
          var verseOrdering = data.verses!;

          ListView buildListView;

          if (ordering.isEmpty) {
            buildListView = _buildLyricView(
              verseOrdering.length + 1,
              data.title,
              data.authors,
              (index) => verseOrdering.entries.elementAt(index - 1),
            );
          } else {
            buildListView = _buildLyricView(ordering.length + 1, data.title, data.authors,
              (index) {
              var key = ordering[index - 1];
              return MapEntry(key, verseOrdering[key]!);
            },
            );
          }

          return buildListView;
        },
        error: (error, stackTrace) => Text(error.toString()),
        loading: () => const Scaffold(),
      ),
    );
  }

  ListView _buildLyricView(
    int itemCount,
    String songName,
    List<String>? authors,
    MapEntry<String, String> Function(int index) mapEntryFunction,
  ) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Container(
            padding: const EdgeInsets.only(left: 12, bottom: 10),
            alignment: AlignmentGeometry.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSongName(songName),
                if (authors != null && authors.isNotEmpty)
                  _buildAuthors(authors),
              ],
            ),
          );
        } else {
          var mapEntry = mapEntryFunction.call(index);
          return _buildLyricContainer(mapEntry.key, mapEntry.value);
        }
      },
    );
  }

  Text _buildAuthors(List<String> authors) =>
    Text(authors.join(", "), style: _themeData.textTheme.bodySmall);

  Text _buildSongName(String songName) => Text(
    songName,
    style: _themeData.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.bold,
    ),
  );

  Column _buildLyricContainer(String section, String content) {
    String code = section[0];
    String numberTrack = section.substring(1);
    String localizedSection = (t[code] ?? code) + numberTrack;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, top: 6, bottom: 0),
          child: Text(localizedSection),
        ),
        _buildLyricCard(content),
      ],
    );
  }

  Padding _buildLyricCard(String value) => Padding(
    padding: const EdgeInsets.only(right: 6, left: 6, bottom: 8),
    child: CustomCard(
      child: Padding(padding: const EdgeInsets.all(10), child: Text(value)),
    ),
  );
}
