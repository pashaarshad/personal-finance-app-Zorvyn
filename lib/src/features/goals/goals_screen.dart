import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../theme/app_colors.dart';
import '../../utils/formatters.dart';
import '../../providers/goal_provider.dart';
import '../../models/goal_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/empty_state.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GoalProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Savings Goals', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                          Text('🎯', style: GoogleFonts.outfit(fontSize: 28)),
                        ],
                      ),
                    ),
                  ),
                  // Overview card
                  if (provider.goals.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: GlassCard(
                          gradient: AppColors.savingsGradient,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _overviewItem('Total Saved', Formatters.compactCurrency(provider.totalSaved)),
                              Container(width: 1, height: 40, color: Colors.white24),
                              _overviewItem('Total Target', Formatters.compactCurrency(provider.totalTarget)),
                              Container(width: 1, height: 40, color: Colors.white24),
                              _overviewItem('Active', '${provider.activeGoals.length}'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  // Active Goals
                  if (provider.activeGoals.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                        child: Text('Active Goals', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          child: _GoalCard(goal: provider.activeGoals[i]),
                        ),
                        childCount: provider.activeGoals.length,
                      ),
                    ),
                  ],
                  // Completed
                  if (provider.completedGoals.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                        child: Text('✅ Completed', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.success)),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          child: _GoalCard(goal: provider.completedGoals[i]),
                        ),
                        childCount: provider.completedGoals.length,
                      ),
                    ),
                  ],
                  if (provider.goals.isEmpty)
                    SliverFillRemaining(
                      child: EmptyStateWidget(
                        icon: Icons.flag_rounded,
                        title: 'No goals yet',
                        subtitle: 'Set a savings goal to start tracking your progress!',
                        actionLabel: 'Create Goal',
                        onAction: () => _showAddGoal(context),
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 80)),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'goal_fab',
        onPressed: () => _showAddGoal(context),
        backgroundColor: AppColors.savings,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _overviewItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.outfit(fontSize: 12, color: Colors.white70)),
      ],
    );
  }

  void _showAddGoal(BuildContext context) {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    String emoji = '🎯';
    DateTime deadline = DateTime.now().add(const Duration(days: 90));
    final emojis = ['🎯', '🛡️', '💻', '✈️', '🏠', '🚗', '📚', '💍', '🎓', '🏋️', '📱', '🎮'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 16),
              Text('New Savings Goal', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 20),
              // Emoji picker
              Text('Icon', style: GoogleFonts.outfit(fontSize: 14, color: AppColors.textSecondary)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: emojis.map((e) => GestureDetector(
                  onTap: () => setModalState(() => emoji = e),
                  child: Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: emoji == e ? AppColors.savings.withOpacity(0.2) : AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(10),
                      border: emoji == e ? Border.all(color: AppColors.savings) : null,
                    ),
                    child: Center(child: Text(e, style: const TextStyle(fontSize: 22))),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleCtrl,
                style: GoogleFonts.outfit(color: AppColors.textPrimary),
                decoration: InputDecoration(hintText: 'Goal title (e.g., Emergency Fund)', hintStyle: GoogleFonts.outfit(color: AppColors.textTertiary), filled: true, fillColor: AppColors.surfaceVariant, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                style: GoogleFonts.outfit(color: AppColors.textPrimary),
                decoration: InputDecoration(hintText: 'Target amount (₹)', hintStyle: GoogleFonts.outfit(color: AppColors.textTertiary), prefixText: '₹ ', prefixStyle: GoogleFonts.outfit(color: AppColors.primary), filled: true, fillColor: AppColors.surfaceVariant, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleCtrl.text.isEmpty || amountCtrl.text.isEmpty) return;
                    final goal = GoalModel(id: const Uuid().v4(), title: titleCtrl.text, emoji: emoji, targetAmount: double.tryParse(amountCtrl.text) ?? 0, deadline: deadline);
                    context.read<GoalProvider>().addGoal(goal);
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.savings, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: Text('Create Goal', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final GoalModel goal;
  const _GoalCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 56, height: 56,
                child: Stack(alignment: Alignment.center, children: [
                  CircularProgressIndicator(value: goal.progress, strokeWidth: 5, backgroundColor: AppColors.divider, valueColor: AlwaysStoppedAnimation(goal.isCompleted ? AppColors.success : AppColors.savings)),
                  Text(goal.emoji, style: const TextStyle(fontSize: 20)),
                ]),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(goal.title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text('${Formatters.compactCurrency(goal.currentAmount)} / ${Formatters.compactCurrency(goal.targetAmount)}', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textSecondary)),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: (goal.isCompleted ? AppColors.success : AppColors.savings).withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                  child: Text('${(goal.progress * 100).toInt()}%', style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: goal.isCompleted ? AppColors.success : AppColors.savings)),
                ),
                const SizedBox(height: 4),
                Text(goal.isCompleted ? 'Done!' : '${goal.daysRemaining}d left', style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textTertiary)),
              ]),
            ],
          ),
          if (!goal.isCompleted) ...[
            const SizedBox(height: 12),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: goal.progress, backgroundColor: AppColors.divider, valueColor: const AlwaysStoppedAnimation(AppColors.savings), minHeight: 6),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity, height: 38,
              child: OutlinedButton(
                onPressed: () => _showContributeDialog(context, goal),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.savings, side: const BorderSide(color: AppColors.savings), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: Text('+ Add Contribution', style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w500)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showContributeDialog(BuildContext context, GoalModel goal) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Add to ${goal.title}', style: GoogleFonts.outfit(color: AppColors.textPrimary, fontSize: 18)),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          style: GoogleFonts.outfit(color: AppColors.textPrimary),
          decoration: InputDecoration(hintText: 'Amount (₹)', hintStyle: GoogleFonts.outfit(color: AppColors.textTertiary), prefixText: '₹ ', prefixStyle: GoogleFonts.outfit(color: AppColors.savings)),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: GoogleFonts.outfit(color: AppColors.textSecondary))),
          TextButton(
            onPressed: () {
              final amount = double.tryParse(ctrl.text);
              if (amount != null && amount > 0) {
                context.read<GoalProvider>().addContribution(goal.id, amount);
                Navigator.pop(ctx);
              }
            },
            child: Text('Add', style: GoogleFonts.outfit(color: AppColors.savings, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
