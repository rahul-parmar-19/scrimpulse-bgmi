import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/team_model.dart';
import '../../data/models/tournament_model.dart';
import '../../data/repositories/esports_repository.dart';
import '../widgets/esports_logo.dart';
import 'tournament_detail_screen.dart';

class TeamDetailScreen extends StatefulWidget {
  final TeamModel team;

  const TeamDetailScreen({super.key, required this.team});

  @override
  State<TeamDetailScreen> createState() => _TeamDetailScreenState();
}

class _TeamDetailScreenState extends State<TeamDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getRoleColor(String role) {
    final lower = role.toLowerCase();
    if (lower.contains('igl')) return AppColors.neonYellow;
    if (lower.contains('star') || lower.contains('frag'))
      return AppColors.neonRed;
    if (lower.contains('support')) return AppColors.goldWWCD;
    return AppColors.neonCyan;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<TeamModel>(
      stream: context.read<EsportsRepository>().watchTeam(widget.team.teamId),
      initialData: widget.team,
      builder: (context, snapshot) {
        final team = snapshot.data ?? widget.team;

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
                ),
                SliverToBoxAdapter(
                  child: ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    leading: EsportsLogo(url: team.logoUrl, size: 48),
                    title: Text(team.teamName,
                        style: Theme.of(context).textTheme.headlineSmall),
                    subtitle: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        if (team.tag.isNotEmpty) Text(team.tag),
                        if (team.totalTrophies > 0)
                          Text('${team.totalTrophies} major titles'),
                        if (team.foundedYear > 0)
                          Text('Est. ${team.foundedYear}'),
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
                    labelStyle: GoogleFonts.rajdhani(
                        fontSize: 14, fontWeight: FontWeight.bold),
                    tabs: [
                      Tab(text: 'ACTIVE SQUAD (${team.activeRoster.length})'),
                      Tab(text: 'PAST LEGENDS (${team.pastRoster.length})'),
                      Tab(text: 'MAJORS (${team.tournamentsPlayed.length})'),
                    ],
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildActiveRosterTab(team.activeRoster),
                _buildPastRosterTab(team.pastRoster),
                Builder(
                    builder: (_) =>
                        _buildTournamentsTab(team.tournamentsPlayed)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActiveRosterTab(List<PlayerModel> roster) {
    if (roster.isEmpty) {
      return Center(
        child: Text(
          'No active roster announced.',
          style: GoogleFonts.inter(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      itemCount: roster.length,
      itemBuilder: (context, index) {
        final player = roster[index];
        final roleColor = _getRoleColor(player.role);

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceBorder),
          ),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceElevated,
                  border: Border.all(color: roleColor.withValues(alpha: 0.5)),
                ),
                child: Center(
                  child: Text(
                    player.playerName.isNotEmpty
                        ? player.playerName[0].toUpperCase()
                        : 'P',
                    style: GoogleFonts.rajdhani(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: roleColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Name & Real Name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Text(
                          player.playerName,
                          style: GoogleFonts.rajdhani(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: roleColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                                color: roleColor.withValues(alpha: 0.6)),
                          ),
                          child: Text(
                            player.role,
                            style: GoogleFonts.rajdhani(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: roleColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (player.realName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        player.realName,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Stats
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.flash_on,
                          color: AppColors.neonRed, size: 14),
                      const SizedBox(width: 2),
                      Text(
                        '${player.totalKills} Kills',
                        style: GoogleFonts.rajdhani(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${player.kdRatio.toStringAsFixed(2)} K/D',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppColors.neonCyan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPastRosterTab(List<PastPlayerModel> pastRoster) {
    if (pastRoster.isEmpty) {
      return Center(
        child: Text(
          'No historical transfer records archived.',
          style: GoogleFonts.inter(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      itemCount: pastRoster.length,
      itemBuilder: (context, index) {
        final player = pastRoster[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceElevated,
                  border: Border.all(
                      color: AppColors.textSecondary.withValues(alpha: 0.3)),
                ),
                child: Center(
                  child: Text(
                    player.playerName.isNotEmpty
                        ? player.playerName[0].toUpperCase()
                        : 'P',
                    style: GoogleFonts.rajdhani(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player.playerName,
                      style: GoogleFonts.rajdhani(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    if (player.realName.isNotEmpty) ...[
                      Text(
                        player.realName,
                        style: GoogleFonts.inter(
                            fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            player.tenure,
                            style: GoogleFonts.inter(
                                fontSize: 10, color: AppColors.neonCyan),
                          ),
                        ),
                        Text(
                          '• ${player.role}',
                          style: GoogleFonts.inter(
                              fontSize: 10, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    if (player.leftToTeam.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.surfaceBorder),
                        ),
                        child: Text(
                          '→ ${player.leftToTeam}',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.neonYellow,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTournamentsTab(List<String> tournamentIds) {
    if (tournamentIds.isEmpty) {
      return Center(
        child: Text(
          'No tournament records listed.',
          style: GoogleFonts.inter(color: AppColors.textMuted),
        ),
      );
    }

    return StreamBuilder<List<TournamentModel>>(
      stream: context.read<EsportsRepository>().watchTournaments(),
      builder: (context, snapshot) {
        final tournaments = (snapshot.data ?? const <TournamentModel>[])
            .where((event) => tournamentIds.contains(event.id))
            .toList();
        if (tournaments.isEmpty) {
          return const Center(child: Text('Tournament records unavailable'));
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          itemCount: tournaments.length,
          itemBuilder: (context, index) {
            final tournament = tournaments[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.surfaceBorder),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.military_tech,
                      color: AppColors.neonYellow, size: 20),
                ),
                title: Text(
                  tournament.name,
                  style: GoogleFonts.rajdhani(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                subtitle: Text(
                  tournament.scheduleLabel,
                  style: GoogleFonts.inter(
                      fontSize: 12, color: AppColors.textSecondary),
                ),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 14, color: AppColors.textSecondary),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          TournamentDetailScreen(tournament: tournament),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
