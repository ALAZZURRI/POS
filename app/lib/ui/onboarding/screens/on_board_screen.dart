import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_onboard/flutter_onboard.dart';

import '../../../app.dart';
import '../../../common_view/container_background_gradient.dart';
import '../widgets/dot_indicator.dart';
import '../widgets/onboarding_page.dart';
import '../widgets/size_config.dart';

@RoutePage()
class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  _OnboardScreenState createState() => _OnboardScreenState();
}

class _OnboardScreenState extends BasePageState<OnboardScreen, OnboardBloc> {
  late PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  Widget buildPage(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: ContainerBackgroundGradient(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 3,
                child: PageView.builder(
                  physics: const BouncingScrollPhysics(),
                  controller: _controller,
                  onPageChanged: (value) {
                    setState(() => _currentPage = value);
                  },
                  itemCount: getBoardData().length,
                  itemBuilder: (context, index) =>
                      OnboardingPage(content: getBoardData()[index]),
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        getBoardData().length,
                        (index) =>
                            DotIndicator(isActive: _currentPage == index),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: _currentPage + 1 == getBoardData().length
                          ? ElevatedButton(
                              onPressed: () {
                                bloc.add(const OnboardingCompletedEvent());
                              },
                              style: _buttonStyle(context),
                              child: Text(
                                S.current.getting_started,
                                style: AppTextStyles.s14w400Secondary(),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    bloc.add(const OnboardingCompletedEvent());
                                  },
                                  style: TextButton.styleFrom(
                                    textStyle: _buttonTextStyle(context),
                                  ),
                                  child: Text(S.current.skip,
                                      style: AppTextStyles.s14w700Secondary()),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    _controller.nextPage(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      curve: Curves.easeIn,
                                    );
                                  },
                                  style: _buttonStyle(context),
                                  child: Text(
                                    S.current.next,
                                    style: AppTextStyles.s14w400Secondary(),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.defaultAppColor.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(50),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.screenW! <= 550 ? 64 : SizeConfig.screenW! * 0.2,
        vertical: SizeConfig.screenW! <= 550 ? 16 : 16,
      ),
      textStyle: TextStyle(
        fontSize: SizeConfig.screenW! <= 550 ? 13 : 17,
      ),
    );
  }

  TextStyle _buttonTextStyle(BuildContext context) {
    return TextStyle(
      color: Colors.red,
      fontWeight: FontWeight.w600,
      fontSize: SizeConfig.screenW! <= 550 ? 13 : 17,
    );
  }
}

List<OnBoardModel> getBoardData() {
  return [
    OnBoardModel(
      title: S.current.onboard_title_1,
      description: S.current.onboard_desc_1,
      imgUrl: Assets.images.image.path,
    ),
    OnBoardModel(
      title: S.current.onboard_title_2,
      description: S.current.onboard_desc_2,
      imgUrl: Assets.images.image2.path,
    ),
    OnBoardModel(
      title: S.current.onboard_title_3,
      description: S.current.onboard_title_2,
      imgUrl: Assets.images.image3.path,
    ),
  ];
}
