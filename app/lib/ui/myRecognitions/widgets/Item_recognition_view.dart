import 'package:dartx/dartx.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../resource/generated/assets.gen.dart';
import '../../../resource/styles/app_text_styles.dart';

class ItemRecognitionView extends StatelessWidget {
  const ItemRecognitionView(
      {required this.entity, required this.onCallback, super.key});

  final RecognitionEntity entity;
  final void Function(RecognitionEntity) onCallback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      onTap: () {
        onCallback.invoke(entity);
      },
      leading: Image.network(
        '${UrlConstants.imageBaseUrl}${entity.recognitionTypeIcon}',
        fit: BoxFit.cover,
      ),
      title: Text(
        entity.recognitionTypeName!,
        style: AppTextStyles.s18w700Primary(),
      ),
      subtitle: Text('${entity.byIdName!} . ${entity.recognitiondDate!}'),
      trailing: GradientContainer(
        amount: entity.amount!,
      ),
    );
  }
}

class GradientContainer extends StatelessWidget {
  const GradientContainer({required this.amount, super.key});

  final int amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.0,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF4D743), // Orange color (F4D743 in hex)
            Color(0xFFFF0606),
          ],
        ),
        borderRadius: BorderRadius.circular(32.0), // Add rounded corners
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Image.asset(
              Assets.images.icHomeAppLogo.path,
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 8), // Add spacing between image and text
            Expanded(
              child: Text(
                '${amount}',
                style: AppTextStyles.s16w500Primary(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
