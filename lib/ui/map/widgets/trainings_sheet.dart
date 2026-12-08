import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:colonia_front_app/data/repositories/training_repository.dart';
import 'package:colonia_front_app/domain/models/user_training.dart';
import 'package:colonia_front_app/l10n/app_localizations.dart';
import 'package:colonia_front_app/ui/core/themes/app_theme.dart';
import 'package:colonia_front_app/ui/core/ui/loading_widget.dart';

void showUserTrainingsSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const UserTrainingsSheet(),
  );
}

class UserTrainingsSheet extends StatefulWidget {
  const UserTrainingsSheet({super.key});

  @override
  State<UserTrainingsSheet> createState() => _UserTrainingsSheetState();
}

class _UserTrainingsSheetState extends State<UserTrainingsSheet> {
  final Set<String> _expandedTrainingUuids = {};
  late DateTime _selectedWeekStart;

  @override
  void initState() {
    super.initState();
    _selectedWeekStart = _getStartOfWeek(DateTime.now());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<TrainingRepository>().fetchMyTrainings();
      }
    });
  }

  DateTime _getStartOfWeek(DateTime date) {
    final local = date.toLocal();
    final monday = DateTime(local.year, local.month, local.day).subtract(Duration(days: local.weekday - 1));
    return monday;
  }

  DateTime _getEndOfWeek(DateTime startOfWeek) {
    return DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day, 23, 59, 59, 999).add(const Duration(days: 6));
  }

  String _formatWeekRange(DateTime startOfWeek) {
    final endOfWeek = _getEndOfWeek(startOfWeek);
    final startDay = startOfWeek.day.toString().padLeft(2, '0');
    final startMonth = startOfWeek.month.toString().padLeft(2, '0');
    final endDay = endOfWeek.day.toString().padLeft(2, '0');
    final endMonth = endOfWeek.month.toString().padLeft(2, '0');
    final year = endOfWeek.year;
    return '$startDay/$startMonth - $endDay/$endMonth/$year';
  }

  String _getWeekTitle(AppLocalizations locale, DateTime startOfWeek) {
    final currentWeekStart = _getStartOfWeek(DateTime.now());
    final diffDays = currentWeekStart.difference(startOfWeek).inDays;

    if (diffDays == 0) {
      return locale.thisWeek;
    } else if (diffDays == 7) {
      return locale.lastWeek;
    } else {
      return locale.week;
    }
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    final year = local.year;
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  String _formatDuration(int seconds) {
    final d = Duration(seconds: seconds);
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:$minutes:$secs';
    }
    return '$minutes:$secs';
  }

  String _formatDistance(num meters) {
    final double m = meters.toDouble();
    if (m >= 1000) {
      return '${(m / 1000.0).toStringAsFixed(2)} km';
    }
    return '${m.round()} m';
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final repository = context.watch<TrainingRepository>();

    final allTrainings = repository.userTrainings;
    final isLoading = repository.isUserTrainingsLoading;

    final currentWeekStart = _getStartOfWeek(DateTime.now());
    final isCurrentWeek = !_selectedWeekStart.isBefore(currentWeekStart);

    final endOfWeek = _getEndOfWeek(_selectedWeekStart);
    final weekTrainings = allTrainings.where((t) {
      final date = t.startedAt.toLocal();
      return !date.isBefore(_selectedWeekStart) && !date.isAfter(endOfWeek);
    }).toList();

    final hasOlderTrainings = allTrainings.any((t) => t.startedAt.toLocal().isBefore(_selectedWeekStart));

    final dayLabels = [
      locale.mondayShort,
      locale.tuesdayShort,
      locale.wednesdayShort,
      locale.thursdayShort,
      locale.fridayShort,
      locale.saturdayShort,
      locale.sundayShort,
    ];

    final List<double> dailyMinutes = List.generate(7, (i) {
      final dStart = DateTime(_selectedWeekStart.year, _selectedWeekStart.month, _selectedWeekStart.day).add(Duration(days: i));
      final dEnd = DateTime(_selectedWeekStart.year, _selectedWeekStart.month, _selectedWeekStart.day, 23, 59, 59, 999).add(Duration(days: i));

      double totalSecs = 0;
      for (final t in weekTrainings) {
        final date = t.startedAt.toLocal();
        if (!date.isBefore(dStart) && !date.isAfter(dEnd)) {
          totalSecs += t.time;
        }
      }
      return totalSecs / 60.0;
    });

    num weekTotalDistance = 0;
    int weekTotalTime = 0;
    int weekTotalAttack = 0;
    int weekTotalDefense = 0;

    for (final t in weekTrainings) {
      weekTotalDistance += t.distance;
      weekTotalTime += t.time;
      weekTotalAttack += t.trainingAttack ?? 0;
      weekTotalDefense += t.trainingDefence ?? 0;
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: const EdgeInsets.all(24),
      decoration: const ShapeDecoration(
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        color: AppTheme.darkBackground,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.fitness_center_sharp,
                        color: AppTheme.secondaryColor,
                        size: 26,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          locale.excursions.toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Oswald',
                            fontSize: 21,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white54),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              locale.myTrainingsSubtitle,
              style: TextStyle(
                color: Colors.white.withAlpha(180),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            _buildWeekHeader(
              locale: locale,
              startOfWeek: _selectedWeekStart,
              isCurrentWeek: isCurrentWeek,
              hasOlderTrainings: hasOlderTrainings,
              onPreviousWeek: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _selectedWeekStart = _selectedWeekStart.subtract(const Duration(days: 7));
                });
              },
              onNextWeek: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _selectedWeekStart = _selectedWeekStart.add(const Duration(days: 7));
                });
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: isLoading && allTrainings.isEmpty
                  ? const LoadingWidget()
                  : allTrainings.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                locale.noTrainingsYet,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Oswald',
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                locale.noTrainingsYetDescription,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withAlpha(140),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : GestureDetector(
                          onHorizontalDragEnd: (details) {
                            if (details.primaryVelocity != null) {
                              if (details.primaryVelocity! < -200 && !isCurrentWeek) {
                                HapticFeedback.selectionClick();
                                setState(() {
                                  _selectedWeekStart = _selectedWeekStart.add(const Duration(days: 7));
                                });
                              } else if (details.primaryVelocity! > 200 && hasOlderTrainings) {
                                HapticFeedback.selectionClick();
                                setState(() {
                                  _selectedWeekStart = _selectedWeekStart.subtract(const Duration(days: 7));
                                });
                              }
                            }
                          },
                          behavior: HitTestBehavior.opaque,
                          child: RefreshIndicator(
                            onRefresh: () async {
                              await context.read<TrainingRepository>().fetchMyTrainings();
                            },
                            color: AppTheme.secondaryColor,
                            child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.only(bottom: 24),
                              children: [
                                if (!isLoading && allTrainings.isNotEmpty) ...[
                                  _FrequencyPolygonChart(
                                    dailyMinutes: dailyMinutes,
                                    dayLabels: dayLabels,
                                    recommendedLegend: locale.fee.toUpperCase(),
                                  ),
                                  const SizedBox(height: 12),
                                  _buildWeekSummaryCard(
                                    locale: locale,
                                    workoutCount: weekTrainings.length,
                                    totalDistance: weekTotalDistance,
                                    totalTime: weekTotalTime,
                                    totalAttack: weekTotalAttack,
                                    totalDefense: weekTotalDefense,
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                if (weekTrainings.isEmpty)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 32),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.event_busy_outlined,
                                            color: Colors.white.withAlpha(80),
                                            size: 40,
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            locale.noTrainingsYet,
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Oswald',
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            _formatWeekRange(_selectedWeekStart),
                                            style: TextStyle(
                                              color: Colors.white.withAlpha(120),
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                else
                                  ...weekTrainings.map((training) {
                                    final isExpanded = _expandedTrainingUuids.contains(training.uuid);
                                    return _buildTrainingCard(
                                      context,
                                      locale,
                                      training,
                                      isExpanded,
                                    );
                                  }),
                              ],
                            ),
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekHeader({
    required AppLocalizations locale,
    required DateTime startOfWeek,
    required bool isCurrentWeek,
    required bool hasOlderTrainings,
    required VoidCallback onPreviousWeek,
    required VoidCallback onNextWeek,
  }) {
    final title = _getWeekTitle(locale, startOfWeek);
    final rangeStr = _formatWeekRange(startOfWeek);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: ShapeDecoration(
        color: AppTheme.primaryColor.withAlpha(15),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: AppTheme.primaryColor.withAlpha(80),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left_sharp, size: 28),
            color: hasOlderTrainings ? AppTheme.secondaryColor : Colors.white24,
            onPressed: hasOlderTrainings ? onPreviousWeek : null,
          ),
          Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Oswald',
                  fontSize: 16,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                rangeStr,
                style: TextStyle(
                  color: AppTheme.secondaryColor.withAlpha(220),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_sharp, size: 28),
            color: !isCurrentWeek ? AppTheme.secondaryColor : Colors.white24,
            onPressed: !isCurrentWeek ? onNextWeek : null,
          ),
        ],
      ),
    );
  }

  Widget _buildWeekSummaryCard({
    required AppLocalizations locale,
    required int workoutCount,
    required num totalDistance,
    required int totalTime,
    required int totalAttack,
    required int totalDefense,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: Colors.black.withAlpha(120),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: Colors.white.withAlpha(20),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildSummaryItem(
            icon: Icons.fitness_center_sharp,
            iconColor: AppTheme.primaryColor,
            value: workoutCount.toString(),
            label: locale.excursions.toUpperCase(),
          ),
          _buildSummaryItem(
            icon: Icons.straighten_outlined,
            iconColor: AppTheme.secondaryColor,
            value: _formatDistance(totalDistance),
            label: locale.distance.toUpperCase(),
          ),
          _buildSummaryItem(
            icon: Icons.timer_outlined,
            iconColor: AppTheme.tertiaryColor,
            value: _formatDuration(totalTime),
            label: locale.time.toUpperCase(),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 14),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Oswald',
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withAlpha(130),
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildTrainingCard(
    BuildContext context,
    AppLocalizations locale,
    UserTraining training,
    bool isExpanded,
  ) {
    final hasWalk = training.secondsWalk > 0 || training.metersWalk > 0;
    final hasRun = training.secondsRun > 0 || training.metersRun > 0;
    final hasBike = training.secondsBike > 0 || training.metersBike > 0;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() {
          if (isExpanded) {
            _expandedTrainingUuids.remove(training.uuid);
          } else {
            _expandedTrainingUuids.add(training.uuid);
          }
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: ShapeDecoration(
          color: AppTheme.primaryColor.withAlpha(12),
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: isExpanded
                  ? AppTheme.secondaryColor
                  : AppTheme.primaryColor.withAlpha(125),
              width: 1,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            color: AppTheme.primaryColor,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _formatDate(training.startedAt),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Oswald',
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.timer_outlined,
                                color: Colors.white54,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _formatDuration(training.time),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Row(
                            children: [
                              const Icon(
                                Icons.straighten_outlined,
                                color: Colors.white54,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _formatDistance(training.distance),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
              ],
            ),
            ClipRect(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubicEmphasized,
                alignment: Alignment.topCenter,
                child: isExpanded
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Divider(color: Colors.white12, height: 1),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildStatItem(
                                  icon: Icons.shield_sharp,
                                  iconColor: AppTheme.primaryColor,
                                  value: (training.capturedTerritories ?? 0).toString(),
                                  label: locale.territories.toUpperCase(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _buildStatItem(
                                  icon: Icons.flash_on_sharp,
                                  iconColor: AppTheme.secondaryColor,
                                  value: (training.trainingAttack ?? 0).toString(),
                                  label: locale.attack.toUpperCase(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _buildStatItem(
                                  icon: Icons.security_sharp,
                                  iconColor: AppTheme.tertiaryColor,
                                  value: (training.trainingDefence ?? 0).toString(),
                                  label: locale.defense.toUpperCase(),
                                ),
                              ),
                            ],
                          ),
                          if (hasWalk || hasRun || hasBike) ...[
                            const SizedBox(height: 14),
                            Text(
                              locale.activities.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Oswald',
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (hasWalk)
                              _buildActivityRow(
                                icon: Icons.directions_walk,
                                color: AppTheme.walkColor,
                                label: locale.walk,
                                distance: _formatDistance(training.metersWalk),
                                duration: _formatDuration(training.secondsWalk),
                              ),
                            if (hasRun)
                              _buildActivityRow(
                                icon: Icons.directions_run,
                                color: AppTheme.runColor,
                                label: locale.run,
                                distance: _formatDistance(training.metersRun),
                                duration: _formatDuration(training.secondsRun),
                              ),
                            if (hasBike)
                              _buildActivityRow(
                                icon: Icons.directions_bike,
                                color: AppTheme.bikeColor,
                                label: locale.bike,
                                distance: _formatDistance(training.metersBike),
                                duration: _formatDuration(training.secondsBike),
                              ),
                          ],
                          if (training.boost != null) ...[
                            const SizedBox(height: 14),
                            Text(
                              locale.boostUsed.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Oswald',
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: ShapeDecoration(
                                color: AppTheme.secondaryColor.withAlpha(20),
                                shape: BeveledRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(
                                    color: AppTheme.secondaryColor.withAlpha(120),
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    training.boost!.icon,
                                    color: AppTheme.secondaryColor,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    training.boost!.getCompleteName(locale),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: ShapeDecoration(
        color: Colors.white.withAlpha(10),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: iconColor.withAlpha(80), width: 1),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: iconColor, size: 14),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Oswald',
                    fontSize: 15,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withAlpha(140),
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityRow({
    required IconData icon,
    required Color color,
    required String label,
    required String distance,
    required String duration,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: ShapeDecoration(
        color: Colors.white.withAlpha(8),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                distance,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '($duration)',
                style: TextStyle(
                  color: Colors.white.withAlpha(140),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FrequencyPolygonChart extends StatelessWidget {
  final List<double> dailyMinutes;
  final List<String> dayLabels;
  final String recommendedLegend;

  const _FrequencyPolygonChart({
    required this.dailyMinutes,
    required this.dayLabels,
    required this.recommendedLegend,
  });

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      height: 180,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: ShapeDecoration(
        color: Colors.black.withAlpha(120),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Colors.white.withAlpha(20),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.analytics_outlined,
                color: AppTheme.tertiaryColor,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                locale.weeklyActivityChart,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Oswald',
                  fontSize: 13,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: CustomPaint(
              size: Size.infinite,
              painter: _FrequencyPolygonChartPainter(
                dailyMinutes: dailyMinutes,
                dayLabels: dayLabels,
                recommendedLegend: recommendedLegend,
                primaryColor: AppTheme.primaryColor,
                secondaryColor: AppTheme.secondaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FrequencyPolygonChartPainter extends CustomPainter {
  final List<double> dailyMinutes;
  final List<String> dayLabels;
  final String recommendedLegend;
  final Color primaryColor;
  final Color secondaryColor;

  _FrequencyPolygonChartPainter({
    required this.dailyMinutes,
    required this.dayLabels,
    required this.recommendedLegend,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dailyMinutes.length < 7 || dayLabels.length < 7) return;

    const double leftPadding = 32.0;
    const double bottomPadding = 22.0;
    const double topPadding = 22.0;
    const double rightPadding = 12.0;

    final double chartWidth = size.width - leftPadding - rightPadding;
    final double chartHeight = size.height - topPadding - bottomPadding;

    if (chartWidth <= 0 || chartHeight <= 0) return;

    double maxVal = 60.0;
    double quotaVal = 60.0;
    for (final val in dailyMinutes) {
      if (val > maxVal) maxVal = val;
    }
    final double maxY = maxVal > 60.0 ? (maxVal * 1.25) : 80.0;

    double getYPos(double val) {
      final ratio = (val / maxY).clamp(0.0, 1.0);
      return topPadding + chartHeight * (1.0 - ratio);
    }

    double getXPos(int index) {
      return leftPadding + (index + 0.5) * (chartWidth / 7.0);
    }

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    final Paint gridPaint = Paint()
      ..color = Colors.white.withAlpha(20)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final ySteps = [0.0, 30.0, 60.0];
    if (maxY > 80.0) ySteps.add((maxY / 30.0).floor() * 30.0);

    for (final yVal in ySteps) {
      if (yVal > maxY) continue;
      final y = getYPos(yVal);

      if ((yVal - 60.0).abs() > 0.1) {
        canvas.drawLine(
          Offset(leftPadding, y),
          Offset(size.width - rightPadding, y),
          gridPaint,
        );
      }

      textPainter.text = TextSpan(
        text: '${yVal.round()}',
        style: TextStyle(
          color: Colors.white.withAlpha(120),
          fontSize: 9,
          fontWeight: FontWeight.w500,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(leftPadding - textPainter.width - 6, y - textPainter.height / 2),
      );
    }

    final double y60 = getYPos(quotaVal);
    final Paint dottedLinePaint = Paint()
      ..color = AppTheme.tertiaryColor.withAlpha(220)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const double dashWidth = 5.0;
    const double dashSpace = 4.0;
    double startX = leftPadding;
    final double endX = size.width - rightPadding;

    while (startX < endX) {
      canvas.drawLine(
        Offset(startX, y60),
        Offset((startX + dashWidth).clamp(leftPadding, endX), y60),
        dottedLinePaint,
      );
      startX += dashWidth + dashSpace;
    }

    textPainter.text = TextSpan(
      text: recommendedLegend,
      style: TextStyle(
        color: AppTheme.tertiaryColor,
        fontSize: 9.5,
        fontWeight: FontWeight.bold,
        fontFamily: 'Oswald',
        letterSpacing: 0.5,
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(leftPadding + 4, y60 - textPainter.height - 3),
    );

    for (int i = 0; i < 7; i++) {
      final x = getXPos(i);
      textPainter.text = TextSpan(
        text: dayLabels[i],
        style: TextStyle(
          color: Colors.white.withAlpha(180),
          fontSize: 10,
          fontWeight: FontWeight.bold,
          fontFamily: 'Oswald',
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, size.height - bottomPadding + 4),
      );
    }

    final Path linePath = Path();
    final Path fillPath = Path();

    for (int i = 0; i < 7; i++) {
      final x = getXPos(i);
      final y = getYPos(dailyMinutes[i]);

      if (i == 0) {
        linePath.moveTo(x, y);
        fillPath.moveTo(x, size.height - bottomPadding);
        fillPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(getXPos(6), size.height - bottomPadding);
    fillPath.close();

    final Paint fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          primaryColor.withAlpha(70),
          primaryColor.withAlpha(0),
        ],
      ).createShader(Rect.fromLTWH(0, topPadding, size.width, chartHeight))
      ..style = PaintingStyle.fill;

    canvas.drawPath(fillPath, fillPaint);

    final Paint linePaint = Paint()
      ..color = primaryColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(linePath, linePaint);

    final Paint outerDotPaint = Paint()
      ..color = AppTheme.tertiaryColor
      ..style = PaintingStyle.fill;

    final Paint innerDotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final Paint inactiveDotPaint = Paint()
      ..color = Colors.white.withAlpha(150)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 7; i++) {
      final x = getXPos(i);
      final val = dailyMinutes[i];
      final y = getYPos(val);

      if (val > 0) {
        canvas.drawRect(Rect.fromLTWH(x - 2, y - 2, 7, 7), outerDotPaint);
        canvas.drawRect(Rect.fromLTWH(x - 0.5, y - 0.5, 4, 4), innerDotPaint);

        final valText = '${val.round()}';
        textPainter.text = TextSpan(
          text: valText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 8.5,
            fontWeight: FontWeight.bold,
          ),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, y - textPainter.height - 4),
        );
      } else {
        canvas.drawRect(Rect.fromLTWH(x - 2.5, y - 2.5, 5, 5), inactiveDotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FrequencyPolygonChartPainter oldDelegate) {
    return oldDelegate.dailyMinutes != dailyMinutes ||
        oldDelegate.dayLabels != dayLabels ||
        oldDelegate.recommendedLegend != recommendedLegend;
  }
}
