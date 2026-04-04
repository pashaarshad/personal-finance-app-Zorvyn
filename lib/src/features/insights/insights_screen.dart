import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_colors.dart';
import '../../utils/formatters.dart';
import '../../providers/transaction_provider.dart';
import '../../models/transaction_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/beautiful_background.dart';
import '../../widgets/empty_state.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();

    if (provider.isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    }

    final categoryBreakdown = provider.getCategoryBreakdown();
    final topCategory = provider.topSpendingCategory;
    final thisWeek = provider.getThisWeekSpending();
    final lastWeek = provider.getLastWeekSpending();
    final monthlyTrend = provider.getMonthlyTrend();
    final avgDaily = provider.averageDailySpend;

    return BeautifulBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: provider.transactions.isEmpty
              ? EmptyStateWidget(
                  icon: Icons.insights_rounded,
                  title: 'No insights yet',
                  subtitle: 'Add some transactions to see your spending insights',
                )
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: Text(
                          'Insights', 
                          style: GoogleFonts.outfit(
                            fontSize: 28, 
                            fontWeight: FontWeight.w700, 
                            color: AppColors.textPrimary,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),

                    // Top Spending Category
                    if (topCategory != null)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                          child: GlassCard(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF4F46E5)], 
                              begin: Alignment.topLeft, 
                              end: Alignment.bottomRight,
                            ),
                            child: Row(children: [
                              Container(
                                width: 52, height: 52,
                                decoration: BoxDecoration(
                                  color: Colors.white, 
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(
                                    topCategory.key.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_,__,___) => const Icon(Icons.category, color: AppColors.primary),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Top Spending', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white70)),
                                  const SizedBox(height: 2),
                                  Text(topCategory.key.label, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                                ]),
                              ),
                              Text(
                                Formatters.currency(topCategory.value), 
                                style: GoogleFonts.outfit(
                                  fontSize: 18, 
                                  fontWeight: FontWeight.w700, 
                                  color: Colors.white,
                                ),
                              ),
                            ]),
                          ),
                        ),
                      ),

                    // Weekly Comparison
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: GlassCard(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Week Comparison', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            const SizedBox(height: 16),
                            Row(children: [
                              Expanded(child: _comparisonBar('This Week', thisWeek, AppColors.primary, thisWeek > lastWeek ? thisWeek : lastWeek)),
                              const SizedBox(width: 12),
                              Expanded(child: _comparisonBar('Last Week', lastWeek, AppColors.textTertiary, thisWeek > lastWeek ? thisWeek : lastWeek)),
                            ]),
                            const SizedBox(height: 12),
                            Center(
                              child: Text(
                                thisWeek > lastWeek
                                    ? '📈 You spent ${Formatters.compactCurrency(thisWeek - lastWeek)} more this week'
                                    : '📉 You saved ${Formatters.compactCurrency(lastWeek - thisWeek)} this week!',
                                style: GoogleFonts.outfit(fontSize: 13, color: thisWeek > lastWeek ? AppColors.expense : AppColors.success),
                              ),
                            ),
                          ]),
                        ),
                      ),
                    ),

                    // Category Breakdown (Donut)
                    if (categoryBreakdown.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                          child: GlassCard(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text('Category Breakdown', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                              const SizedBox(height: 16),
                              SizedBox(
                                height: 200,
                                child: Row(children: [
                                  Expanded(
                                    child: PieChart(PieChartData(
                                      sections: _buildPieSections(categoryBreakdown),
                                      centerSpaceRadius: 40,
                                      sectionsSpace: 2,
                                      startDegreeOffset: -90,
                                    )),
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: categoryBreakdown.entries.take(5).toList().asMap().entries.map((e) {
                                      final color = AppColors.categoryColors[e.key % AppColors.categoryColors.length];
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 4),
                                        child: Row(children: [
                                          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                                          const SizedBox(width: 8),
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(4),
                                            child: Image.network(
                                              e.value.key.imageUrl,
                                              width: 18, height: 18, fit: BoxFit.cover,
                                              errorBuilder: (_,__,___) => const SizedBox(),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          SizedBox(
                                            width: 80,
                                            child: Text(
                                              e.value.key.label, 
                                              style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ]),
                                      );
                                    }).toList(),
                                  ),
                                ]),
                              ),
                            ]),
                          ),
                        ),
                      ),

                    // Monthly Trend
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: GlassCard(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Monthly Trend', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 180,
                              child: LineChart(LineChartData(
                                gridData: FlGridData(
                                  show: true, 
                                  drawVerticalLine: false, 
                                  horizontalInterval: _getInterval(monthlyTrend), 
                                  getDrawingHorizontalLine: (v) => FlLine(color: AppColors.divider, strokeWidth: 1),
                                ),
                                titlesData: FlTitlesData(
                                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, m) {
                                    final i = v.toInt();
                                    if (i < 0 || i >= monthlyTrend.length) return const SizedBox.shrink();
                                    return Padding(padding: const EdgeInsets.only(top: 8), child: Text(monthlyTrend.keys.elementAt(i), style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textSecondary)));
                                  })),
                                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                ),
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: monthlyTrend.values.toList().asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                                    isCurved: true,
                                    color: AppColors.primary,
                                    barWidth: 3,
                                    dotData: FlDotData(show: true, getDotPainter: (s, p, d, i) => FlDotCirclePainter(radius: 4, color: AppColors.primary, strokeWidth: 2, strokeColor: Colors.white)),
                                    belowBarData: BarAreaData(show: true, gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.3), AppColors.primary.withValues(alpha: 0.0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
                                  ),
                                ],
                              )),
                            ),
                          ]),
                        ),
                      ),
                    ),

                    // Average Daily & Stats
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: Row(children: [
                          Expanded(
                            child: GlassCard(
                              child: Column(children: [
                                const Icon(Icons.trending_up_rounded, color: AppColors.primary, size: 28),
                                const SizedBox(height: 8),
                                Text(Formatters.currency(avgDaily), style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                                const SizedBox(height: 4),
                                Text('Avg Daily Spend', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
                              ]),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassCard(
                              child: Column(children: [
                                const Icon(Icons.receipt_rounded, color: AppColors.income, size: 28),
                                const SizedBox(height: 8),
                                Text('${provider.transactions.length}', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                                const SizedBox(height: 4),
                                Text('Total Entries', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
                              ]),
                            ),
                          ),
                        ]),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _comparisonBar(String label, double value, Color color, double maxVal) {
    final pct = maxVal > 0 ? value / maxVal : 0.0;
    return Column(children: [
      Text(Formatters.compactCurrency(value), style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: color)),
      const SizedBox(height: 8),
      Container(
        height: 8,
        decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(4)),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: pct.clamp(0.0, 1.0),
          child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        ),
      ),
      const SizedBox(height: 6),
      Text(label, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textSecondary)),
    ]);
  }

  List<PieChartSectionData> _buildPieSections(Map<TransactionCategory, double> data) {
    final total = data.values.fold(0.0, (a, b) => a + b);
    return data.entries.toList().asMap().entries.map((e) {
      final pct = total > 0 ? (e.value.value / total * 100) : 0.0;
      final color = AppColors.categoryColors[e.key % AppColors.categoryColors.length];
      return PieChartSectionData(
        value: e.value.value,
        color: color,
        radius: 30,
        title: '${pct.toStringAsFixed(0)}%',
        titleStyle: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white),
      );
    }).toList();
  }

  double _getInterval(Map<String, double> data) {
    final max = data.values.isEmpty ? 1.0 : data.values.reduce((a, b) => a > b ? a : b);
    if (max <= 0) return 1000;
    return (max / 4).ceilToDouble();
  }
}
