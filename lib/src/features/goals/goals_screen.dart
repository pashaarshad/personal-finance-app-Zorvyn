import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../utils/formatters.dart';
import '../../providers/goal_provider.dart';
import '../../models/goal_model.dart';
import '../../widgets/beautiful_background.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/empty_state.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GoalProvider>();

    return BeautifulBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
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
                            Text(
                              'Savings Goals',
                              style: GoogleFonts.outfit(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                        child: GlassCard(
                          gradient: AppColors.balanceGradient,
                          child: Row(
                            children: [
                              Container(
                                width: 48, height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.star_rounded, color: Colors.white, size: 28),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Total Saved', style: GoogleFonts.outfit(fontSize: 14, color: Colors.white70)),
                                    const SizedBox(height: 4),
                                    Text(
                                      Formatters.currency(provider.totalSaved),
                                      style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    if (provider.goals.isEmpty)
                      SliverToBoxAdapter(
                        child: EmptyStateWidget(
                          icon: Icons.track_changes_rounded,
                          title: 'No goals set',
                          subtitle: 'Create a savings goal to start tracking',
                          actionLabel: 'New Goal',
                          onAction: () => _showAddGoalDialog(context),
                        ),
                      )
                    else ...[
                      if (provider.activeGoals.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                            child: Text(
                              'Active Goals',
                              style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                            ),
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                                child: _GoalCard(goal: provider.activeGoals[index]),
                              );
                            },
                            childCount: provider.activeGoals.length,
                          ),
                        ),
                      ],
                      if (provider.completedGoals.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                            child: Text(
                              'Completed Goals',
                              style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.success),
                            ),
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                                child: _GoalCard(goal: provider.completedGoals[index], isCompleted: true),
                              );
                            },
                            childCount: provider.completedGoals.length,
                          ),
                        ),
                      ],
                    ],
                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                ),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: 'goal_fab',
          onPressed: () => _showAddGoalDialog(context),
          backgroundColor: AppColors.savings,
          child: const Icon(Icons.add_task_rounded, color: Colors.white, size: 24),
        ),
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    // Add goal dialog logic left simple for now or implemented later
  }
}

class _GoalCard extends StatelessWidget {
  final GoalModel goal;
  final bool isCompleted;

  const _GoalCard({required this.goal, this.isCompleted = false});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: isCompleted ? AppColors.success.withValues(alpha: 0.15) : AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(child: Text(goal.emoji, style: const TextStyle(fontSize: 24))),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${Formatters.compactCurrency(goal.currentAmount)} of ${Formatters.compactCurrency(goal.targetAmount)}',
                      style: GoogleFonts.outfit(fontSize: 14, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              if (!isCompleted)
                IconButton(
                  icon: const Icon(Icons.add_circle_rounded, color: AppColors.savings, size: 32),
                  onPressed: () => _showContributeDialog(context, goal),
                )
              else
                const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 32),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: goal.progress,
              minHeight: 12,
              backgroundColor: AppColors.divider,
              valueColor: AlwaysStoppedAnimation(isCompleted ? AppColors.success : AppColors.savings),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(goal.progress * 100).toInt()}% Achieved',
                style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: isCompleted ? AppColors.success : AppColors.savings),
              ),
              if (goal.deadline != null && !isCompleted)
                Text(
                  'Due: ${Formatters.dateRelative(goal.deadline!)}',
                  style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textTertiary),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _showContributeDialog(BuildContext context, GoalModel goal) {
     // add contribution logic
     final provider = context.read<GoalProvider>();
     provider.addContribution(goal.id, 500); // Demo code adds exactly 500
  }
}
