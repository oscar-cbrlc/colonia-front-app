import 'package:flutter/material.dart';
import 'package:colonia_front_app/data/repositories/auth_repository.dart';
import 'package:colonia_front_app/ui/core/ui/app_loading_indicator.dart';
import '../../core/themes/app_theme.dart';
import '../../../domain/models/team.dart';
import '../../../domain/models/team_request.dart';
import '../../../domain/models/enums/team_role_type.dart';
import '../../../l10n/app_localizations.dart';

class StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const StatItem({super.key, required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryColor.withAlpha(150), size: 20),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Oswald')),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

String _getFormattedThumbnailUrl(String url) {
  if (url.isEmpty) return url;
  final uri = Uri.tryParse(url);
  if (uri == null) return url;
  final cacheBuster = DateTime.now().millisecondsSinceEpoch ~/ 10000;
  final queryParams = Map<String, String>.from(uri.queryParameters);
  queryParams['t'] = cacheBuster.toString();
  return uri.replace(queryParameters: queryParams).toString();
}

class MemberCard extends StatelessWidget {
  final TeamMemberSummary member;
  final VoidCallback? onTap;
  final bool isLarge;
  final int? color;

  const MemberCard({super.key, required this.member, this.onTap, this.isLarge = false, this.color});

  @override
  Widget build(BuildContext context) {
    final avatarSize = isLarge ? 40.0 : 30.0;
    final isLeader = member.role == TeamRoleType.leader.name;
    final themeColor = color != null ? Color(color!) : AppTheme.primaryColor;

    final currentUser = AuthRepository.instance.currentUser;
    final isCurrentUser = currentUser != null && currentUser.id == member.userId;
    final String? thumbnailUrl = isCurrentUser
        ? (currentUser.avatar?.thumbnailUrl ?? member.avatar?.thumbnailUrl ?? member.userThumbnail)
        : (member.avatar?.thumbnailUrl ?? member.userThumbnail);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: ShapeDecoration(
          color: Colors.white.withAlpha(10),
          shape: BeveledRectangleBorder(
            side: BorderSide(color: themeColor.withAlpha(100), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: avatarSize * 2,
                  height: avatarSize * 2,
                  decoration: ShapeDecoration(
                    color: isLeader ? Colors.amber.withAlpha(20) : Colors.black26,
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: isLeader ? Colors.amber : themeColor.withAlpha(100),
                        width: 1,
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: thumbnailUrl != null && thumbnailUrl.isNotEmpty
                        ? Image.network(
                            _getFormattedThumbnailUrl(thumbnailUrl),
                            width: avatarSize * 2,
                            height: avatarSize * 2,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: themeColor,
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.person, color: themeColor, size: avatarSize),
                          )
                        : Icon(Icons.person, color: themeColor, size: avatarSize),
                  ),
                ),
                if (isLeader)
                  const Icon(Icons.star, color: Colors.amber, size: 20),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              member.userName,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: isLarge ? 14 : 13),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              TeamRoleType.fromString(member.role).getLocaleName(AppLocalizations.of(context)!).toUpperCase(),
              style: TextStyle(color: AppTheme.primaryColor.withAlpha(150), fontSize: 11, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.stars, color: Colors.amber.withAlpha(200), size: 12),
                  const SizedBox(width: 4),
                  Text(
                    'Lvl ${member.levelFormatted}',
                    style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '•  ${member.xpFormatted} XP',
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TeamDetailsBody extends StatelessWidget {
  final Team team;
  final List<TeamMemberSummary> members;
  final List<Widget>? appBarActions;
  final List<Widget>? headerActions;
  final Widget? bottomAction;
  final Function(TeamMemberSummary)? onMemberTap;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Future<void> Function()? onRefresh;

  const TeamDetailsBody({
    super.key, 
    required this.team, 
    required this.members,
    this.appBarActions,
    this.headerActions,
    this.bottomAction,
    this.onMemberTap,
    this.showBackButton = false,
    this.onBackPressed,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    
    final leader = members.where((m) => m.role == TeamRoleType.leader.name).firstOrNull;
    final moderators = members.where((m) => m.role == TeamRoleType.moderator.name).toList();
    final regularMembers = members.where((m) => m.role == TeamRoleType.member.name).toList();

    final teamColor = Color(team.color);

    Widget content = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (showBackButton || (appBarActions != null && appBarActions!.isNotEmpty)) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (showBackButton)
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          behavior: HitTestBehavior.opaque,
                          child: const Icon(
                            Icons.arrow_back,
                            color: AppTheme.primaryColor,
                            size: 32.0,
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                      if (appBarActions != null && appBarActions!.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: appBarActions!,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
                Container(
                    padding: const EdgeInsets.only(top: 6, bottom: 6, left: 24, right: 24),
                    decoration: ShapeDecoration(
                      color: AppTheme.primaryColor.withAlpha(0),
                      shape: BeveledRectangleBorder(
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                        side: BorderSide(color: AppTheme.primaryColor.withAlpha(100), width: 1.5),
                      ),
                    ),
                    child: Text(
                      locale.team.toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        fontFamily: 'Oswald',
                      ),
                    )
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: ShapeDecoration(
                    color: teamColor.withAlpha(25),
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: teamColor.withAlpha(150), width: 1.5),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text(
                        team.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Oswald',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 6, bottom: 6, left: 24, right: 24),
                  decoration: ShapeDecoration(
                    color: AppTheme.primaryColor.withAlpha(0),
                    shape: BeveledRectangleBorder(
                      borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
                      side: BorderSide(
                        color: team.isPublic? Colors.green.withAlpha(120) : Colors.blue.withAlpha(120),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Text(
                    team.isPublic ? locale.public.toUpperCase() : locale.private.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontFamily: 'Oswald',
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  decoration: ShapeDecoration(
                    color: Colors.white.withAlpha(8),
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: teamColor.withAlpha(60),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: StatItem(
                              label: locale.members,
                              value: team.stats?.memberCount.toString() ?? "0",
                              icon: Icons.person,
                            ),
                          ),
                          Expanded(
                            child: StatItem(
                              label: locale.territories,
                              value: team.stats?.territoriesControlled.toString() ?? "0",
                              icon: Icons.hexagon_outlined,
                            ),
                          ),
                          Expanded(
                            child: StatItem(
                              label: locale.defense,
                              value: team.stats?.totalDefensePoints.toStringAsFixed(0) ?? "0",
                              icon: Icons.shield,
                            ),
                          ),
                        ],
                      ),
                    ]
                  ),
                ),

                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      locale.info.toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: ShapeDecoration(
                    color: Colors.white.withAlpha(8),
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(
                        color: teamColor.withAlpha(60),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      if (team.description != null && team.description!.isNotEmpty)
                        Text(
                          team.description!,
                          style: const TextStyle(color: Colors.white70, fontSize: 14),
                        )
                      else
                        Text(locale.noDescription, style: const TextStyle(color: Colors.white38, fontSize: 14, fontStyle: FontStyle.italic)),
                    ]
                  ),
                ),
                const SizedBox(height: 24),
                
                if (headerActions != null && headerActions!.isNotEmpty) ...[
                  ...headerActions!,
                  const SizedBox(height: 24),
                ],
              ],
            ),
          ),
        ),

        if (leader != null)
          SliverToBoxAdapter(
            child: Column(
              children: [
                Text(
                  locale.leader,
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 160,
                  child: MemberCard(
                    member: leader,
                    isLarge: true,
                    onTap: onMemberTap != null ? () => onMemberTap!(leader) : null,
                    color: team.color
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),

        if (moderators.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${locale.moderators} (${moderators.length})",
                    style: TextStyle(
                      color: AppTheme.primaryColor.withAlpha(150),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final member = moderators[index];
                  return MemberCard(
                    member: member,
                    onTap: onMemberTap != null ? () => onMemberTap!(member) : null,
                    color: team.color,
                  );
                },
                childCount: moderators.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],

        if (regularMembers.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${locale.colonyMembers} (${regularMembers.length})",
                    style: TextStyle(
                      color: AppTheme.primaryColor.withAlpha(150),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final member = regularMembers[index];
                  return MemberCard(
                    member: member,
                    onTap: onMemberTap != null ? () => onMemberTap!(member) : null,
                    color: team.color,
                  );
                },
                childCount: regularMembers.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],

        if (bottomAction != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
              child: bottomAction,
            ),
          ),
          
        const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ],
    );

    if (onRefresh != null) {
      return RefreshIndicator(
        onRefresh: onRefresh!,
        color: AppTheme.secondaryColor,
        child: content,
      );
    }

    return content;
  }
}

enum RequestListType { sent, received }

class RequestListSheet extends StatefulWidget {
  final List<TeamRequest> requests;
  final RequestListType type;
  final Function(TeamRequest) onAccept;
  final Function(TeamRequest) onReject;
  final Function(TeamRequest) onCancel;
  final bool isLoading;

  const RequestListSheet({
    super.key,
    required this.requests,
    required this.type,
    required this.onAccept,
    required this.onReject,
    required this.onCancel,
    this.isLoading = false,
  });

  @override
  State<RequestListSheet> createState() => _RequestListSheetState();
}

class _RequestListSheetState extends State<RequestListSheet> {
  bool _isNewestFirst = true;

  DateTime _parseTimestamp(String timestamp) {
    try {
      return DateTime.parse(timestamp);
    } catch (_) {
      try {
        return DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
      } catch (_) {
        return DateTime.fromMillisecondsSinceEpoch(0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final sortedRequests = List<TeamRequest>.from(widget.requests);
    sortedRequests.sort((a, b) {
      final dateA = _parseTimestamp(a.requestTimestamp);
      final dateB = _parseTimestamp(b.requestTimestamp);
      return _isNewestFirst ? dateB.compareTo(dateA) : dateA.compareTo(dateB);
    });

    final title = widget.type == RequestListType.received 
        ? locale.joinRequests 
        : locale.sentRequests;

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const ShapeDecoration(
        color: AppTheme.darkBackground,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Oswald',
                  fontSize: 20,
                ),
              ),
              if (sortedRequests.isNotEmpty)
                IconButton(
                  icon: Icon(
                    _isNewestFirst ? Icons.arrow_upward_sharp : Icons.arrow_downward_sharp,
                    color: Colors.white70,
                  ),
                  tooltip: _isNewestFirst ? locale.sortByOldest : locale.sortByNewest,
                  onPressed: () => setState(() => _isNewestFirst = !_isNewestFirst),
                ),
            ],
          ),
          const SizedBox(height: 24),
          if (sortedRequests.isEmpty)
             Expanded(
              child: Center(
                child: Text(
                  widget.type == RequestListType.received 
                      ? locale.noPendingRequests 
                      : locale.noSentRequests,
                  style: const TextStyle(color: Colors.white38),
                ),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: sortedRequests.length,
                itemBuilder: (context, index) {
                  final req = sortedRequests[index];
                  final name = widget.type == RequestListType.received 
                      ? req.user?.name 
                      : req.team?.name;
                  final thumbnail = widget.type == RequestListType.received 
                      ? req.user?.thumbnail 
                      : null;
                  final color = widget.type == RequestListType.sent 
                      ? req.team?.color 
                      : null;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: ShapeDecoration(
                      color: Colors.white.withAlpha(10),
                      shape: const BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: color != null ? Color(color).withAlpha(50) : Colors.white10,
                          child: thumbnail != null && thumbnail.isNotEmpty
                              ? ClipOval(child: Image.network(thumbnail))
                              : Icon(
                                  widget.type == RequestListType.received ? Icons.person : Icons.group,
                                  color: color != null ? Color(color) : Colors.white70,
                                ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name ?? "Unknown",
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                _formatTimestamp(context, req.requestTimestamp),
                                style: const TextStyle(color: Colors.white38, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        if (!widget.isLoading) ...[
                          if (widget.type == RequestListType.received) ...[
                            IconButton(
                              icon: const Icon(Icons.check_box_outlined, color: Colors.green, size: 32,),
                              onPressed: () => widget.onAccept(req),
                            ),
                            IconButton(
                              icon: const Icon(Icons.cancel_presentation_sharp, color: Colors.redAccent, size: 32,),
                              onPressed: () => widget.onReject(req),
                            ),
                          ] else 
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 32,),
                              tooltip: locale.cancelRequest,
                              onPressed: () => widget.onCancel(req),
                            ),
                        ] else
                          const AppLoadingIndicator(
                            size: 24.0,
                            color: AppTheme.primaryColor,
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    ));
  }

  String _formatTimestamp(BuildContext context, dynamic timestamp) {
    final locale = AppLocalizations.of(context)!;
    if (timestamp == null) return locale.justNow;
    
    DateTime date;
    if (timestamp is DateTime) {
      date = timestamp;
    } else if (timestamp is int) {
      date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    } else if (timestamp is String) {
      try {
        date = DateTime.parse(timestamp);
      } catch (_) {
        try {
          date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
        } catch (_) {
          return locale.justNow;
        }
      }
    } else {
      return locale.justNow;
    }

    final diff = DateTime.now().difference(date);
    if (diff.inDays > 0) return locale.daysAgo(diff.inDays);
    if (diff.inHours > 0) return locale.hoursAgo(diff.inHours);
    if (diff.inMinutes > 0) return locale.minutesAgo(diff.inMinutes);
    return locale.justNow;
  }
}
