import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/base_widget.dart';
import '../../../../common_view/custom_spacer.dart';
import '../../../../common_view/text_input.dart';
import 'award_item.dart';

class CreateOrEditChallengeForm extends BaseWidget {
  CreateOrEditChallengeForm({required this.isEditMode, super.key});

  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController categoryController = TextEditingController();
    final TextEditingController durationController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    final GlobalKey<FormState> globalKey = GlobalKey();

    return Form(
      key: globalKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(S.current.information_challenge_label),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
            MyTextFormField(
                hintText: S.current.challenge_name_hint,
                lable: S.current.challenge_name_hint,
                keyboardType: TextInputType.name,
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.current.requiredField;
                  }
                  return null;
                },
                maxLines: 1),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            CustomDropdownMenu(
              dropdownController: categoryController,
              itemList: list,
            ),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            MyTextFormField(
                hintText: S.current.challenge_duration_hint,
                lable: S.current.challenge_duration_label,
                keyboardType: TextInputType.name,
                controller: durationController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.current.requiredField;
                  }
                  return null;
                },
                maxLines: 1),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            MyTextFormField(
                hintText: S.current.challenge_description_hint,
                lable: S.current.challenge_description_label,
                keyboardType: TextInputType.name,
                controller: descriptionController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.current.requiredField;
                  }
                  return null;
                },
                maxLines: 10),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
            _buildChallengesCategories(),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            FilledButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size.fromHeight(Dimens.d42.responsive()),
              ),
              onPressed: () {
                navigator.showDialog(
                  AppPopupInfo.successDialog(
                    title: S.current.create_challenge_title_label,
                    message: S.current.create_challenge_title_label,
                    onPositiveButtonPressed: Func0(() async {}),
                    onNeutralButtonPressed: Func0(() async {}),
                  ),
                  useRootNavigator: true,
                );
              },
              child: Text(isEditMode
                  ? S.current.create_challenge_lable
                  : S.current.edit_challenge_lable),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildChallengesCategories() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        S.current.awards_label,
        style: AppTextStyles.s18w700Primary(),
      ),
      CustomSpace(
          type: SpaceType.verticalSpace, spaceValue: Dimens.d8.responsive()),
      Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: AwardItem(
              title: S.current.TOP_1_lable,
              subtitle: S.current.select_award_lable,
              cardColor: AppColors.gold,
              onTapCallback: () {},
            ),
          ),
          Expanded(
            child: AwardItem(
              title: S.current.TOP_2_lable,
              subtitle: S.current.select_award_lable,
              cardColor: AppColors.silver,
              onTapCallback: () {},
            ),
          ),
          Expanded(
            child: AwardItem(
              title: S.current.TOP_3_lable,
              subtitle: S.current.select_award_lable,
              cardColor: AppColors.bronze,
              onTapCallback: () {},
            ),
          )
        ],
      ),
      CustomSpace(
          type: SpaceType.verticalSpace, spaceValue: Dimens.d16.responsive()),
    ],
  );
}

Widget _buildSectionTitle(String title) {
  return Text(
    title,
    style: AppTextStyles.s18w700Primary(),
  );
}

List<String> list = <String>['Coding', 'Health', 'Social', 'Charitable'];

class CustomDropdownMenu extends StatefulWidget {
  final TextEditingController dropdownController;
  final List<String> itemList; // Add the list parameter

  const CustomDropdownMenu({
    required this.dropdownController,
    required this.itemList, // Initialize the list parameter
    super.key,
  });

  @override
  State<CustomDropdownMenu> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenu> {
  String dropdownValue = list.first;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      width: MediaQuery.sizeOf(context).width,
      hintText: S.current.category_hint,
      expandedInsets: const EdgeInsets.all(0),
      controller: widget.dropdownController,
      onSelected: (String? value) {
        // This is called when the user selects an item.
        setState(() {
          dropdownValue = value!;
        });
      },
      dropdownMenuEntries:
          widget.itemList.map<DropdownMenuEntry<String>>((String value) {
        return DropdownMenuEntry<String>(value: value, label: value);
      }).toList(),
    );
  }
}



//  showModalBottomSheet(
//                     context: context,
//                     isScrollControlled: true,
//                     showDragHandle: true,
//                     builder: (context) {
//                       return const FractionallySizedBox(
//                         heightFactor: 0.9,
//                         child: MyApp(),
//                       );
//                     });
