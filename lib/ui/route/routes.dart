import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:worship_songs/ui/components/common_navigation_view.dart';
import 'package:worship_songs/ui/view_models/selected_song_database_view_model.dart';
import 'package:worship_songs/ui/views/lyrics_view.dart';
import 'package:worship_songs/ui/views/settings_view.dart';
import 'package:worship_songs/ui/views/song_database_view.dart';
import 'package:worship_songs/ui/views/song_list_view.dart';

part 'routes.g.dart';

@riverpod
GoRouter router(Ref ref) {
  final selectedSongDatabase = ref.watch(selectedSongDatabaseViewModelProvider);

  return GoRouter(
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        redirect: (context, state) {
          return selectedSongDatabase.when(
            data: (databaseKey) {
              if (databaseKey == null) {
                return context.namedLocation(
                  "Database Configuration",
                  fragment: true.toString(),
                );
              }
              return context.namedLocation("Home", fragment: databaseKey);
            },
            loading: () => context.namedLocation("Loading"),
            error: (err, stack) => context.namedLocation(
              "Database Configuration",
              fragment: true.toString(),
            ),
          );
        },
        path: "/",
        name: "Home",
        pageBuilder: (context, state) => CupertinoPage(
          child: CommonNavigationView(
            path: "Home",
            pageTitle: "Songs",
            child: SongListView(databaseKey: state.uri.fragment),
          ),
        ),
      ),

      GoRoute(
        path: "/configure-database",
        name: "Database Configuration",
        pageBuilder: (context, state) => CupertinoPage(
          child: SongDatabaseView(
            automaticallyImplyLeading: state.uri.hasFragment,
          ),
        ),
      ),

      GoRoute(
        path: "/:song_id(\\d+)",
        name: "Lyrics View",
        pageBuilder: (context, state) => CupertinoPage(
          child: LyricsView(
            songId: int.parse(state.pathParameters["song_id"]!),
          ),
        ),
      ),

      GoRoute(
        path: "/settings",
        name: "Settings",
        pageBuilder: (context, state) => CupertinoPage(
          child: CommonNavigationView(
            path: "Settings",
            pageTitle: "Settings",
            child: const SettingsView(),
          ),
        ),
      ),

      GoRoute(
        path: "/loading",
        name: "Loading",
        builder: (context, state) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    ],
  );
}
