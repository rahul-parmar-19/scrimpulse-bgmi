import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/tournament_model.dart';
import '../../data/repositories/esports_repository.dart';
import '../../logic/blocs/leaderboard/leaderboard_bloc.dart';
import '../../logic/blocs/leaderboard/leaderboard_event.dart';
import '../../logic/blocs/matches/matches_bloc.dart';
import '../../logic/blocs/matches/matches_event.dart';
import '../../logic/blocs/stream_overlay/stream_cubit.dart';
import '../../logic/blocs/stream_overlay/stream_state.dart';
import '../widgets/floating_stream_overlay.dart';
import 'leaderboard_screen.dart';
import 'matches_schedule_screen.dart';
import 'team_roster_screen.dart';
import 'tournaments_hub_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  int _currentIndex = 0;
  List<TournamentModel> _tournaments = const [];
  String? _selectedId;
  bool _followingFeatured = true;
  late final StreamSubscription<List<TournamentModel>> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription =
        context.read<EsportsRepository>().watchTournaments().listen((events) {
      final selected =
          _followingFeatured || !events.any((event) => event.id == _selectedId)
              ? events.firstOrNull?.id
              : _selectedId;
      final changed = selected != _selectedId;
      setState(() {
        _tournaments = events;
        _selectedId = selected;
      });
      if (changed && selected != null) _subscribeToEvent(selected);
    });
  }

  void _subscribeToEvent(String id) {
    context.read<LeaderboardBloc>().add(StartLeaderboardStreamEvent(id));
    context.read<MatchesBloc>().add(StartMatchesStreamEvent(id));
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final streamMode = context.watch<StreamCubit>().state.mode;
    final selection =
        _tournaments.where((event) => event.id == _selectedId).firstOrNull;
    final showPicker =
        selection != null && (_currentIndex == 1 || _currentIndex == 2);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ScrimPulse'),
        actions: [
          IconButton(
            tooltip: 'Open YouTube stream',
            icon: const Icon(Icons.smart_display_outlined),
            onPressed: _openStream,
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              if (streamMode == StreamOverlayMode.expanded)
                const FloatingStreamOverlay(),
              if (showPicker)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: DropdownButtonFormField<String>(
                    key: ValueKey(selection.id),
                    initialValue: selection.id,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Tournament',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final event in _tournaments)
                        DropdownMenuItem(
                          value: event.id,
                          child:
                              Text(event.name, overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: (id) {
                      if (id == null || id == _selectedId) return;
                      setState(() {
                        _followingFeatured = false;
                        _selectedId = id;
                      });
                      _subscribeToEvent(id);
                    },
                  ),
                ),
              Expanded(
                child: IndexedStack(
                  index: _currentIndex,
                  children: [
                    TournamentsHubScreen(tournaments: _tournaments),
                    if (selection == null)
                      const Center(
                          child: Text('No tournament standings published'))
                    else
                      LeaderboardScreen(tournamentId: selection.id),
                    if (selection == null)
                      const Center(
                          child: Text('No tournament matches published'))
                    else
                      MatchesScheduleScreen(tournament: selection),
                    const TeamRosterScreen(),
                  ],
                ),
              ),
            ],
          ),
          if (streamMode == StreamOverlayMode.floating)
            const FloatingStreamOverlay(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dynamic_feed_outlined), label: 'Updates'),
          NavigationDestination(
              icon: Icon(Icons.leaderboard_outlined), label: 'Standings'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined), label: 'Matches'),
          NavigationDestination(
              icon: Icon(Icons.groups_outlined), label: 'Teams'),
        ],
      ),
    );
  }

  Future<void> _openStream() async {
    var input = '';
    final url = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Open YouTube stream'),
        content: TextField(
          autofocus: true,
          keyboardType: TextInputType.url,
          onChanged: (value) => input = value.trim(),
          decoration:
              const InputDecoration(labelText: 'YouTube URL or video ID'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(dialog, input),
              child: const Text('Play')),
        ],
      ),
    );
    if (mounted && url != null && url.isNotEmpty) {
      context.read<StreamCubit>().openStream(url: url);
    }
  }
}
