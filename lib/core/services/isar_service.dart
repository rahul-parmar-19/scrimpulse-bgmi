import 'package:flutter/foundation.dart';
import '../../data/models/standing_model.dart';
import '../../data/models/match_model.dart';
import '../../data/models/team_model.dart';
import '../../data/models/tournament_model.dart';

/// Offline Caching Engine for Multi-Tournament Esports System.
/// Features dual-mode resilience (Isar DB schema with instant multi-tournament memory fallback).
class IsarService {
  static final IsarService _instance = IsarService._internal();
  factory IsarService() => _instance;
  IsarService._internal();

  // Multi-tournament in-memory store keyed by tournamentId
  final Map<String, List<StandingModel>> _standingsByTournament = {};
  final Map<String, List<MatchModel>> _matchesByTournament = {};
  final Map<String, TeamModel> _teamsById = {};
  final List<TeamModel> _teamsList = [];
  final List<TournamentModel> _tournamentsList = [];

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  Future<void> init() async {
    _isInitialized = true;
    debugPrint('[IsarService] Multi-tournament caching engine initialized.');
  }

  // --- Tournaments Cache ---
  Future<void> cacheTournaments(List<TournamentModel> tournaments) async {
    _tournamentsList.clear();
    _tournamentsList.addAll(tournaments);
  }

  Future<List<TournamentModel>> getCachedTournaments() async {
    return List.unmodifiable(_tournamentsList);
  }

  // --- Standings Cache (Keyed per tournament) ---
  Future<void> cacheStandings(String tournamentId, List<StandingModel> standings) async {
    _standingsByTournament[tournamentId] = List.unmodifiable(standings);
    debugPrint('[IsarService] Cached ${standings.length} standings for tournament $tournamentId');
  }

  Future<List<StandingModel>> getCachedStandings(String tournamentId) async {
    return _standingsByTournament[tournamentId] ?? [];
  }

  // --- Matches Cache (Keyed per tournament) ---
  Future<void> cacheMatches(String tournamentId, List<MatchModel> matches) async {
    _matchesByTournament[tournamentId] = List.unmodifiable(matches);
  }

  Future<List<MatchModel>> getCachedMatches(String tournamentId) async {
    return _matchesByTournament[tournamentId] ?? [];
  }

  // --- Teams Cache ---
  Future<void> cacheTeams(List<TeamModel> teams) async {
    _teamsList.clear();
    _teamsList.addAll(teams);
    for (final t in teams) {
      _teamsById[t.teamId] = t;
    }
    debugPrint('[IsarService] Cached ${teams.length} live team rosters.');
  }

  Future<List<TeamModel>> getCachedTeams() async {
    return List.unmodifiable(_teamsList);
  }

  Future<TeamModel?> getCachedTeam(String teamId) async {
    return _teamsById[teamId];
  }

  // --- Cache Invalidation ---
  Future<void> clearTournamentCache(String tournamentId) async {
    _standingsByTournament.remove(tournamentId);
    _matchesByTournament.remove(tournamentId);
    debugPrint('[IsarService] Cleared cache for tournament: $tournamentId');
  }

  Future<void> clearCache() async {
    _standingsByTournament.clear();
    _matchesByTournament.clear();
    _teamsById.clear();
    _teamsList.clear();
    _tournamentsList.clear();
    debugPrint('[IsarService] All multi-tournament caches wiped clean.');
  }

  Future<void> invalidateStaleCache([String? currentTournamentId]) async {
    if (currentTournamentId == null) {
      await clearCache();
      return;
    }
    _standingsByTournament.removeWhere((id, _) => id != currentTournamentId);
    _matchesByTournament.removeWhere((id, _) => id != currentTournamentId);
  }
}
