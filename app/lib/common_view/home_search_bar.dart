import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../app.dart';
import '../utils/app_extension.dart';
import '../utils/app_values.dart';

class HomeSearchBarView extends StatelessWidget {
  const HomeSearchBarView({super.key});
  @override
  @override
  Widget build(BuildContext context) {
    return _buildContainer(
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      _buildTextField(context),
      Divider(
        height: AppValues.s32,
        thickness: 2.0,
        color: Colors.white.withOpacity(0.10),
      ),
      IconCircle(
        icon: Icons.public,
        iconTint: Colors.grey,
        backgroundColor: Colors.transparent,
        onTap: () {
          // navigator.showModalBottomSheet(
          //   AppPopupInfo.filterPostsBottmSheet(
          //     onPublicPressed: Func0(() async {
          //       BlocProvider.of<HomeBloc>(context)
          //           .add(const HomeContentPageInitiated());
          //     }),
          //     onPrivatePressed: Func0(() async {}),
          //   ),
          //   useRootNavigator: false,
          //   enableDrag: true,
          // );
        },
      ),
      const SizedBox(
        width: AppValues.s16,
      )
    ]));
  }

  Widget _buildTextField(BuildContext context) {
    return Expanded(
      child: TextField(
        onTap: () {
          final AppNavigator navigator = GetIt.instance.get<AppNavigator>();

          navigator.push(const AppRouteInfo.settings());
          print('object');
        },
        decoration: InputDecoration(
          hintText: S.current.search_label,
          hintStyle: context.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          border: InputBorder.none,
          prefixIcon: const Icon(
            Icons.search,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildContainer(Widget child) {
    return Container(
        padding: const EdgeInsets.all(AppValues.p8),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(AppValues.s32),
          color: Colors.white.withOpacity(0.10),
        ),
        child: child);
  }
}
