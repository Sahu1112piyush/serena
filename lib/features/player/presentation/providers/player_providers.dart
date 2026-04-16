import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:hive/hive.dart';
import '../../../ambience/domain/models/ambience.dart';
import '../../../ambience/presentation/providers/ambience_providers.dart';

part 'player_providers.g.dart';

@riverpod
class SessionPlayer extends _$SessionPlayer {
  late AudioPlayer _audioPlayer;
  Timer? _timer;

  @override
  SessionState build() {
    _audioPlayer = AudioPlayer();

    // Load last session from Hive
    Future.microtask(() => _loadPersistedSession());

    ref.onDispose(() {
      _timer?.cancel();
      _audioPlayer.dispose();
    });
    return const SessionState();
  }

  Future<void> _loadPersistedSession() async {
    final settingsBox = Hive.box('settings');
    final lastAmbienceId = settingsBox.get('lastAmbienceId');
    final remainingSeconds = settingsBox.get('remainingSeconds');

    if (lastAmbienceId != null) {
      final ambiences = await ref.read(ambiencesProvider.future);
      final ambience = ambiences.firstWhere((a) => a.id == lastAmbienceId);
      state = state.copyWith(
        ambience: ambience,
        remainingSeconds: remainingSeconds ?? ambience.durationSeconds,
        totalSeconds: ambience.durationSeconds,
        isCompleted: false,
      );
    }
  }

  Future<void> _persistSession() async {
    if (state.ambience == null) return;
    final settingsBox = Hive.box('settings');
    await settingsBox.put('lastAmbienceId', state.ambience!.id);
    await settingsBox.put('remainingSeconds', state.remainingSeconds);
  }

  Future<void> startSession(Ambience ambience) async {
    final ambiences = await ref.read(ambiencesProvider.future);
    final index = ambiences.indexWhere((a) => a.id == ambience.id);

    if (_audioPlayer.audioSource == null) {
      final source = ConcatenatingAudioSource(
        children: ambiences
            .map(
              (a) => AudioSource.asset(
                a.audioPath,
                tag: MediaItem(
                  id: a.id,
                  album: "Serena Ambiences",
                  title: a.title,
                  artUri: Uri.parse(a.imagePath),
                ),
              ),
            )
            .toList(),
      );
      await _audioPlayer.setAudioSource(source);
      await _audioPlayer.setLoopMode(LoopMode.all);

      // Listen for index changes (from notification or buttons)
      _audioPlayer.currentIndexStream.listen((newIndex) {
        if (newIndex != null && newIndex < ambiences.length) {
          final newAmbience = ambiences[newIndex];
          state = state.copyWith(
            ambience: newAmbience,
            remainingSeconds: newAmbience.durationSeconds,
            totalSeconds: newAmbience.durationSeconds,
            isPlaying: _audioPlayer.playing,
          );
        }
      });

      // Listen for player state changes
      _audioPlayer.playingStream.listen((playing) {
        state = state.copyWith(isPlaying: playing);
        _persistSession();
      });

      // Listen for position changes for progress slider
      _audioPlayer.positionStream.listen((position) {
        state = state.copyWith(currentPosition: position);
      });
    }

    if (index != -1) {
      await _audioPlayer.seek(Duration.zero, index: index);
    }

    state = state.copyWith(
      ambience: ambience,
      isPlaying: true,
      remainingSeconds: ambience.durationSeconds,
      totalSeconds: ambience.durationSeconds,
      isCompleted: false,
    );

    _audioPlayer.play();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.isPlaying) {
        if (state.remainingSeconds > 0) {
          state = state.copyWith(remainingSeconds: state.remainingSeconds - 1);
          if (state.remainingSeconds % 5 == 0) {
            _persistSession(); // Periodically save
          }
        } else {
          endSession();
        }
      }
    });
  }

  void togglePlay() {
    if (state.isPlaying) {
      _audioPlayer.pause();
    } else {
      _audioPlayer.play();
    }
    // state is updated via playingStream listener
  }

  void seek(Duration position) {
    _audioPlayer.seek(position);
  }

  Future<void> skipNext() async {
    await _audioPlayer.seekToNext();
  }

  Future<void> skipPrevious() async {
    await _audioPlayer.seekToPrevious();
  }

  void endSession() {
    _timer?.cancel();
    _audioPlayer.stop();
    state = state.copyWith(isPlaying: false, isCompleted: true);
  }

  // Bonus: Lifecycle handling
  void handleLifecycle(AppLifecycleState lifecycleState) {
    if (state.ambience == null) return;

    if (lifecycleState == AppLifecycleState.paused) {
      _audioPlayer.pause();
      state = state.copyWith(isPlaying: false);
    } else if (lifecycleState == AppLifecycleState.resumed) {
      _audioPlayer.play();
      state = state.copyWith(isPlaying: true);
    }
  }
}

class SessionState {
  final Ambience? ambience;
  final bool isPlaying;
  final int remainingSeconds;
  final int totalSeconds;
  final Duration currentPosition;
  final bool isCompleted;

  const SessionState({
    this.ambience,
    this.isPlaying = false,
    this.remainingSeconds = 0,
    this.totalSeconds = 0,
    this.currentPosition = Duration.zero,
    this.isCompleted = false,
  });

  SessionState copyWith({
    Ambience? ambience,
    bool? isPlaying,
    int? remainingSeconds,
    int? totalSeconds,
    Duration? currentPosition,
    bool? isCompleted,
  }) {
    return SessionState(
      ambience: ambience ?? this.ambience,
      isPlaying: isPlaying ?? this.isPlaying,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      currentPosition: currentPosition ?? this.currentPosition,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
