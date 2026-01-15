import 'package:flutter/material.dart';

import '../features/weight_management/pages/weight_management_page.dart';

class AppRoutes {
  static const String initial = '/';
  static const String weightManagement = '/weight-management';

  static final Map<String, WidgetBuilder> routes = {
    initial: (_) => const WeightManagementPage(),
    weightManagement: (_) => const WeightManagementPage(),
  };
}
