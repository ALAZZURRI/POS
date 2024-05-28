import 'package:flutter/material.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';

enum InitialAppRoute {
  login,
  main,
}

enum LanguageCode {
  en(
    localeCode: LocaleConstants.en,
    serverValue: ServerRequestResponseConstants.en,
  ),
  ja(
    localeCode: LocaleConstants.ja,
    serverValue: ServerRequestResponseConstants.ar,
  );

  const LanguageCode({
    required this.localeCode,
    required this.serverValue,
  });
  final String localeCode;
  final String serverValue;

  static const defaultValue = ja;
}

enum NotificationType {
  unknown,
  newPost,
  liked;

  static const defaultValue = unknown;
}

enum BottomTab {
  home(icon: Icon(Icons.home), activeIcon: Icon(Icons.home)),
  communities(icon: Icon(Icons.groups), activeIcon: Icon(Icons.groups)),
  leaderboard(
      icon: Icon(Icons.leaderboard), activeIcon: Icon(Icons.leaderboard)),
  profile(icon: Icon(Icons.person), activeIcon: Icon(Icons.person));

  const BottomTab({
    required this.icon,
    required this.activeIcon,
  });
  final Icon icon;
  final Icon activeIcon;

  String get title {
    switch (this) {
      case BottomTab.home:
        return S.current.home_label;
      case BottomTab.communities:
        return S.current.communities_label;
      case BottomTab.leaderboard:
        return S.current.leaderboard_label;
      case BottomTab.profile:
        return S.current.hub_label;
    }
  }
}

enum FilterPostType {
  public,
  private;

  static const defaultValue = public;
}
