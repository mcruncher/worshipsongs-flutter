import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:worship_songs/data/repositories/song_repository_impl.dart';
import 'package:worship_songs/data/services/song_service.dart';
import 'package:worship_songs/domain/models/song.dart';

import 'song_repository_impl_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SongService>()])
void main() {
  group("SongRepositoryImplTest", () {
    late MockSongService songService;
    late SongRepositoryImpl songRepositoryImpl;

    setUp(() {
      songService = MockSongService();

      songRepositoryImpl = SongRepositoryImpl(viewSongService: songService);
    });

    test("findAll", () async {
      // setup
      when(songService.getSongs()).thenAnswer(
        (realInvocation) async => [
          {"id": 1, "title": "Test song"},
          {"id": 2, "title": "foo song"},
          {"id": 3, "title": "bar song"},
          {"id": 4, "title": "baz song"},
        ],
      );

      // when
      var songs = await songRepositoryImpl.findAll();

      // then
      expectLater(songs, [
        Song(id: 1, title: "Test song"),
        Song(id: 2, title: "foo song"),
        Song(id: 3, title: "bar song"),
        Song(id: 4, title: "baz song"),
      ]);
    });

    test("findByName", () async {
      // setup
      when(songService.getSongByName("song")).thenAnswer(
        (realInvocation) async => [
          {"id": 1, "title": "Test song"},
          {"id": 2, "title": "foo song"},
          {"id": 3, "title": "bar song"},
          {"id": 4, "title": "baz song"},
        ],
      );

      // when
      var songs = await songRepositoryImpl.findByName("song");

      // then
      expectLater(songs, [
        Song(id: 1, title: "Test song"),
        Song(id: 2, title: "foo song"),
        Song(id: 3, title: "bar song"),
        Song(id: 4, title: "baz song"),
      ]);
    });

    test("findByIdWithLyrics", () async {
      // setup
      when(songService.getSongByIdWithLyrics(1)).thenAnswer(
            (_) async => [
          {
            "id": 1,
            "title": "Test song",
            "verse_order": "v1",
            "lyrics":
            '<?xml version=\'1.0\' encoding=\'UTF-8\'?> '
                '<song version="1.0"><lyrics>'
                '<verse label="1" type="v"><![CDATA[Some lyrics]]></verse>'
                '</lyrics></song>',
          },
        ],
      );
      when(songService.getAuthorsNameBySongId(1)).thenAnswer(
            (_) async => [
          {"display_name": "Don Moen"},
          {"display_name": "Hillsong Worship"},
        ],
      );

      // when
      var song = await songRepositoryImpl.findByIdWithLyrics(1);

      // then
      expect(song.authors, ["Don Moen", "Hillsong Worship"]);
    });
  });
}
