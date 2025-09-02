import 'package:flutter/material.dart';
import '../model/dashboard_model.dart';

class DashboardProvider extends ChangeNotifier {
  bool _isLoading = true;
  DashboardStats? _stats;
  String _selectedRoute = '/dashboard';
  String? _errorMessage;
  bool _isConfigurationExpanded = false;

  bool get isLoading => _isLoading;
  DashboardStats? get stats => _stats;
  String get selectedRoute => _selectedRoute;
  String? get errorMessage => _errorMessage;
  bool get isConfigurationExpanded => _isConfigurationExpanded;

  // Mock data for dashboard stats
  final List<QuickLink> _quickLinks = [
    const QuickLink(
      title: 'Add New User',
      icon: 'person_add',
      route: '/users/add',
    ),
    const QuickLink(
      title: 'View All Users',
      icon: 'people',
      route: '/users',
    ),
    const QuickLink(
      title: 'Manage User Groups',
      icon: 'groups',
      route: '/user-groups',
    ),
  ];

  final List<SidebarItem> _sidebarItems = [
    const SidebarItem(
      title: 'Dashboard',
      icon: 'dashboard',
      route: '/dashboard',
      isActive: true,
    ),
    const SidebarItem(
      title: 'Configuration',
      icon: 'settings',
      route: '/configuration',
      hasSubItems: true,
      subItems: [
        SidebarItem(
          title: 'Department',
          icon: 'business',
          route: '/configuration/department',
        ),
        SidebarItem(
          title: 'Designation',
          icon: 'work',
          route: '/configuration/designation',
        ),
        SidebarItem(
          title: 'Role & Permission',
          icon: 'security',
          route: '/configuration/role-permission',
        ),
      ],
    ),
  ];

  List<QuickLink> get quickLinks => _quickLinks;
  List<SidebarItem> get sidebarItems => _sidebarItems;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    
    // Auto-expand configuration if selecting a sub-item
    if (route.startsWith('/configuration/')) {
      _isConfigurationExpanded = true;
    }
    
    notifyListeners();
  }

  void toggleConfigurationExpansion() {
    _isConfigurationExpanded = !_isConfigurationExpanded;
    notifyListeners();
  }

  Future<void> loadDashboardData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock data
      _stats = const DashboardStats(
        totalUsers: 1250,
        activeUsers: 1100,
        inactiveUsers: 150,
        totalDepartments: 12,
        totalDesignations: 25,
        totalRoles: 8,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load dashboard data';
      _isLoading = false;
      notifyListeners();
    }
  }

  void refreshData() {
    loadDashboardData();
  }
}
