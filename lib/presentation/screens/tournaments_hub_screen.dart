import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../data/models/tournament_model.dart';
import 'tournament_detail_screen.dart';

class TournamentsHubScreen extends StatelessWidget {
  final List<TournamentModel> tournaments;

  const TournamentsHubScreen({super.key, required this.tournaments});

  @override
  Widget build(BuildContext context) {
    final live = tournaments.where((event) => event.isLive);
    final ongoing =
        tournaments.where((event) => event.currentStatus == 'ONGOING');
    final upcoming = tournaments.where((event) => event.isUpcoming);
    final results = tournaments.where((event) => event.isCompleted);
    final featured = [...live, ...ongoing, ...upcoming];
    final event = featured.firstOrNull;
    final theme = Theme.of(context).textTheme;

    return ListView(
      key: const PageStorageKey('tournament-feed'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Text('BGMI esports',
            style: theme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            )),
        const SizedBox(height: 16),
        if (event != null) ...[
          _EventCard(event: event, featured: true),
          const SizedBox(height: 12),
        ],
        if (tournaments.isEmpty) const Text('No tournaments published yet.'),
        if (tournaments.isNotEmpty && live.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('No confirmed live tournament in the feed'),
          ),
        if (live.isNotEmpty)
          _section(context, 'Live', live.where((item) => item != event)),
        _section(
            context, 'In progress', ongoing.where((item) => item != event)),
        _section(context, 'Upcoming', upcoming.where((item) => item != event)),
        _section(context, 'Results & archive', results),
      ],
    );
  }

  Widget _section(
      BuildContext context, String title, Iterable<TournamentModel> events) {
    if (events.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          for (final event in events) _EventCard(event: event),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final TournamentModel event;
  final bool featured;

  const _EventCard({required this.event, this.featured = false});

  @override
  Widget build(BuildContext context) {
    final status = event.currentStatus;
    final theme = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: featured ? AppColors.surfaceElevated : AppColors.surface,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => TournamentDetailScreen(tournament: event),
        )),
        child: Padding(
          padding: EdgeInsets.all(featured ? 20 : 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      status == 'COMPLETED' ? 'FINAL RESULT' : status,
                      style: theme.labelMedium?.copyWith(
                        color: event.isLive
                            ? AppColors.neonRed
                            : AppColors.neonYellow,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(event.name,
                        style:
                            featured ? theme.headlineSmall : theme.titleMedium),
                    const SizedBox(height: 6),
                    Text([event.scheduleLabel, event.organizer]
                        .where((value) => value.isNotEmpty)
                        .join(' • ')),
                    if (event.winnerTeam.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text('Winner · ${event.winnerTeam}',
                          style: theme.bodyMedium
                              ?.copyWith(color: AppColors.textPrimary)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
