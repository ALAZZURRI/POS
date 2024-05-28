import 'package:chips_choice/chips_choice.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';

class EditSkillsBodyView extends StatefulWidget {
  const EditSkillsBodyView(
      {required this.skills, required this.userSkills, super.key});

  final List<SkillEntity> userSkills;
  final List<SkillEntity> skills;

  @override
  State<EditSkillsBodyView> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<EditSkillsBodyView> {
  List<SkillEntity> tags = [];

  @override
  void initState() {
    super.initState();
    tags = widget.userSkills;
  }

  @override
  Widget build(BuildContext context) {
    return _buildCommonPagedListView(widget.skills);
  }

  Widget _buildCommonPagedListView(List<SkillEntity> skills) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              BlocProvider.of<EditSkillsListBloc>(context)
                  .add(const ManageUserSkillsButtonPressed());
            },
            child: Text(S.current.skills_share_label,
                style: AppTextStyles.s24w700Primary()),
          ),
          Text(S.current.skills_share_sub_label,
              style: AppTextStyles.s14w400Scrim()),
          CustomSpace(
              type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
          ChipsChoice<SkillEntity>.multiple(
            wrapped: true,
            value: tags,
            clipBehavior: Clip.antiAlias,
            onChanged: (val) => {
              setState(
                () => tags = val,
              ),
              BlocProvider.of<EditSkillsListBloc>(context)
                  .add(SkillsChanged(selectSkills: tags))
            },
            choiceItems: C2Choice.listFrom<SkillEntity, SkillEntity>(
              source: skills,
              value: (i, v) => v,
              label: (i, v) =>
                  v.skillName,
              tooltip: (i, v) => v
                  .skillName,
            ),
            choiceStyle: C2ChipStyle.outlined(
              foregroundStyle: AppTextStyles.s14w700Scrim(),
              borderRadius: const BorderRadius.all(Radius.circular(32)),
              selectedStyle: C2ChipStyle.outlined(
                  foregroundStyle: AppTextStyles.s14w700Primary()),
            ),
          ),
        ],
      ),
    );
  }
}
