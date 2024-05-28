import 'package:chips_choice/chips_choice.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';

class EditInterrestsBodyView extends StatefulWidget {
  const EditInterrestsBodyView(
      {required this.interrests, required this.userInterrests, super.key});

  final List<InterestEntity> userInterrests;
  final List<InterestEntity> interrests;

  @override
  State<EditInterrestsBodyView> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<EditInterrestsBodyView> {
  List<InterestEntity> tags = [];

  @override
  void initState() {
    super.initState();
    tags = widget.userInterrests;
  }

  @override
  Widget build(BuildContext context) {
    return _buildCommonPagedListView(widget.interrests);
  }

  Widget _buildCommonPagedListView(List<InterestEntity> interrests) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              BlocProvider.of<EditInterrestsListBloc>(context)
                  .add(const ManageUserInterrestsButtonPressed());
            },
            child: Text(S.current.interests_explorer_label,
                style: AppTextStyles.s24w700Primary()),
          ),
          Text(S.current.interests_explorer_sub_label,
              style: AppTextStyles.s14w400Scrim()),
          CustomSpace(
              type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
          ChipsChoice<InterestEntity>.multiple(
            wrapped: true,
            value: tags,
            clipBehavior: Clip.antiAlias,
            onChanged: (val) => {
              setState(
                () => tags = val,
              ),
              BlocProvider.of<EditInterrestsListBloc>(context)
                  .add(InterrestsChanged(selectInterrests: tags))
            },
            choiceItems: C2Choice.listFrom<InterestEntity, InterestEntity>(
              source: interrests,
              value: (i, v) => v,
              label: (i, v) => v.interestName,
              tooltip: (i, v) => v.interestName,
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
