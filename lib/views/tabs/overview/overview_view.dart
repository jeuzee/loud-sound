import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/views/tabs/overview/albums_overview_list_view.dart';
import 'package:loud_sound/views/tabs/overview/playlists_overview_list_view.dart';
import 'package:loud_sound/views/tabs/overview/tracks_overview_list_view.dart';

class OverviewView extends ConsumerStatefulWidget {
  const OverviewView({super.key});

  @override
  ConsumerState<OverviewView> createState() => _OverviewViewState();
}

class _OverviewViewState extends ConsumerState<OverviewView> {
  late TextEditingController _controller;
  String _searchTerm = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      setState(() {
        _searchTerm = _controller.text;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 120),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: "Enter you search term here",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    FocusScope.of(context).unfocus();
                  },
                ),
              ),
            ),
          ),

          TracksOverviewListView(searchTerm: _searchTerm),

          AlbumsOverviewListView(searchTerm: _searchTerm),

          PlaylistsOverviewListView(searchTerm: _searchTerm),
        ],
      ),
    );
  }
}
