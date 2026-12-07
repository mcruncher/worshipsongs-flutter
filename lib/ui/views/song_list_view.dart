import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:worship_songs/domain/models/song.dart';
import 'package:worship_songs/ui/components/custom_card.dart';
import 'package:worship_songs/ui/view_models/song_list_view_model.dart';
import 'package:worship_songs/ui/views/song_search_view.dart';

class SongListView extends ConsumerWidget {
  final String databaseKey;

  const SongListView({super.key, required this.databaseKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var songsViewModelProvider = ref.watch(songListViewModelProvider(databaseKey));

    return songsViewModelProvider.when(
      data: (data) => NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) =>
            [
              const SliverAppBar(
                toolbarHeight: 60,
                title: SongSearchView(),
                floating: true,
                snap: true,
              ),
            ],
        body: _listSongs(data),
      ),
      error: (error, stackTrace) => const Center(child: Text("Songs for this database are not available yet")),
      loading: () => _skeletonView(),
    );
  }

  Widget _listSongs(List<Song> data) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemCount: data.length,
      itemBuilder: (context, index) =>
          _buildContent(_CardView(song: data.elementAt(index))),
    );
  }

  Skeletonizer _skeletonView() {
    return Skeletonizer(
      child: ListView.builder(
        itemCount: 15,
        itemBuilder: (context, index) => _buildContent(
          index == 0
              ? Skeleton.keep(child: _pageTitle())
              : _CardView(song: Song(id: 1, title: "Song" * 10)),
        ),
      ),
    );
  }

  Padding _pageTitle() => const Padding(
    padding: EdgeInsets.only(bottom: 10, left: 15),
    child: Text("Songs"),
  );

  Padding _buildContent(Widget widget) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: widget,
  );
}

class _CardView extends StatelessWidget {
  const new({required this._song});

  final Song _song;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      height: 50,
      child: InkWell(
        onTap: () => context.pushNamed(
          "Lyrics View",
          pathParameters: {"song_id": _song.id.toString()},
        ),
        child: Container(
          alignment: AlignmentGeometry.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: buildCardTitle(context),
          ),
        ),
      ),
    );
  }

  Text buildCardTitle(BuildContext context) =>
      Text(_song.title, style: Theme.of(context).textTheme.bodyMedium);
}
