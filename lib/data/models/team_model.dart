import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class PlayerModel extends Equatable {
  final String playerName;
  final String realName;
  final String
      role; // "IGL", "Assaulter", "Star Assaulter", "Support", "Fragger", "Coach"
  final String joinedDate;
  final String imageUrl;
  final int totalKills;
  final double kdRatio;

  const PlayerModel({
    required this.playerName,
    this.realName = '',
    required this.role,
    this.joinedDate = '',
    this.imageUrl = '',
    this.totalKills = 0,
    this.kdRatio = 0.0,
  });

  factory PlayerModel.fromMap(Map<String, dynamic> map) {
    return PlayerModel(
      playerName: map['player_name'] ?? map['playerName'] ?? 'Player',
      realName: map['real_name'] ?? map['realName'] ?? '',
      role: map['role'] ?? 'Assaulter',
      joinedDate: map['joined_date'] ?? map['joinedDate'] ?? '',
      imageUrl: map['image_url'] ?? map['imageUrl'] ?? '',
      totalKills:
          (map['total_kills'] ?? map['totalKills'] as num?)?.toInt() ?? 0,
      kdRatio: (map['kd_ratio'] ?? map['kdRatio'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'player_name': playerName,
      'real_name': realName,
      'role': role,
      'joined_date': joinedDate,
      'image_url': imageUrl,
      'total_kills': totalKills,
      'kd_ratio': kdRatio,
    };
  }

  @override
  List<Object?> get props =>
      [playerName, realName, role, joinedDate, imageUrl, totalKills, kdRatio];
}

class PastPlayerModel extends Equatable {
  final String playerName;
  final String realName;
  final String role;
  final String tenure; // e.g. "2021 - 2024"
  final String leftToTeam; // e.g. "Team SouL" or "Inactive"
  final String imageUrl;

  const PastPlayerModel({
    required this.playerName,
    this.realName = '',
    this.role = 'Assaulter',
    this.tenure = '',
    this.leftToTeam = '',
    this.imageUrl = '',
  });

  factory PastPlayerModel.fromMap(Map<String, dynamic> map) {
    return PastPlayerModel(
      playerName: map['player_name'] ?? map['playerName'] ?? 'Legend',
      realName: map['real_name'] ?? map['realName'] ?? '',
      role: map['role'] ?? 'Assaulter',
      tenure: map['tenure'] ?? '',
      leftToTeam: map['left_to_team'] ?? map['leftToTeam'] ?? '',
      imageUrl: map['image_url'] ?? map['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'player_name': playerName,
      'real_name': realName,
      'role': role,
      'tenure': tenure,
      'left_to_team': leftToTeam,
      'image_url': imageUrl,
    };
  }

  @override
  List<Object?> get props =>
      [playerName, realName, role, tenure, leftToTeam, imageUrl];
}

class TeamModel extends Equatable {
  final String teamId;
  final String teamName;
  final String tag;
  final String logoUrl;
  final int foundedYear;
  final int totalTrophies;
  final List<PlayerModel> activeRoster;
  final List<PastPlayerModel> pastRoster;
  final List<String> tournamentsPlayed;

  const TeamModel({
    required this.teamId,
    required this.teamName,
    this.tag = '',
    required this.logoUrl,
    this.foundedYear = 0,
    this.totalTrophies = 0,
    required this.activeRoster,
    this.pastRoster = const [],
    this.tournamentsPlayed = const [],
  });

  /// Backward-compatible alias for existing callers
  List<PlayerModel> get roster => activeRoster;

  factory TeamModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return TeamModel.fromMap(data, id: doc.id);
  }

  factory TeamModel.fromMap(Map<String, dynamic> map, {String? id}) {
    // Handle both 'active_roster' and legacy 'roster' keys
    final rawActive = map['active_roster'] as List<dynamic>? ??
        map['roster'] as List<dynamic>? ??
        [];
    final activeList = rawActive
        .map((e) => PlayerModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();

    final rawPast = map['past_roster'] as List<dynamic>? ??
        map['pastRoster'] as List<dynamic>? ??
        [];
    final pastList = rawPast
        .map(
            (e) => PastPlayerModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();

    final rawTourneys = map['tournaments_played'] as List<dynamic>? ??
        map['tournamentsPlayed'] as List<dynamic>? ??
        [];
    final tourneysList = rawTourneys.map((e) => e.toString()).toList();

    int parsedFounded = 0;
    if (map['founded_year'] != null) {
      parsedFounded = (map['founded_year'] as num).toInt();
    } else if (map['foundedYear'] != null) {
      parsedFounded = (map['foundedYear'] as num).toInt();
    }

    int parsedTrophies = 0;
    if (map['total_trophies'] != null) {
      parsedTrophies = (map['total_trophies'] as num).toInt();
    } else if (map['totalTrophies'] != null) {
      parsedTrophies = (map['totalTrophies'] as num).toInt();
    }

    return TeamModel(
      teamId: id ?? map['team_id'] ?? map['teamId'] ?? '',
      teamName: map['team_name'] ?? map['teamName'] ?? 'Unknown Team',
      tag: map['tag'] ?? '',
      logoUrl: (map['logo_url'] ?? map['logoUrl'] ?? '').toString().trim(),
      foundedYear: parsedFounded,
      totalTrophies: parsedTrophies,
      activeRoster: activeList,
      pastRoster: pastList,
      tournamentsPlayed: tourneysList,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'team_name': teamName,
      'tag': tag,
      'logo_url': logoUrl,
      'founded_year': foundedYear,
      'total_trophies': totalTrophies,
      'active_roster': activeRoster.map((p) => p.toMap()).toList(),
      'roster': activeRoster.map((p) => p.toMap()).toList(), // legacy duplicate
      'past_roster': pastRoster.map((p) => p.toMap()).toList(),
      'tournaments_played': tournamentsPlayed,
    };
  }

  @override
  List<Object?> get props => [
        teamId,
        teamName,
        tag,
        logoUrl,
        foundedYear,
        totalTrophies,
        activeRoster,
        pastRoster,
        tournamentsPlayed,
      ];
}
