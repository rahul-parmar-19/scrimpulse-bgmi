import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

class TournamentStageModel extends Equatable {
  final String stageName;
  final String dates;
  final int teamsCount;
  final int matchesCount;
  final String qualificationRule;

  const TournamentStageModel({
    required this.stageName,
    this.dates = '',
    this.teamsCount = 16,
    this.matchesCount = 18,
    this.qualificationRule = '',
  });

  factory TournamentStageModel.fromMap(Map<String, dynamic> map) {
    return TournamentStageModel(
      stageName: map['stage_name'] ?? map['stageName'] ?? 'Stage',
      dates: map['dates'] ?? '',
      teamsCount:
          (map['teams_count'] ?? map['teamsCount'] as num?)?.toInt() ?? 16,
      matchesCount:
          (map['matches_count'] ?? map['matchesCount'] as num?)?.toInt() ?? 18,
      qualificationRule:
          map['qualification_rule'] ?? map['qualificationRule'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'stage_name': stageName,
      'dates': dates,
      'teams_count': teamsCount,
      'matches_count': matchesCount,
      'qualification_rule': qualificationRule,
    };
  }

  @override
  List<Object?> get props =>
      [stageName, dates, teamsCount, matchesCount, qualificationRule];
}

class TournamentModel extends Equatable {
  final String id;
  final String name;
  final int year;
  final String tier; // "S-Tier", "A-Tier", "B-Tier"
  final String
      organizer; // "KRAFTON", "NODWIN Gaming", "Skyesports", "Upthrust"
  final String organizerLogoUrl;
  final String status; // "LIVE", "UPCOMING", "COMPLETED"
  final String startDate;
  final String endDate;
  final String venue;
  final String totalPrize;
  final String liveStreamUrl;
  final String bannerUrl;
  final String winnerTeam;
  final String runnerUpTeam;
  final String sourceUrl;
  final String formatSummary;
  final List<TournamentStageModel> stages;
  final List<String> participatingTeamIds;

  const TournamentModel({
    required this.id,
    required this.name,
    this.year = 2026,
    this.tier = 'S-Tier',
    this.organizer = '',
    this.organizerLogoUrl = '',
    required this.status,
    this.startDate = '',
    this.endDate = '',
    this.venue = '',
    required this.totalPrize,
    this.liveStreamUrl = '',
    this.bannerUrl = '',
    this.winnerTeam = '',
    this.runnerUpTeam = '',
    this.sourceUrl = '',
    this.formatSummary = '',
    this.stages = const [],
    this.participatingTeamIds = const [],
  });

  DateTime? get startsOn => _parseDate(startDate);
  DateTime? get endsOn => _parseDate(endDate);

  static DateTime? _parseDate(String value) =>
      DateTime.tryParse(value) ??
      DateFormat('MMMM d, yyyy', 'en_US').tryParseStrict(value);

  String statusOn(DateTime now) {
    final indiaTime = now.toUtc().add(const Duration(hours: 5, minutes: 30));
    final today = DateTime(indiaTime.year, indiaTime.month, indiaTime.day);
    final saved = status.trim().toUpperCase();
    final start = startsOn;
    final end = endsOn;
    if (saved == 'COMPLETED' || (end != null && today.isAfter(end))) {
      return 'COMPLETED';
    }
    if (start != null && today.isBefore(start)) return 'UPCOMING';
    if (saved == 'LIVE') return 'LIVE';
    if (start != null && end != null) return 'ONGOING';
    return saved;
  }

  String get currentStatus => statusOn(DateTime.now());
  bool get isLive => currentStatus == 'LIVE';
  bool get isUpcoming => currentStatus == 'UPCOMING';
  bool get isCompleted => currentStatus == 'COMPLETED';

  String get scheduleLabel {
    final format = DateFormat('d MMM yyyy', 'en_US');
    final start = startsOn;
    final end = endsOn;
    if (start == null) return startDate;
    if (end == null || start == end) return format.format(start);
    return [DateFormat('d MMM', 'en_US').format(start), format.format(end)]
        .join(' ? ');
  }

  factory TournamentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return TournamentModel.fromMap(data, id: doc.id);
  }

  factory TournamentModel.fromMap(Map<String, dynamic> map, {String? id}) {
    final rawStages = map['stages'] as List<dynamic>? ?? [];
    final stagesList = rawStages
        .map((e) =>
            TournamentStageModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();

    final rawTeams = map['participating_team_ids'] as List<dynamic>? ??
        map['participatingTeamIds'] as List<dynamic>? ??
        [];
    final teamIds = rawTeams.map((e) => e.toString()).toList();

    int parsedYear = 2026;
    if (map['year'] != null) {
      if (map['year'] is int) {
        parsedYear = map['year'];
      } else {
        parsedYear = int.tryParse('${map['year']}') ?? 2026;
      }
    }

    return TournamentModel(
      id: id ?? map['id'] ?? '',
      name: map['name'] ?? '',
      year: parsedYear,
      tier: map['tier'] ?? 'S-Tier',
      organizer: map['organizer'] ?? '',
      organizerLogoUrl:
          map['organizer_logo_url'] ?? map['organizerLogoUrl'] ?? '',
      status: map['status'] ?? 'UPCOMING',
      startDate: map['start_date'] ?? map['startDate'] ?? '',
      endDate: map['end_date'] ?? map['endDate'] ?? '',
      venue: map['venue'] ?? '',
      totalPrize: map['total_prize'] ?? map['totalPrize'] ?? '₹0',
      liveStreamUrl: map['live_stream_url'] ?? map['liveStreamUrl'] ?? '',
      bannerUrl: map['banner_url'] ?? map['bannerUrl'] ?? '',
      winnerTeam: map['winner_team'] ?? map['winnerTeam'] ?? '',
      sourceUrl: map['source_url'] ?? '',
      runnerUpTeam: map['runner_up_team'] ?? map['runnerUpTeam'] ?? '',
      formatSummary: map['format_summary'] ?? map['formatSummary'] ?? '',
      stages: stagesList,
      participatingTeamIds: teamIds,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'year': year,
      'tier': tier,
      'organizer': organizer,
      'organizer_logo_url': organizerLogoUrl,
      'status': status,
      'start_date': startDate,
      'end_date': endDate,
      'venue': venue,
      'total_prize': totalPrize,
      'live_stream_url': liveStreamUrl,
      'banner_url': bannerUrl,
      'winner_team': winnerTeam,
      'runner_up_team': runnerUpTeam,
      'source_url': sourceUrl,
      'format_summary': formatSummary,
      'stages': stages.map((s) => s.toMap()).toList(),
      'participating_team_ids': participatingTeamIds,
    };
  }

  @override
  List<Object?> get props => [
        id,
        name,
        year,
        tier,
        organizer,
        organizerLogoUrl,
        status,
        startDate,
        endDate,
        venue,
        totalPrize,
        liveStreamUrl,
        bannerUrl,
        winnerTeam,
        runnerUpTeam,
        sourceUrl,
        formatSummary,
        stages,
        participatingTeamIds,
      ];
}
