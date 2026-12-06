import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../../data/models/match_model.dart';
import '../../data/models/standing_model.dart';
import '../../data/models/team_model.dart';
import '../../data/models/tournament_model.dart';
import '../utils/scoring_calculator.dart';

/// LiveFeedService: Automated pipeline for fetching, validating, and syncing
/// real-time BGMI tournament data, rosters, match schedules, and YouTube streams.
class LiveFeedService {
  static final LiveFeedService _instance = LiveFeedService._internal();
  factory LiveFeedService() => _instance;
  LiveFeedService._internal();

  FirebaseFirestore? get _firestore {
    try {
      return FirebaseFirestore.instance;
    } catch (_) {
      return null;
    }
  }

  /// Official YouTube Channels for BGMI Esports
  static const String kraftonChannelId = 'UCeGf3X_qf9qXw3I4u_4wFpg';
  static const String kraftonLiveUrl =
      'https://www.youtube.com/@kraftonindiaesports/live';

  /// Resolves the latest active YouTube Live Stream URL or Fallback
  Future<String> resolveActiveLiveStreamUrl({String? customUrl}) async {
    if (customUrl != null && customUrl.trim().isNotEmpty) {
      return customUrl.trim();
    }
    // Returns the official live channel route
    return kraftonLiveUrl;
  }

  /// Syncs the complete live dataset directly to Cloud Firestore in a batch write
  Future<bool> syncToFirestore({
    TournamentModel? tournament,
    List<StandingModel>? standings,
    List<MatchModel>? matches,
    List<TeamModel>? teams,
  }) async {
    final firestore = _firestore;
    if (firestore == null) {
      debugPrint('[LiveFeedService] Firestore is not initialized.');
      return false;
    }

    try {
      final tourneyList =
          tournament != null ? [tournament] : const <TournamentModel>[];
      final sList = standings ?? const <StandingModel>[];
      final mList = matches ?? const <MatchModel>[];
      final teamList = teams ?? const <TeamModel>[];

      final batch = firestore.batch();

      // 1. Sync All Tournaments (2021-2026)
      for (final tourney in tourneyList) {
        final tourneyRef = firestore.collection('tournaments').doc(tourney.id);
        batch.set(tourneyRef, tourney.toMap(), SetOptions(merge: true));
      }

      // 2. Sync Standings with computed 10-point ranks
      final rankedStandings = ScoringCalculator.sortAndComputeRanks(sList);
      for (final standing in rankedStandings) {
        final standingRef = firestore.collection('standings').doc(standing.id);
        batch.set(standingRef, standing.toMap(), SetOptions(merge: true));
      }

      // 3. Sync Matches Schedule
      for (final match in mList) {
        final matchRef = firestore.collection('matches').doc(match.matchId);
        batch.set(matchRef, match.toMap(), SetOptions(merge: true));
      }

      // 4. Sync Teams & Rosters
      for (final team in teamList) {
        final teamRef = firestore.collection('teams').doc(team.teamId);
        batch.set(teamRef, team.toMap(), SetOptions(merge: true));
      }

      await batch.commit();
      debugPrint(
          '[LiveFeedService] Batch sync to Firestore completed successfully!');
      return true;
    } catch (e) {
      debugPrint('[LiveFeedService] Batch sync failed: $e');
      return false;
    }
  }
}
