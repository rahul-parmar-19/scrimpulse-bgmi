import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/match_model.dart';
import '../models/standing_model.dart';
import '../models/team_model.dart';
import '../models/tournament_model.dart';
import '../../core/services/isar_service.dart';
import '../../core/utils/scoring_calculator.dart';

class EsportsRepository {
  FirebaseFirestore? get _firestore {
    try {
      return FirebaseFirestore.instance;
    } catch (_) {
      return null;
    }
  }

  final IsarService _isarService = IsarService();

  // Firestore Collection Names
  static const String colTournaments = 'tournaments';
  static const String colMatches = 'matches';
  static const String colStandings = 'standings';
  static const String colTeams = 'teams';

  // =========================================================================
  // TOURNAMENTS
  // =========================================================================

  Stream<List<TournamentModel>> watchTournaments() async* {
    yield _orderTournaments(await _isarService.getCachedTournaments());
    final firestore = _firestore;
    if (firestore == null) return;

    try {
      await for (final snapshot
          in firestore.collection(colTournaments).snapshots()) {
        if (snapshot.metadata.isFromCache && snapshot.docs.isEmpty) continue;
        final remote = snapshot.docs
            .map(TournamentModel.fromFirestore)
            .where((event) => !event.liveStreamUrl.contains('dQw4w9WgXcQ'));
        final events = _orderTournaments(remote);
        await _isarService.cacheTournaments(events);
        yield events;
      }
    } catch (error) {
      debugPrint('[Repository] Tournament feed: $error');
    }
  }

  List<TournamentModel> _orderTournaments(Iterable<TournamentModel> remote) {
    final events = remote.where((event) {
      final legacySeed = event.id == 'bgis_2026_grand_finals' ||
          event.id == 'bmps_2025_grand_finals';
      return !legacySeed ||
          event.sourceUrl.isNotEmpty ||
          (event.startsOn != null && event.endsOn != null);
    }).toList();
    final now = DateTime.now();
    const priority = {'LIVE': 0, 'ONGOING': 1, 'UPCOMING': 2, 'COMPLETED': 3};
    final undated = DateTime(9999);
    return events
      ..sort((a, b) {
        final first = priority[a.statusOn(now)] ?? 4;
        final second = priority[b.statusOn(now)] ?? 4;
        if (first != second) return first.compareTo(second);
        if (first == 3) {
          return (b.endsOn ?? DateTime(b.year))
              .compareTo(a.endsOn ?? DateTime(a.year));
        }
        return (a.startsOn ?? undated).compareTo(b.startsOn ?? undated);
      });
  }

  Stream<TournamentModel> watchTournament(String tournamentId) =>
      watchTournaments()
          .expand((events) => events.where((event) => event.id == tournamentId))
          .distinct();

  Stream<TournamentModel> getActiveTournamentStream(
          [String tournamentId = '']) =>
      tournamentId.isNotEmpty
          ? watchTournament(tournamentId)
          : watchTournaments()
              .where((events) => events.isNotEmpty)
              .map((events) => events.first)
              .distinct();

  // =========================================================================
  // STANDINGS (Keyed per tournament)
  // =========================================================================

  /// Real-time stream of Tournament Standings for any tournament
  Stream<List<StandingModel>> watchStandings(String tournamentId) async* {
    yield await _isarService.getCachedStandings(tournamentId);
    final firestore = _firestore;
    if (firestore == null || tournamentId.isEmpty) return;

    try {
      final query = firestore
          .collection(colStandings)
          .where('tournament_id', isEqualTo: tournamentId);
      await for (final snapshot in query.snapshots()) {
        if (snapshot.metadata.isFromCache && snapshot.docs.isEmpty) continue;
        final list = snapshot.docs
            .where((doc) =>
                !RegExp(r'^(bgis_2026_grand_finals_)?std_([1-9]|1[0-2])$')
                    .hasMatch(doc.id) ||
                tournamentId != 'bgis_2026_grand_finals')
            .map(StandingModel.fromFirestore)
            .toList();
        final result = ScoringCalculator.sortAndComputeRanks(list);
        await _isarService.cacheStandings(tournamentId, result);
        yield result;
      }
    } catch (error) {
      debugPrint('[Repository] Standings feed: $error');
    }
  }

  Stream<List<StandingModel>> getStandingsStream([String tournamentId = '']) =>
      watchStandings(tournamentId);

  // =========================================================================
  // MATCHES (Keyed per tournament)
  // =========================================================================

  /// Real-time stream of Tournament Matches
  Stream<List<MatchModel>> watchMatches(String tournamentId) async* {
    yield await _isarService.getCachedMatches(tournamentId);
    final firestore = _firestore;
    if (firestore == null || tournamentId.isEmpty) return;

    try {
      final query = firestore
          .collection(colMatches)
          .where('tournament_id', isEqualTo: tournamentId);
      await for (final snapshot in query.snapshots()) {
        if (snapshot.metadata.isFromCache && snapshot.docs.isEmpty) continue;
        final list = snapshot.docs
            .where((doc) =>
                tournamentId != 'bgis_2026_grand_finals' ||
                !RegExp(r'^(bgis_2026_grand_finals_)?match_1[3-8]$')
                    .hasMatch(doc.id))
            .map(MatchModel.fromFirestore)
            .toList();
        final result = list
          ..sort((a, b) => a.matchNumber.compareTo(b.matchNumber));
        await _isarService.cacheMatches(tournamentId, result);
        yield result;
      }
    } catch (error) {
      debugPrint('[Repository] Matches feed: $error');
    }
  }

  Stream<List<MatchModel>> getMatchesStream([String tournamentId = '']) =>
      watchMatches(tournamentId);

  // =========================================================================
  // TEAMS & ROSTERS
  // =========================================================================

  Stream<List<TeamModel>> watchTeams() async* {
    yield await _isarService.getCachedTeams();
    final firestore = _firestore;
    if (firestore == null) return;

    try {
      await for (final snapshot in firestore.collection(colTeams).snapshots()) {
        if (snapshot.metadata.isFromCache && snapshot.docs.isEmpty) continue;
        final teams = snapshot.docs
            .where((doc) => !_isLegacyTeam(doc.data()))
            .map(TeamModel.fromFirestore)
            .toList();
        await _isarService.cacheTeams(teams);
        yield teams;
      }
    } catch (error) {
      debugPrint('[Repository] Teams feed: $error');
    }
  }

  // Original Firestore fixtures reused stock photos and unverified rosters.
  bool _isLegacyTeam(Map<String, dynamic> data) {
    final logo =
        Uri.tryParse((data['logo_url'] ?? data['logoUrl'] ?? '').toString());
    return (data['source_url'] ?? '').toString().isEmpty &&
        logo?.host == 'images.unsplash.com';
  }

  Stream<List<TeamModel>> getTeamsStream() => watchTeams();

  Stream<TeamModel> watchTeam(String teamId) async* {
    final cached = await _isarService.getCachedTeam(teamId);
    if (cached != null) yield cached;
    final firestore = _firestore;
    if (firestore == null || teamId.isEmpty) return;

    try {
      await for (final doc
          in firestore.collection(colTeams).doc(teamId).snapshots()) {
        final data = doc.data();
        if (data != null && !_isLegacyTeam(data)) {
          yield TeamModel.fromFirestore(doc);
        }
      }
    } catch (error) {
      debugPrint('[Repository] Team feed: $error');
    }
  }

  // =========================================================================
  // CACHE & MAINTENANCE
  // =========================================================================

  Future<void> clearLocalCacheAndResync([String? tournamentId]) async {
    if (tournamentId != null && tournamentId.isNotEmpty) {
      await _isarService.clearTournamentCache(tournamentId);
    } else {
      await _isarService.clearCache();
    }
    debugPrint('[Repository] Local cache invalidated on user request.');
  }
}
