import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ambience/domain/models/ambience.dart';
import '../../../journal/presentation/screens/reflection_screen.dart';
import 'package:flutter/services.dart';
import '../providers/player_providers.dart';

class SessionPlayerScreen extends ConsumerStatefulWidget {
  final Ambience ambience;

  const SessionPlayerScreen({
    super.key,
    required this.ambience,
  });

  @override
  ConsumerState<SessionPlayerScreen> createState() => _SessionPlayerScreenState();
}

class _SessionPlayerScreenState extends ConsumerState<SessionPlayerScreen> with SingleTickerProviderStateMixin {
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat(reverse: true);

    _breathingAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _breathingController,
        curve: Curves.easeInOut,
      ),
    );

    // Start session
    Future.microtask(() {
      ref.read(sessionPlayerProvider.notifier).startSession(widget.ambience);
    });
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionState = ref.watch(sessionPlayerProvider);

    // Use ref.listen for navigation to prevent build-time navigation bugs
    ref.listen(sessionPlayerProvider.select((s) => s.isCompleted), (previous, next) {
      if (next == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ReflectionScreen(ambience: widget.ambience),
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Image with Blur
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.network(
                widget.ambience.imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    ref.read(sessionPlayerProvider.notifier).endSession();
                                    Navigator.pop(context);
                                  },
                                ),
                                Text(
                                  'Meditation',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.textFaded,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                const SizedBox(width: 48), // Spacer for balance
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          Text(
                            sessionState.ambience?.title ?? widget.ambience.title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${(sessionState.remainingSeconds ~/ 60).toString().padLeft(2, '0')}:${(sessionState.remainingSeconds % 60).toString().padLeft(2, '0')}',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: AppColors.textHeadline,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Seek Bar
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 48),
                            child: Column(
                              children: [
                                SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 4,
                                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                                    activeTrackColor: AppColors.primary,
                                    inactiveTrackColor: AppColors.primary.withValues(alpha: 0.1),
                                    thumbColor: AppColors.primary,
                                  ),
                                  child: Slider(
                                    value: sessionState.currentPosition.inSeconds.toDouble(),
                                    max: 300, // Assets are looped, but we show a 5-min window for seeking
                                    onChanged: (value) {
                                      ref.read(sessionPlayerProvider.notifier).seek(Duration(seconds: value.toInt()));
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _formatDuration(sessionState.currentPosition),
                                        style: const TextStyle(fontSize: 12, color: AppColors.textFaded),
                                      ),
                                      const Text(
                                        'Looping',
                                        style: TextStyle(fontSize: 12, color: AppColors.textFaded),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),
                          
                          // Pulse Animation
                          Stack(
                            alignment: Alignment.center,
                            clipBehavior: Clip.none,
                            children: [
                              ScaleTransition(
                                scale: _breathingAnimation,
                                child: Container(
                                  width: 200,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primary.withValues(alpha: 0.05),
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 120,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            AppColors.primary,
                                            AppColors.primary.withValues(alpha: 0.7),
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.primary.withValues(alpha: 0.3),
                                            blurRadius: 20,
                                            spreadRadius: 5,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.spa,
                                        size: 56,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: -60,
                                child: AnimatedBuilder(
                                  animation: _breathingController,
                                  builder: (context, child) {
                                    final text = _breathingController.status == AnimationStatus.reverse ? 'EXHALE' : 'INHALE';
                                    return Text(
                                      text,
                                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w300,
                                        letterSpacing: 8.0,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 80),
                          
                          const Spacer(),
                          
                          // Controls
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.skip_previous, size: 36),
                                color: AppColors.primary,
                                onPressed: () {
                                  HapticFeedback.lightImpact();
                                  ref.read(sessionPlayerProvider.notifier).skipPrevious();
                                },
                              ),
                              const SizedBox(width: 24),
                              _ControlCircle(
                                icon: sessionState.isPlaying ? Icons.pause : Icons.play_arrow,
                                onTap: () {
                                  HapticFeedback.mediumImpact();
                                  ref.read(sessionPlayerProvider.notifier).togglePlay();
                                },
                              ),
                              const SizedBox(width: 24),
                              IconButton(
                                icon: const Icon(Icons.skip_next, size: 36),
                                color: AppColors.primary,
                                onPressed: () {
                                  HapticFeedback.lightImpact();
                                  ref.read(sessionPlayerProvider.notifier).skipNext();
                                },
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 48),
                          
                          TextButton(
                            onPressed: () => _confirmEndSession(context, ref),
                            child: Text(
                              'END SESSION',
                              style: TextStyle(
                                color: AppColors.textFaded,
                                letterSpacing: 2.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String minutes = duration.inMinutes.toString().padLeft(2, '0');
    String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _confirmEndSession(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Session?'),
        content: const Text('Are you sure you want to end your meditation session?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(sessionPlayerProvider.notifier).endSession();
            },
            child: const Text('END', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _ControlCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlCircle({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: 40,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
