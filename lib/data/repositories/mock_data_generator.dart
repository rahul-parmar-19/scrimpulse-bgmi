import '../models/match_model.dart';
import '../models/standing_model.dart';
import '../models/team_model.dart';
import '../models/tournament_model.dart';

class MockDataGenerator {
  static const String tournamentId = 'bgis_2026_grand_finals';

  static TournamentModel getTournament([String? id]) {
    final targetId = id ?? tournamentId;
    return getAllTournaments().firstWhere(
      (t) => t.id == targetId,
      orElse: () => getAllTournaments().first,
    );
  }

  static List<TournamentModel> getAllTournaments() {
    return [
      const TournamentModel(
        id: 'bgis_2026_grand_finals',
        name: 'BGIS 2026: GRAND FINALS',
        year: 2026,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'LIVE',
        startDate: 'May 08, 2026',
        endDate: 'May 10, 2026',
        venue: 'Hitex Exhibition Center, Hyderabad',
        totalPrize: '₹3,21,00,000 INR',
        liveStreamUrl: 'https://www.youtube.com/@kraftonindiaesports/live',
        bannerUrl:
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=1200&auto=format&fit=crop',
        winnerTeam: 'IN PROGRESS',
        runnerUpTeam: '',
        formatSummary:
            'Official 10-Point Krafton Matrix (18 Matches across 3 Days)',
        stages: [
          TournamentStageModel(
            stageName: 'Round of 64 & Round of 32',
            dates: 'April 02 - April 14, 2026',
            teamsCount: 64,
            matchesCount: 36,
            qualificationRule: 'Top 32 advance to Quarter Finals',
          ),
          TournamentStageModel(
            stageName: 'Semi Finals Week',
            dates: 'April 22 - April 28, 2026',
            teamsCount: 32,
            matchesCount: 24,
            qualificationRule: 'Top 16 qualify directly to Grand Finals LAN',
          ),
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'May 08 - May 10, 2026',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule:
                'Champion takes ₹1.2 Crore + seed to BMIC International',
          ),
        ],
        participatingTeamIds: [
          'team_xspark',
          'team_godl',
          'team_soul',
          'team_8bit',
          'team_og',
          'team_ge',
          'team_entity',
          'team_carnival',
          'team_medal',
          'team_tamilas'
        ],
      ),
      const TournamentModel(
        id: 'bmps_2026_season',
        name: 'BMPS 2026: PRO SERIES',
        year: 2026,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'UPCOMING',
        startDate: 'July 15, 2026',
        endDate: 'August 02, 2026',
        venue: 'Nesco Exhibition Centre, Mumbai',
        totalPrize: '₹4,00,00,000 INR',
        liveStreamUrl: 'https://www.youtube.com/@kraftonindiaesports/live',
        bannerUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=1200&auto=format&fit=crop',
        winnerTeam: '',
        runnerUpTeam: '',
        formatSummary:
            'League Stage (128 Teams) -> Survival Stage -> Grand Finals',
        stages: [
          TournamentStageModel(
            stageName: 'League Stage',
            dates: 'July 15 - July 26, 2026',
            teamsCount: 128,
            matchesCount: 96,
            qualificationRule: 'Top 24 advance to Survival Stage',
          ),
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'July 31 - August 02, 2026',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Winner awarded BMPS Trophy + ₹1.5 Crore',
          ),
        ],
        participatingTeamIds: [
          'team_godl',
          'team_soul',
          'team_xspark',
          'team_entity',
          'team_carnival'
        ],
      ),
      const TournamentModel(
        id: 'bgms_season_5_2026',
        name: 'BGMI MASTERS SERIES: SEASON 5',
        year: 2026,
        tier: 'A-Tier',
        organizer: 'NODWIN Gaming',
        status: 'UPCOMING',
        startDate: 'September 04, 2026',
        endDate: 'September 27, 2026',
        venue: 'NODWIN Studios, Delhi NCR',
        totalPrize: '₹2,50,00,000 INR',
        liveStreamUrl: 'https://www.youtube.com/@nodwingaming/live',
        bannerUrl:
            'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=1200&auto=format&fit=crop',
        winnerTeam: '',
        runnerUpTeam: '',
        formatSummary: 'Televised Daily League on Star Sports + Grand Finals',
        stages: [
          TournamentStageModel(
            stageName: 'Opening Week & League',
            dates: 'September 04 - September 20, 2026',
            teamsCount: 24,
            matchesCount: 60,
            qualificationRule: 'Top 16 reach Grand Finals',
          ),
          TournamentStageModel(
            stageName: 'Grand Finals',
            dates: 'September 25 - September 27, 2026',
            teamsCount: 16,
            matchesCount: 12,
            qualificationRule: 'Champion takes ₹1 Crore',
          ),
        ],
        participatingTeamIds: [
          'team_xspark',
          'team_godl',
          'team_soul',
          'team_8bit',
          'team_og'
        ],
      ),
      const TournamentModel(
        id: 'bmsd_2026',
        name: 'BGMI SHOWDOWN 2026',
        year: 2026,
        tier: 'A-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'February 14, 2026',
        endDate: 'February 16, 2026',
        venue: 'Online Invitee LAN',
        totalPrize: '₹1,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=1200&auto=format&fit=crop',
        winnerTeam: 'GodLike Esports',
        runnerUpTeam: 'iQOO SouL',
        formatSummary: 'Fast-paced 16-Team Invitational over 3 Matchdays',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals',
            dates: 'February 14 - February 16, 2026',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: GodLike Esports',
          ),
        ],
        participatingTeamIds: [
          'team_godl',
          'team_soul',
          'team_xspark',
          'team_entity',
          'team_carnival'
        ],
      ),
      const TournamentModel(
        id: 'bgis_2025_grand_finals',
        name: 'BGIS 2025: GRAND FINALS',
        year: 2025,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'June 27, 2025',
        endDate: 'June 29, 2025',
        venue: 'Hitex Exhibition Center, Hyderabad',
        totalPrize: '₹3,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200&auto=format&fit=crop',
        winnerTeam: 'Team XSpark',
        runnerUpTeam: 'Global Esports',
        formatSummary:
            'The Grind -> Rounds 1 to 4 -> Semis -> Grand Finals LAN',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'June 27 - June 29, 2025',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: Team XSpark',
          ),
        ],
        participatingTeamIds: [
          'team_xspark',
          'team_ge',
          'team_godl',
          'team_soul',
          'team_8bit'
        ],
      ),
      const TournamentModel(
        id: 'bmps_2025_grand_finals',
        name: 'BMPS 2025: PRO SERIES',
        year: 2025,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'September 26, 2025',
        endDate: 'September 28, 2025',
        venue: 'Kochi Indoor Stadium, Kerala',
        totalPrize: '₹4,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=1200&auto=format&fit=crop',
        winnerTeam: 'iQOO SouL',
        runnerUpTeam: 'Team XSpark',
        formatSummary: 'Round-Robin League into 3-Day Grand Finals',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'September 26 - September 28, 2025',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: iQOO SouL',
          ),
        ],
        participatingTeamIds: [
          'team_soul',
          'team_xspark',
          'team_godl',
          'team_og',
          'team_entity'
        ],
      ),
      const TournamentModel(
        id: 'bgis_2024_grand_finals',
        name: 'BGIS 2024: GRAND FINALS',
        year: 2024,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'June 28, 2024',
        endDate: 'June 30, 2024',
        venue: 'Hitex Exhibition Center, Hyderabad',
        totalPrize: '₹2,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1563089145-599997674d42?w=1200&auto=format&fit=crop',
        winnerTeam: 'Team XSpark',
        runnerUpTeam: 'Global Esports',
        formatSummary: 'BGIS 2024 Finals featuring 16 Qualified Teams',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'June 28 - June 30, 2024',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: Team XSpark',
          ),
        ],
        participatingTeamIds: [
          'team_xspark',
          'team_ge',
          'team_soul',
          'team_godl'
        ],
      ),
      const TournamentModel(
        id: 'bmps_2024_season',
        name: 'BMPS 2024: PRO SERIES',
        year: 2024,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'September 27, 2024',
        endDate: 'September 29, 2024',
        venue: 'Adlux Exhibition Centre, Kochi',
        totalPrize: '₹2,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=1200&auto=format&fit=crop',
        winnerTeam: 'Team SouL',
        runnerUpTeam: 'GodLike Esports',
        formatSummary: '16 Teams LAN Finals',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'September 27 - September 29, 2024',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: Team SouL',
          ),
        ],
        participatingTeamIds: [
          'team_soul',
          'team_godl',
          'team_xspark',
          'team_entity'
        ],
      ),
      const TournamentModel(
        id: 'bgis_2023_grand_finals',
        name: 'BGIS 2023: THE GRIND & FINALS',
        year: 2023,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'October 12, 2023',
        endDate: 'October 15, 2023',
        venue: 'Sardar Vallabhbhai Patel Stadium, Mumbai',
        totalPrize: '₹2,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200&auto=format&fit=crop',
        winnerTeam: 'Gladiators Esports',
        runnerUpTeam: 'Big Brother Esports',
        formatSummary: 'Inaugural post-unban BGMI National Major',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals LAN',
            dates: 'October 12 - October 15, 2023',
            teamsCount: 16,
            matchesCount: 18,
            qualificationRule: 'Champion: Gladiators Esports',
          ),
        ],
        participatingTeamIds: [
          'team_godl',
          'team_soul',
          'team_xspark',
          'team_8bit'
        ],
      ),
      const TournamentModel(
        id: 'bmps_season_1_2022',
        name: 'BMPS 2022: SEASON 1',
        year: 2022,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'June 09, 2022',
        endDate: 'June 12, 2022',
        venue: 'Online Studio Broadcast',
        totalPrize: '₹2,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=1200&auto=format&fit=crop',
        winnerTeam: 'Team SouL',
        runnerUpTeam: 'OR Esports',
        formatSummary:
            'Historic Season 1 of Battlegrounds Mobile India Pro Series',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals',
            dates: 'June 09 - June 12, 2022',
            teamsCount: 16,
            matchesCount: 24,
            qualificationRule: 'Champion: Team SouL',
          ),
        ],
        participatingTeamIds: [
          'team_soul',
          'team_godl',
          'team_8bit',
          'team_ge'
        ],
      ),
      const TournamentModel(
        id: 'bgis_2021_inaugural',
        name: 'BGIS 2021: INAUGURAL CHAMPIONSHIP',
        year: 2021,
        tier: 'S-Tier',
        organizer: 'KRAFTON',
        status: 'COMPLETED',
        startDate: 'January 13, 2022',
        endDate: 'January 16, 2022',
        venue: 'Online Championship',
        totalPrize: '₹1,00,00,000 INR',
        liveStreamUrl: '',
        bannerUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=1200&auto=format&fit=crop',
        winnerTeam: 'Skylightz Gaming',
        runnerUpTeam: 'TSM India',
        formatSummary:
            'First official Krafton BGMI tournament following the July 2021 launch',
        stages: [
          TournamentStageModel(
            stageName: 'Grand Finals',
            dates: 'January 13 - January 16, 2022',
            teamsCount: 16,
            matchesCount: 24,
            qualificationRule: 'Champion: Skylightz Gaming',
          ),
        ],
        participatingTeamIds: [
          'team_godl',
          'team_soul',
          'team_xspark',
          'team_8bit'
        ],
      ),
    ];
  }

  static List<StandingModel> getStandings([String? id]) {
    final tourneyId = id ?? tournamentId;
    return [
      StandingModel(
        id: '${tourneyId}_std_1',
        tournamentId: tourneyId,
        rank: 1,
        teamId: 'team_xspark',
        teamName: 'Team XSpark',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 4,
        placementPoints: 68,
        killPoints: 94,
        totalPoints: 162,
      ),
      StandingModel(
        id: '${tourneyId}_std_2',
        tournamentId: tourneyId,
        rank: 2,
        teamId: 'team_godl',
        teamName: 'GodLike Esports',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 3,
        placementPoints: 58,
        killPoints: 89,
        totalPoints: 147,
      ),
      StandingModel(
        id: '${tourneyId}_std_3',
        tournamentId: tourneyId,
        rank: 3,
        teamId: 'team_soul',
        teamName: 'iQOO SouL',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 2,
        placementPoints: 52,
        killPoints: 84,
        totalPoints: 136,
      ),
      StandingModel(
        id: '${tourneyId}_std_4',
        tournamentId: tourneyId,
        rank: 4,
        teamId: 'team_8bit',
        teamName: 'iQOO 8Bit',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1563089145-599997674d42?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 2,
        placementPoints: 46,
        killPoints: 75,
        totalPoints: 121,
      ),
      StandingModel(
        id: '${tourneyId}_std_5',
        tournamentId: tourneyId,
        rank: 5,
        teamId: 'team_og',
        teamName: 'Orangutan Esports',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 1,
        placementPoints: 42,
        killPoints: 71,
        totalPoints: 113,
      ),
      StandingModel(
        id: '${tourneyId}_std_6',
        tournamentId: tourneyId,
        rank: 6,
        teamId: 'team_entity',
        teamName: 'Entity Gaming',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1563089145-599997674d42?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 1,
        placementPoints: 38,
        killPoints: 68,
        totalPoints: 106,
      ),
      StandingModel(
        id: '${tourneyId}_std_7',
        tournamentId: tourneyId,
        rank: 7,
        teamId: 'team_carnival',
        teamName: 'Carnival Gaming',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 1,
        placementPoints: 34,
        killPoints: 65,
        totalPoints: 99,
      ),
      StandingModel(
        id: '${tourneyId}_std_8',
        tournamentId: tourneyId,
        rank: 8,
        teamId: 'team_ge',
        teamName: 'Global Esports',
        teamLogoUrl:
            'https://images.unsplash.com/photo-1579546929662-711aa81148cf?w=100&auto=format&fit=crop&q=60',
        matchesPlayed: 15,
        wwcdCount: 1,
        placementPoints: 32,
        killPoints: 62,
        totalPoints: 94,
      ),
    ];
  }

  static List<MatchModel> getMatches([String? id]) {
    final tourneyId = id ?? tournamentId;
    return [
      MatchModel(
        matchId: '${tourneyId}_match_13',
        tournamentId: tourneyId,
        matchNumber: 13,
        mapName: 'Erangel',
        groupInfo: 'Grand Finals - Match 13',
        startTime: DateTime.now().subtract(const Duration(minutes: 15)),
        isLive: true,
        winnerTeam: 'IN PROGRESS',
      ),
      MatchModel(
        matchId: '${tourneyId}_match_14',
        tournamentId: tourneyId,
        matchNumber: 14,
        mapName: 'Miramar',
        groupInfo: 'Grand Finals - Match 14',
        startTime: DateTime.now().add(const Duration(minutes: 30)),
        isLive: false,
        winnerTeam: '',
      ),
      MatchModel(
        matchId: '${tourneyId}_match_15',
        tournamentId: tourneyId,
        matchNumber: 15,
        mapName: 'Sanhok',
        groupInfo: 'Grand Finals - Match 15',
        startTime: DateTime.now().add(const Duration(minutes: 75)),
        isLive: false,
        winnerTeam: '',
      ),
      MatchModel(
        matchId: '${tourneyId}_match_16',
        tournamentId: tourneyId,
        matchNumber: 16,
        mapName: 'Rondo',
        groupInfo: 'Grand Finals - Match 16',
        startTime: DateTime.now().add(const Duration(minutes: 120)),
        isLive: false,
        winnerTeam: '',
      ),
    ];
  }

  static List<TeamModel> getTeams() {
    return const [
      TeamModel(
        teamId: 'team_godl',
        teamName: 'GodLike Esports',
        tag: 'GodL',
        logoUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2018,
        totalTrophies: 7,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bmps_2026_season',
          'bmsd_2026',
          'bmps_2025_grand_finals',
          'bgis_2021_inaugural'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Manya',
              realName: 'Mohammad Raja',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 28,
              kdRatio: 1.87),
          PlayerModel(
              playerName: 'ADMINO',
              realName: 'Subham Kamat',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 35,
              kdRatio: 2.50),
          PlayerModel(
              playerName: 'Spower',
              realName: 'Rudra B',
              role: 'Star Assaulter',
              joinedDate: '2024',
              totalKills: 38,
              kdRatio: 2.71),
          PlayerModel(
              playerName: 'Saumay',
              realName: 'Saumay Rao',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 26,
              kdRatio: 1.86),
          PlayerModel(
              playerName: 'Godz',
              realName: 'Praveen K',
              role: 'Support / Assaulter',
              joinedDate: '2025',
              totalKills: 20,
              kdRatio: 1.43),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Jonathan',
              realName: 'Jonathan Jude Amaral',
              role: 'Star Fragger',
              tenure: '2021 - 2025',
              leftToTeam: 'Content Creator / Streamer'),
          PastPlayerModel(
              playerName: 'Neyoo',
              realName: 'Suraj Majumdar',
              role: 'Entry Fragger',
              tenure: '2021 - 2023',
              leftToTeam: 'Carnival Gaming'),
          PastPlayerModel(
              playerName: 'Zgod',
              realName: 'Abhishek Choudhary',
              role: 'Support',
              tenure: '2021 - 2024',
              leftToTeam: 'Medal Esports'),
          PastPlayerModel(
              playerName: 'ClutchGod',
              realName: 'Vivek Aabhas',
              role: 'IGL',
              tenure: '2021 - 2023',
              leftToTeam: 'Gujarat Tigers'),
          PastPlayerModel(
              playerName: 'Shadow',
              realName: 'Sohail Shaikh',
              role: 'IGL',
              tenure: '2022 - 2023',
              leftToTeam: 'Revenant XSpark'),
          PastPlayerModel(
              playerName: 'Ghatak',
              realName: 'Abhijeet Andhare',
              role: 'Coach / Leader',
              tenure: '2021 - 2023',
              leftToTeam: 'Entity Gaming'),
        ],
      ),
      TeamModel(
        teamId: 'team_soul',
        teamName: 'iQOO SouL',
        tag: 'SouL',
        logoUrl:
            'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2019,
        totalTrophies: 9,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bmps_2026_season',
          'bmps_2025_grand_finals',
          'bmps_2024_season',
          'bmps_season_1_2022'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Nakul',
              realName: 'Nakul Sharma',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 26,
              kdRatio: 1.73),
          PlayerModel(
              playerName: 'Goblin',
              realName: 'Harsh Paudwal',
              role: 'Star Assaulter',
              joinedDate: '2024',
              totalKills: 35,
              kdRatio: 2.50),
          PlayerModel(
              playerName: 'Joker',
              realName: 'Khush Singh',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 18,
              kdRatio: 1.20),
          PlayerModel(
              playerName: 'Thunder',
              realName: 'Divyansh Singh',
              role: 'Assaulter',
              joinedDate: '2025',
              totalKills: 22,
              kdRatio: 1.47),
          PlayerModel(
              playerName: 'Legit',
              realName: 'Shubham Kumar',
              role: 'Fragger',
              joinedDate: '2025',
              totalKills: 24,
              kdRatio: 1.60),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Mortal',
              realName: 'Naman Mathur',
              role: 'Legendary IGL / Owner',
              tenure: '2019 - 2022',
              leftToTeam: 'S8UL Founder / Streamer'),
          PastPlayerModel(
              playerName: 'Scout',
              realName: 'Tanmay Singh',
              role: 'Star Assaulter',
              tenure: '2021 - 2022',
              leftToTeam: 'Team XSpark'),
          PastPlayerModel(
              playerName: 'Omega',
              realName: 'Sahil Jakhar',
              role: 'IGL',
              tenure: '2022 - 2023',
              leftToTeam: 'Carnival Gaming'),
          PastPlayerModel(
              playerName: 'Akshat',
              realName: 'Akshat Goel',
              role: 'Assaulter',
              tenure: '2022 - 2023',
              leftToTeam: 'Carnival Gaming'),
          PastPlayerModel(
              playerName: 'Hector',
              realName: 'Sohail Shaikh',
              role: 'Support',
              tenure: '2022 - 2023',
              leftToTeam: 'Carnival Gaming'),
          PastPlayerModel(
              playerName: 'Spower',
              realName: 'Rudra B',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'Manya',
              realName: 'Mohammad Raja',
              role: 'IGL',
              tenure: '2024 - 2024',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'Rony',
              realName: 'Rony Pathak',
              role: 'Support',
              tenure: '2024 - 2025',
              leftToTeam: 'Free Agent'),
        ],
      ),
      TeamModel(
        teamId: 'team_xspark',
        teamName: 'Revenant XSpark',
        tag: 'Tx',
        logoUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2020,
        totalTrophies: 6,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bgis_2025_grand_finals',
          'bgis_2024_grand_finals',
          'bgms_season_3_2024'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Shadow',
              realName: 'Sohail Shaikh',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 25,
              kdRatio: 1.67),
          PlayerModel(
              playerName: 'Spraygod',
              realName: 'Harsh Malik',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 34,
              kdRatio: 2.43),
          PlayerModel(
              playerName: 'Sarang',
              realName: 'Sarangajyoti Deka',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 28,
              kdRatio: 1.87),
          PlayerModel(
              playerName: 'NinjaJOD',
              realName: 'Shubham Ranjan Sahoo',
              role: 'Star Fragger',
              joinedDate: '2024',
              totalKills: 38,
              kdRatio: 2.71),
          PlayerModel(
              playerName: 'Phoenix',
              realName: 'Ankit Sharma',
              role: 'Support',
              joinedDate: '2025',
              totalKills: 17,
              kdRatio: 1.13),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Scout',
              realName: 'Tanmay Singh',
              role: 'Owner / Assaulter',
              tenure: '2020 - 2024',
              leftToTeam: 'Owner / Streamer'),
          PastPlayerModel(
              playerName: 'Punkk',
              realName: 'Manmeet Singh',
              role: 'IGL',
              tenure: '2023 - 2024',
              leftToTeam: 'Reckoning Esports'),
          PastPlayerModel(
              playerName: 'Aditya',
              realName: 'Aditya Mathe',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'Gill',
              realName: 'Arshpreet Gill',
              role: 'Sniper',
              tenure: '2021 - 2022',
              leftToTeam: 'Retired'),
          PastPlayerModel(
              playerName: 'Mavi',
              realName: 'Harmandeep Singh',
              role: 'IGL',
              tenure: '2021 - 2022',
              leftToTeam: 'Global Esports'),
        ],
      ),
      TeamModel(
        teamId: 'team_entity',
        teamName: 'Entity Gaming',
        tag: 'ENT',
        logoUrl:
            'https://images.unsplash.com/photo-1563089145-599997674d42?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2019,
        totalTrophies: 5,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bmsd_2026',
          'bgis_2024_grand_finals'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Saumraj',
              realName: 'Saumya Raj',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 25,
              kdRatio: 1.78),
          PlayerModel(
              playerName: 'Troghn',
              realName: 'Arunav Roy',
              role: 'Star Assaulter',
              joinedDate: '2024',
              totalKills: 32,
              kdRatio: 2.29),
          PlayerModel(
              playerName: 'Secret',
              realName: 'Kshitij Sharma',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 23,
              kdRatio: 1.64),
          PlayerModel(
              playerName: 'Aquanox',
              realName: 'Mohammad Abdul',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 16,
              kdRatio: 1.14),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Ghatak',
              realName: 'Abhijeet Andhare',
              role: 'Captain',
              tenure: '2019 - 2021',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'Jonathan',
              realName: 'Jonathan Jude Amaral',
              role: 'Fragger',
              tenure: '2019 - 2021',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'Neyoo',
              realName: 'Suraj Majumdar',
              role: 'Assaulter',
              tenure: '2019 - 2021',
              leftToTeam: 'GodLike Esports'),
          PastPlayerModel(
              playerName: 'GamlaBoy',
              realName: 'Praveen',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'Team Zero'),
          PastPlayerModel(
              playerName: 'Pukar',
              realName: 'Pukar Singla',
              role: 'IGL',
              tenure: '2023 - 2024',
              leftToTeam: 'Orangutan'),
        ],
      ),
      TeamModel(
        teamId: 'team_carnival',
        teamName: 'Carnival Gaming',
        tag: 'CG',
        logoUrl:
            'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2024,
        totalTrophies: 3,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bmps_2025_grand_finals',
          'bgms_season_4_2025'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Omega',
              realName: 'Sahil Jakhar',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 20,
              kdRatio: 1.33),
          PlayerModel(
              playerName: 'Akshat',
              realName: 'Akshat Goel',
              role: 'Star Assaulter',
              joinedDate: '2024',
              totalKills: 32,
              kdRatio: 2.29),
          PlayerModel(
              playerName: 'Hector',
              realName: 'Sohail Shaikh',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 16,
              kdRatio: 1.14),
          PlayerModel(
              playerName: 'Neyoo',
              realName: 'Suraj Majumdar',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 24,
              kdRatio: 1.71),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Goblin',
              realName: 'Harsh Paudwal',
              role: 'Assaulter',
              tenure: '2024 - 2024',
              leftToTeam: 'iQOO SouL'),
          PastPlayerModel(
              playerName: 'Shogun',
              realName: 'Tanmay Kumar',
              role: 'Assaulter',
              tenure: '2024 - 2025',
              leftToTeam: 'Free Agent'),
        ],
      ),
      TeamModel(
        teamId: 'team_og',
        teamName: 'Orangutan Esports',
        tag: 'OG',
        logoUrl:
            'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2021,
        totalTrophies: 4,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bmps_2025_grand_finals',
          'bgms_season_3_2024'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Aaru',
              realName: 'Ankit Kumar',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 22,
              kdRatio: 1.47),
          PlayerModel(
              playerName: 'AKop',
              realName: 'Ankit Shukla',
              role: 'Assaulter',
              joinedDate: '2023',
              totalKills: 31,
              kdRatio: 2.21),
          PlayerModel(
              playerName: 'WizzGOD',
              realName: 'Faraz Khan',
              role: 'Assaulter',
              joinedDate: '2023',
              totalKills: 27,
              kdRatio: 1.93),
          PlayerModel(
              playerName: 'Attanki',
              realName: 'Ritesh Shah',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 16,
              kdRatio: 1.14),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Ash',
              realName: 'Sohail',
              role: 'IGL',
              tenure: '2022 - 2023',
              leftToTeam: 'Reckoning'),
          PastPlayerModel(
              playerName: 'Believe',
              realName: 'Tanmay',
              role: 'Assaulter',
              tenure: '2022 - 2023',
              leftToTeam: 'Blind Esports'),
          PastPlayerModel(
              playerName: 'Drigger',
              realName: 'Shubham',
              role: 'Support',
              tenure: '2023 - 2024',
              leftToTeam: 'Retired'),
        ],
      ),
      TeamModel(
        teamId: 'team_8bit',
        teamName: 'iQOO 8Bit',
        tag: '8Bit',
        logoUrl:
            'https://images.unsplash.com/photo-1563089145-599997674d42?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2019,
        totalTrophies: 3,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bgis_2025_grand_finals',
          'bmps_2024_season'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Saumraj',
              realName: 'Saumya Raj',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 24,
              kdRatio: 1.71),
          PlayerModel(
              playerName: 'Juicy',
              realName: 'Nikhil Dawar',
              role: 'Assaulter',
              joinedDate: '2023',
              totalKills: 26,
              kdRatio: 1.86),
          PlayerModel(
              playerName: 'Mac',
              realName: 'Anubhav Kumar',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 21,
              kdRatio: 1.50),
          PlayerModel(
              playerName: 'Mighty',
              realName: 'Akash Sharma',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 14,
              kdRatio: 1.00),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Madman',
              realName: 'Aditya',
              role: 'Assaulter',
              tenure: '2022 - 2023',
              leftToTeam: 'Revenant'),
          PastPlayerModel(
              playerName: 'Beast',
              realName: 'Kartik',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'Global Esports'),
          PastPlayerModel(
              playerName: 'Regaltos',
              realName: 'Parv Singh',
              role: 'Legend / Assaulter',
              tenure: '2021 - 2022',
              leftToTeam: 'Streamer / S8UL'),
        ],
      ),
      TeamModel(
        teamId: 'team_ge',
        teamName: 'Global Esports',
        tag: 'GE',
        logoUrl:
            'https://images.unsplash.com/photo-1579546929662-711aa81148cf?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2019,
        totalTrophies: 4,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bgis_2025_grand_finals',
          'bgis_2024_grand_finals',
          'bgms_season_1_2022'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'Mavi',
              realName: 'Harmandeep Singh',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 19,
              kdRatio: 1.36),
          PlayerModel(
              playerName: 'Beast',
              realName: 'Kartik',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 24,
              kdRatio: 1.71),
          PlayerModel(
              playerName: 'Slug',
              realName: 'Sanjay Kumar',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 15,
              kdRatio: 1.07),
          PlayerModel(
              playerName: 'Arcadius',
              realName: 'Abhishek Roy',
              role: 'Assaulter',
              joinedDate: '2025',
              totalKills: 22,
              kdRatio: 1.57),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'NinjaJOD',
              realName: 'Shubham Ranjan',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'Team XSpark'),
          PastPlayerModel(
              playerName: 'Sensei',
              realName: 'Deepak Negi',
              role: 'IGL',
              tenure: '2022 - 2023',
              leftToTeam: 'Blind Esports'),
          PastPlayerModel(
              playerName: 'Mayavi',
              realName: 'Rahul',
              role: 'Coach',
              tenure: '2022 - 2024',
              leftToTeam: 'Analyst'),
        ],
      ),
      TeamModel(
        teamId: 'team_medal',
        teamName: 'Medal Esports',
        tag: 'MEDAL',
        logoUrl:
            'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2022,
        totalTrophies: 2,
        tournamentsPlayed: ['bgis_2026_grand_finals', 'bmps_2025_grand_finals'],
        activeRoster: [
          PlayerModel(
              playerName: 'Paradox',
              realName: 'Prakhar Saxena',
              role: 'IGL',
              joinedDate: '2024',
              totalKills: 21,
              kdRatio: 1.50),
          PlayerModel(
              playerName: 'Topg',
              realName: 'Tarun Singh',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 28,
              kdRatio: 2.00),
          PlayerModel(
              playerName: 'Kyoya',
              realName: 'Kunal Patel',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 25,
              kdRatio: 1.79),
          PlayerModel(
              playerName: 'Sayyam',
              realName: 'Sayyam Jain',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 16,
              kdRatio: 1.14),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Encore',
              realName: 'Rishabh',
              role: 'Assaulter',
              tenure: '2023 - 2024',
              leftToTeam: 'Retired'),
          PastPlayerModel(
              playerName: 'Inzane',
              realName: 'David',
              role: 'Assaulter',
              tenure: '2022 - 2023',
              leftToTeam: 'Free Agent'),
        ],
      ),
      TeamModel(
        teamId: 'team_tamilas',
        teamName: 'Team Tamilas',
        tag: 'TT',
        logoUrl:
            'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=100&auto=format&fit=crop&q=60',
        foundedYear: 2020,
        totalTrophies: 3,
        tournamentsPlayed: [
          'bgis_2026_grand_finals',
          'bgms_season_3_2024',
          'bgis_2024_grand_finals'
        ],
        activeRoster: [
          PlayerModel(
              playerName: 'MrIGL',
              realName: 'Vigneshwaran M',
              role: 'IGL',
              joinedDate: '2023',
              totalKills: 20,
              kdRatio: 1.43),
          PlayerModel(
              playerName: 'Maxy',
              realName: 'Manoj Kumar',
              role: 'Assaulter',
              joinedDate: '2023',
              totalKills: 29,
              kdRatio: 2.07),
          PlayerModel(
              playerName: 'Carry',
              realName: 'Karthik Raja',
              role: 'Assaulter',
              joinedDate: '2024',
              totalKills: 24,
              kdRatio: 1.71),
          PlayerModel(
              playerName: 'Shifu',
              realName: 'Sivaramakrishnan',
              role: 'Support',
              joinedDate: '2024',
              totalKills: 17,
              kdRatio: 1.21),
        ],
        pastRoster: [
          PastPlayerModel(
              playerName: 'Fox',
              realName: 'Suresh',
              role: 'Assaulter',
              tenure: '2022 - 2023',
              leftToTeam: 'Retired'),
          PastPlayerModel(
              playerName: 'Kanna',
              realName: 'Kannan',
              role: 'Support',
              tenure: '2021 - 2022',
              leftToTeam: 'Content Creator'),
        ],
      ),
    ];
  }
}
