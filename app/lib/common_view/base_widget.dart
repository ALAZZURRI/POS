import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

abstract class BaseWidget extends StatelessWidget {
  final AppNavigator navigator = GetIt.instance.get<AppNavigator>();

  BaseWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
