import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/authentication_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/constants/app_colors.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:loud_sound/views/dialogs/alert_dialog_model.dart';
import 'package:loud_sound/views/dialogs/logout_dialog.dart';
import 'package:loud_sound/views/tabs/add_tracks/add_tracks_view.dart';
import 'package:loud_sound/views/tabs/library/library_view.dart';
import 'package:loud_sound/views/tabs/overview/overview_view.dart';

class MainView extends ConsumerStatefulWidget {
  const MainView({super.key});

  @override
  ConsumerState<MainView> createState() => _MainViewState();
}

class _MainViewState extends ConsumerState<MainView> {
  int _currentIndex = 0;
  final List<Widget> screens = [
    const OverviewView(),
    const AddTracksView(),
    const LibraryView(),
  ];

  @override
  Widget build(BuildContext context) {
    final themeNotifier = ref.read(themeProvider.notifier);
    final theme = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.appName),
        actions: [
          IconButton(
            onPressed: themeNotifier.toggleTheme,
            icon: const Icon(Icons.brightness_6),
          ),
          IconButton(
            onPressed: () async {
              final shouldLogOut = await const LogoutDialog()
                  .present(context)
                  .then((value) => value ?? false);
              if (shouldLogOut) {
                await ref.read(authenticationProvider.notifier).logOut();
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Stack(
        children: [
          screens[_currentIndex],
          const Align(alignment: Alignment.bottomCenter, child: Player()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        unselectedItemColor: theme.brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
        selectedItemColor: AppColors.primaryColor,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: Strings.overview,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: Strings.addTrack,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music_rounded),
            label: Strings.library,
          ),
        ],
      ),
    );
  }
}
