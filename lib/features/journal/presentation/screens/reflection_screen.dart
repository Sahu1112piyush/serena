import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ambience/domain/models/ambience.dart';
import '../providers/journal_providers.dart';
import 'history_screen.dart';

class ReflectionScreen extends ConsumerStatefulWidget {
  final Ambience ambience;

  const ReflectionScreen({super.key, required this.ambience});

  @override
  ConsumerState<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends ConsumerState<ReflectionScreen> {
  final _noteController = TextEditingController();
  String _selectedMood = 'Calm';

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What is gently present with you right now?',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 32),

            // Mood Selector
            const Text(
              'Current Mood',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textFaded,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MoodItem(
                  label: 'Calm',
                  isSelected: _selectedMood == 'Calm',
                  color: AppColors.moodCalm,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() => _selectedMood = 'Calm');
                  },
                ),
                _MoodItem(
                  label: 'Grounded',
                  isSelected: _selectedMood == 'Grounded',
                  color: AppColors.moodGrounded,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() => _selectedMood = 'Grounded');
                  },
                ),
                _MoodItem(
                  label: 'Energized',
                  isSelected: _selectedMood == 'Energized',
                  color: AppColors.moodEnergized,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() => _selectedMood = 'Energized');
                  },
                ),
                _MoodItem(
                  label: 'Sleepy',
                  isSelected: _selectedMood == 'Sleepy',
                  color: AppColors.moodSleepy,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() => _selectedMood = 'Sleepy');
                  },
                ),
              ],
            ),

            const SizedBox(height: 48),

            // Note Input
            const Text(
              'Journal Entry',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textFaded,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'Notes on your experience...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.1),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 64),

            ElevatedButton(
              onPressed: () async {
                HapticFeedback.heavyImpact();
                await ref
                    .read(journalListProvider.notifier)
                    .addEntry(
                      ambienceTitle: widget.ambience.title,
                      mood: _selectedMood,
                      note: _noteController.text,
                    );

                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HistoryScreen()),
                    (route) => route.isFirst,
                  );
                }
              },
              child: const Text('Save Reflection'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _MoodItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _MoodItem({
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isSelected ? color : color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: AppColors.primary, width: 2)
                  : null,
            ),
            child: Icon(
              _getIconForMood(label),
              color: isSelected ? AppColors.primary : AppColors.textFaded,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primary : AppColors.textFaded,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForMood(String mood) {
    switch (mood) {
      case 'Calm':
        return Icons.spa;
      case 'Grounded':
        return Icons.self_improvement;
      case 'Energized':
        return Icons.bolt;
      case 'Sleepy':
        return Icons.nights_stay;
      default:
        return Icons.mood;
    }
  }
}
