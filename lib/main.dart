import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'core/theme/app_theme.dart';
import 'features/journal/domain/models/journal_entry.dart';
import 'features/onboarding/presentation/screens/splash_screen.dart';
import 'features/player/presentation/providers/player_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.example.serena.audio',
    androidNotificationChannelName: 'Serena Background Audio',
    androidNotificationOngoing: true,
    androidNotificationIcon: 'mipmap/launcher_icon',
  );
  
  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(JournalEntryAdapter());
  
  // Open Boxes
  await Hive.openBox<JournalEntry>('journal');
  await Hive.openBox('settings'); // For last session state
  
  runApp(
    const ProviderScope(
      child: SerenaApp(),
    ),
  );
}

class SerenaApp extends ConsumerStatefulWidget {
  const SerenaApp({super.key});

  @override
  ConsumerState<SerenaApp> createState() => _SerenaAppState();
}

class _SerenaAppState extends ConsumerState<SerenaApp> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onStateChange: _onStateChange,
    );
  }

  void _onStateChange(AppLifecycleState state) {
    // Only handle if player is active
    ref.read(sessionPlayerProvider.notifier).handleLifecycle(state);
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Serena',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
