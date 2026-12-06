import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrim_pulse/data/models/tournament_model.dart';
import 'package:scrim_pulse/data/repositories/esports_repository.dart';
import 'package:scrim_pulse/presentation/screens/tournaments_hub_screen.dart';
import 'package:scrim_pulse/presentation/screens/tournament_detail_screen.dart';

void main() {
  const event = TournamentModel(
    id: 'test_event',
    name: 'December Finals',
    status: 'UPCOMING',
    startDate: 'December 11, 2026',
    endDate: '2026-12-13',
    totalPrize: '',
  );

  test('Schedule changes status at midnight in India', () {
    expect(event.statusOn(DateTime.utc(2026, 12, 10, 18, 29)), 'UPCOMING');
    expect(event.statusOn(DateTime.utc(2026, 12, 10, 18, 30)), 'ONGOING');
    expect(event.statusOn(DateTime.utc(2026, 12, 13, 18, 30)), 'COMPLETED');
  });

  test('An expired LIVE flag becomes a completed result', () {
    const old = TournamentModel(
      id: 'old',
      name: 'Old final',
      status: 'LIVE',
      endDate: 'May 10, 2026',
      totalPrize: '',
    );
    expect(old.statusOn(DateTime.utc(2026, 12, 6)), 'COMPLETED');
  });

  test('Without Firestore or cached data the repository emits empty lists',
      () async {
    final repository = EsportsRepository();
    expect(await repository.watchTournaments().first, isEmpty);
    expect(await repository.watchStandings('bgis_2026_grand_finals').first,
        isEmpty);
    expect(
        await repository.watchMatches('bgis_2026_grand_finals').first, isEmpty);
    expect(await repository.watchTeams().first, isEmpty);
  });

  testWidgets('Updates show published results when no event is live',
      (tester) async {
    const result = TournamentModel(
      id: 'bmic_2026',
      name: 'BGMI International Cup 2026',
      status: 'COMPLETED',
      totalPrize: '',
      winnerTeam: 'Nongshim RedForce',
    );
    await tester.pumpWidget(const MaterialApp(
      home: TournamentsHubScreen(tournaments: [result]),
    ));

    expect(
        find.text('No confirmed live tournament in the feed'), findsOneWidget);
    expect(find.text('Results & archive'), findsOneWidget);
    expect(find.textContaining('Nongshim RedForce'), findsOneWidget);
  });

  testWidgets('Tournament overview wraps on a narrow phone with large text',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const tournament = TournamentModel(
      id: 'layout_fixture',
      name: 'Chennai Esports Global Championship Grand Finals',
      organizer: 'Skyesports and Sports Development Authority of Tamil Nadu',
      venue: 'Chennai Trade Centre',
      status: 'COMPLETED',
      startDate: '2026-12-11',
      endDate: '2026-12-13',
      totalPrize: '80 lakh in total tournament prizes',
      winnerTeam: 'A team with a long championship name',
      formatSummary: 'Published tournament details.',
    );
    await tester.pumpWidget(RepositoryProvider(
      create: (_) => EsportsRepository(),
      child: MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(1.8)),
          child: child!,
        ),
        home: const TournamentDetailScreen(tournament: tournament),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text(tournament.name), findsOneWidget);
    expect(tester.takeException(), isNull);
    final scrollable =
        tester.state<ScrollableState>(find.byType(Scrollable).first);
    scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(
        find.byWidgetPredicate(
            (widget) => widget is Tab && widget.text == 'Overview',
            skipOffstage: false),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tournament tabs can be revisited after their streams close',
      (tester) async {
    await tester.pumpWidget(RepositoryProvider(
      create: (_) => EsportsRepository(),
      child: const MaterialApp(home: TournamentDetailScreen(tournament: event)),
    ));
    await tester.pumpAndSettle();

    final tabs = tester.widget<TabBar>(find.byType(TabBar));
    for (final index in [1, 3, 1, 2, 0, 2]) {
      tabs.controller!.animateTo(index);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
