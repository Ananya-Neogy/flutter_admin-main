import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/app_constants.dart';
import '../../provider/dashboard_provider.dart';
import '../../model/dashboard_model.dart';

class DashboardSidebar extends StatelessWidget {
  const DashboardSidebar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      color: AppColors.surface,
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _buildSidebarItems(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            ),
            child: const Icon(
              Icons.admin_panel_settings,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: AppSizes.md),
          const Text(
            'Admin Panel',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItems(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
          itemCount: provider.sidebarItems.length,
          itemBuilder: (context, index) {
            final item = provider.sidebarItems[index];
            return Column(
              children: [
                _buildSidebarItem(context, item, provider),
                if (item.hasSubItems && 
                    item.route == '/configuration' && 
                    provider.isConfigurationExpanded)
                  ...item.subItems!.map((subItem) => 
                    _buildSubItem(context, subItem, provider)).toList(),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildSidebarItem(
    BuildContext context,
    SidebarItem item,
    DashboardProvider provider,
  ) {
    final isSelected = provider.selectedRoute == item.route;
    final isConfigurationItem = item.route == '/configuration';
    final isExpanded = isConfigurationItem && provider.isConfigurationExpanded;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSizes.md,
        vertical: AppSizes.xs,
      ),
      child: Material(
        color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        child: InkWell(
          onTap: () {
            if (isConfigurationItem) {
              provider.toggleConfigurationExpansion();
            } else {
              provider.setSelectedRoute(item.route);
              _handleNavigation(context, item.route);
            }
          },
          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.md,
            ),
            child: Row(
              children: [
                Icon(
                  _getIconData(item.icon),
                  size: 20,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                ),
                if (item.hasSubItems)
                  AnimatedRotation(
                    turns: isExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubItem(
    BuildContext context,
    SidebarItem subItem,
    DashboardProvider provider,
  ) {
    final isSelected = provider.selectedRoute == subItem.route;

    return Container(
      margin: const EdgeInsets.only(
        left: AppSizes.xxl,
        right: AppSizes.md,
        bottom: AppSizes.xs,
      ),
      child: Material(
        color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        child: InkWell(
          onTap: () {
            provider.setSelectedRoute(subItem.route);
            _handleNavigation(context, subItem.route);
          },
          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.sm,
            ),
            child: Row(
              children: [
                Icon(
                  _getIconData(subItem.icon),
                  size: 18,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Text(
                    subItem.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'dashboard':
        return Icons.dashboard;
      case 'settings':
        return Icons.settings;
      case 'business':
        return Icons.business;
      case 'work':
        return Icons.work;
      case 'security':
        return Icons.security;
      default:
        return Icons.circle;
    }
  }

  void _handleNavigation(BuildContext context, String route) {
    // Handle navigation based on route
    switch (route) {
      case '/dashboard':
        // Already on dashboard
        break;
      case '/configuration':
        // Configuration parent - just toggle expansion
        break;
      case '/configuration/department':
        // Navigate to department
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Navigating to Department')),
        );
        break;
      case '/configuration/designation':
        // Navigate to designation
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Navigating to Designation')),
        );
        break;
      case '/configuration/role-permission':
        // Navigate to role & permission
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Navigating to Role & Permission')),
        );
        break;
      default:
        break;
    }
  }
}
