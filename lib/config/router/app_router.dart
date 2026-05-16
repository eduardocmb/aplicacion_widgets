import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/screens.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      name: HomeScreen.name,
      path: '/',
      builder: (context, state) {
        return HomeScreen();
      },
      routes: <RouteBase>[
      GoRoute(name: ButtonScreen.name, path: '/buttons', builder:(context, state)=>ButtonScreen()),
      GoRoute(name: CardScreens.name, path: '/cards', builder: (context, state) => CardScreens()),
      GoRoute(name: ProgressScreen.name, path: '/progress', builder: (context, state)=>ProgressScreen()),
      GoRoute(name: SnackbarScreen.name, path: '/snackbars', builder: (context, state)=>SnackbarScreen()),
      GoRoute(name: AnimatedScreen.name, path: '/animated', builder: (context, state)=>AnimatedScreen()),
      GoRoute(name: UiControlScreen.name, path: '/ui-controls', builder: (context, state)=>UiControlScreen()),
      GoRoute(name: AppTutorialScreen.name, path: '/tutorial', builder: (context, state)=>AppTutorialScreen()),
      GoRoute(name: InfiniteScrollScreen.name, path: '/infinite-scroll', builder: (context, state)=>InfiniteScrollScreen()),
      GoRoute(name: CounterScreen.name, path: '/counter', builder: (context, state)=>CounterScreen()),
      GoRoute(name: ThemeChangerScreen.name, path: '/themechanger', builder: (context, state)=>ThemeChangerScreen()),
      
    ]
  ),
  ],
);
