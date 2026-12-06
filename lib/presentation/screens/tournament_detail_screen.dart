import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/match_model.dart';
import '../../data/models/standing_model.dart';
import '../../data/models/team_model.dart';
import '../../data/models/tournament_model.dart';
import '../../data/repositories/esports_repository.dart';
import '../../logic/blocs/stream_overlay/stream_cubit.dart';
import '../widgets/esports_logo.dart';
import '../widgets/match_card.dart';
import '../widgets/standing_row_card.dart';
import 'team_detail_screen.dart';

class TournamentDetailScreen extends StatefulWidget {
  final TournamentModel tournament;

  const TournamentDetailScreen({super.key, required this.tournament});

  @override
  State<TournamentDetailScreen> createState() => _TournamentDetailScreenState();
}

class _TournamentDetailScreenState extends State<TournamentDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.read<EsportsRepository>();

    return StreamBuilder<TournamentModel>(
      stream: repo.watchTournament(widget.tournament.id),
      initialData: widget.tournament,
      builder: (context, snapshot) {
        final tournament = snapshot.data ?? widget.tournament;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  backgroundColor: AppColors.surface,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  actions: [
                    if (tournament.isLive &&
                        tournament.liveStreamUrl.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: TextButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.neonRed,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                          icon: const Icon(Icons.play_circle_fill,
                              color: Colors.white, size: 16),
                          label: Text(
                            'LIVE TV',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () {
                            context
                                .read<StreamCubit>()
                                .openStream(url: tournament.liveStreamUrl);
                          },
                        ),
                      ),
                  ],
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _infoChip(
                                Icons.flag_outlined, tournament.currentStatus),
                            if (tournament.scheduleLabel.isNotEmpty)
                              _infoChip(Icons.calendar_today,
                                  tournament.scheduleLabel),
                            if (tournament.totalPrize.isNotEmpty)
                              _infoChip(Icons.emoji_events_outlined,
                                  tournament.totalPrize),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (tournament.organizerLogoUrl.isNotEmpty)
                          EsportsLogo(
                              url: tournament.organizerLogoUrl, size: 42),
                        Text(tournament.name,
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 6),
                        Text([tournament.organizer, tournament.venue]
                            .where((value) => value.isNotEmpty)
                            .join(' · ')),
                        if (tournament.winnerTeam.isNotEmpty &&
                            tournament.winnerTeam != 'IN PROGRESS') ...[
                          const SizedBox(height: 8),
                          Text('Champion · ${tournament.winnerTeam}',
                              style:
                                  const TextStyle(color: AppColors.goldWWCD)),
                        ],
                      ],
                    ),
                  ),
                ),
                SliverAppBar(
                  primary: false,
                  toolbarHeight: 0,
                  automaticallyImplyLeading: false,
                  pinned: true,
                  backgroundColor: AppColors.surface,
                  bottom: TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    indicatorColor: AppColors.neonYellow,
                    indicatorWeight: 3,
                    labelColor: AppColors.neonYellow,
                    unselectedLabelColor: AppColors.textSecondary,
                    labelStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'Standings'),
                      Tab(text: 'Teams'),
                      Tab(text: 'Matches'),
                    ],
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildFormatTab(tournament),
                Builder(builder: (_) => _buildStandingsTab(tournament.id)),
                Builder(
                    builder: (_) =>
                        _buildTeamsTab(tournament.participatingTeamIds)),
                Builder(builder: (_) => _buildMatchesTab(tournament)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStandingsTab(String tournamentId) {
    return StreamBuilder<List<StandingModel>>(
      stream: context.read<EsportsRepository>().watchStandings(tournamentId),
      builder: (context, snapshot) {
        final standings = snapshot.data ?? const <StandingModel>[];

        if (standings.isEmpty) {
          return Center(
            child: Text(
              'Standings are unavailable for this tournament.',
              style: const TextStyle(color: AppColors.textMuted),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: standings.length,
          itemBuilder: (context, index) {
            final standing = standings[index];
            return StandingRowCard(
              standing: standing,
              onTap: () async {
                final teams =
                    await context.read<EsportsRepository>().watchTeams().first;
                final team = teams.firstWhere(
                  (t) =>
                      t.teamId == standing.teamId ||
                      t.teamName
                          .toLowerCase()
                          .contains(standing.teamName.toLowerCase()),
                  orElse: () => TeamModel(
                    teamId: standing.teamId,
                    teamName: standing.teamName,
                    tag: '',
                    logoUrl: standing.teamLogoUrl,
                    activeRoster: const [],
                  ),
                );
                if (context.mounted) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TeamDetailScreen(team: team),
                    ),
                  );
                }
              },
            );
          },
        );
      },
    );
  }

  Widget _buildTeamsTab(List<String> teamIds) {
    return StreamBuilder<List<TeamModel>>(
      stream: context.read<EsportsRepository>().watchTeams(),
      builder: (context, snapshot) {
        final displayTeams = (snapshot.data ?? const <TeamModel>[])
            .where((team) => teamIds.contains(team.teamId))
            .toList();
        if (displayTeams.isEmpty) {
          return const Center(child: Text('Team list unavailable'));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 88 + MediaQuery.textScalerOf(context).scale(44),
          ),
          itemCount: displayTeams.length,
          itemBuilder: (context, index) {
            final team = displayTeams[index];

            return InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => TeamDetailScreen(team: team)),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.surfaceBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        EsportsLogo(url: team.logoUrl, size: 36),
                        const Spacer(),
                        Flexible(
                            child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.neonYellow,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            team.tag,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        )),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team.teamName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${team.activeRoster.length} Players • ${team.totalTrophies} Titles',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMatchesTab(TournamentModel tournament) {
    return StreamBuilder<List<MatchModel>>(
      stream: context.read<EsportsRepository>().watchMatches(tournament.id),
      builder: (context, snapshot) {
        final matches = snapshot.data ?? const <MatchModel>[];

        if (matches.isEmpty) {
          return Center(
            child: Text(
              [
                tournament.scheduleLabel,
                'Individual match times are unavailable.'
              ].where((line) => line.isNotEmpty).join('\n'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: matches.length,
          itemBuilder: (context, index) {
            final match = matches[index];
            return MatchCard(
              match: match,
              onWatchLiveTap:
                  tournament.isLive && tournament.liveStreamUrl.isNotEmpty
                      ? () => context
                          .read<StreamCubit>()
                          .openStream(url: tournament.liveStreamUrl)
                      : null,
            );
          },
        );
      },
    );
  }

  Widget _buildFormatTab(TournamentModel tournament) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Format Summary Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tournament.formatSummary,
                style: const TextStyle(height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (tournament.sourceUrl.isNotEmpty)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              icon: const Icon(Icons.copy_outlined),
              label: const Text('Copy source link'),
              onPressed: () async {
                await Clipboard.setData(
                    ClipboardData(text: tournament.sourceUrl));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Source link copied')),
                  );
                }
              },
            ),
          ),
        ...tournament.stages.map((stage) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.surfaceBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.neonCyan.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(Icons.hub,
                          color: AppColors.neonCyan, size: 16),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        stage.stageName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Text(
                      '${stage.matchesCount} Matches',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.neonYellow,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (stage.dates.isNotEmpty)
                  Text(
                    'Dates: ${stage.dates} • ${stage.teamsCount} Teams',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                if (stage.qualificationRule.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Rule: ${stage.qualificationRule}',
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.neonCyan),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.neonYellow),
          const SizedBox(width: 4),
          Flexible(
              child: Text(text,
                  style: const TextStyle(fontSize: 11, color: Colors.white))),
        ],
      ),
    );
  }
}
