class DashboardStats {
  final int totalUsers;
  final int activeUsers;
  final int inactiveUsers;
  final int totalDepartments;
  final int totalDesignations;
  final int totalRoles;

  const DashboardStats({
    required this.totalUsers,
    required this.activeUsers,
    required this.inactiveUsers,
    required this.totalDepartments,
    required this.totalDesignations,
    required this.totalRoles,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalUsers: json['total_users'] ?? 0,
      activeUsers: json['active_users'] ?? 0,
      inactiveUsers: json['inactive_users'] ?? 0,
      totalDepartments: json['total_departments'] ?? 0,
      totalDesignations: json['total_designations'] ?? 0,
      totalRoles: json['total_roles'] ?? 0,
    );
  }
}

class QuickLink {
  final String title;
  final String icon;
  final String route;
  final bool isEnabled;

  const QuickLink({
    required this.title,
    required this.icon,
    required this.route,
    this.isEnabled = true,
  });
}

class SidebarItem {
  final String title;
  final String icon;
  final String route;
  final bool isActive;
  final bool hasSubItems;
  final List<SidebarItem>? subItems;

  const SidebarItem({
    required this.title,
    required this.icon,
    required this.route,
    this.isActive = false,
    this.hasSubItems = false,
    this.subItems,
  });
}
