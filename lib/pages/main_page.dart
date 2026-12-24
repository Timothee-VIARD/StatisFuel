import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/profile/profile_cubit.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/pages/history/history_page.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/insets.dart';

import '../global/bottom_navigation_bar/bottom_navigation_bar.dart';
import '../global/header.dart';
import 'dashboard/dashboard_page.dart';
import 'statistics/statistics_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_onPageChanged);
  }

  void _onPageChanged() {
    if (!_pageController.hasClients || _isKeyboardVisible) return;

    FocusScope.of(context).unfocus();

    final int newIndex = _pageController.page!.round();
    if (_selectedIndex != newIndex) {
      setState(() {
        _selectedIndex = newIndex;
      });
    }
  }

  void _onIndexChanged(int index) {
    if (_selectedIndex == index || _isKeyboardVisible) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _selectedIndex = index;
    });

    _pageController.jumpToPage(index);
  }

  void _showDashboard() {
    if (mounted) {
      _onIndexChanged(0);
    }
  }

  void _keyboardVisibilityListener() {
    final isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;
    if (isKeyboardVisible != _isKeyboardVisible) {
      setState(() {
        _isKeyboardVisible = isKeyboardVisible;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _keyboardVisibilityListener();
    // New keys rebuild the pages with the new language, formats and data; the
    // current page stays selected.
    final region = context.watch<RegionCubit>().state;
    final revision = context.watch<ProfileCubit>().state;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + AppConfig.padding * 3,
          bottom: bottomSpaceOf(
            context,
            AppConfig.padding * 3,
            ignoreKeyboard: true,
          ),
        ),
        child: Column(
          spacing: AppConfig.spacing,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
              child: HeaderSection(
                key: ValueKey(region),
                onReset: _showDashboard,
              ),
            ),
            Expanded(
              child: PageView(
                clipBehavior: Clip.none,
                controller: _pageController,
                physics: _isKeyboardVisible
                    ? const NeverScrollableScrollPhysics()
                    : const ClampingScrollPhysics(),
                children: [
                  DashboardPage(key: ValueKey((0, region, revision))),
                  StatisticsPage(key: ValueKey((1, region, revision))),
                  HistoryPage(key: ValueKey((2, region, revision))),
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
              child: CustomNavigationBar(
                onIndexChanged: _onIndexChanged,
                selectedIndex: _selectedIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageChanged);
    _pageController.dispose();
    super.dispose();
  }
}
