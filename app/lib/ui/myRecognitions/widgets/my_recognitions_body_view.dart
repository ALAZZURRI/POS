import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import '../../../app.dart';
import '../../../common_view/custom_button_rouned.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/loading_item.dart';
import 'Item_recognition_view.dart';

class MyRecognitionsBodyView extends StatefulWidget {
  const MyRecognitionsBodyView({required this.userId, super.key});

  final String userId;

  @override
  State<StatefulWidget> createState() {
    return _MyRecognitionsBodyViewState();
  }
}

class _MyRecognitionsBodyViewState
    extends BasePageState<MyRecognitionsBodyView, MyRecognitionsBloc> {
  late final _pagingController = CommonPagingController<RecognitionEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(MyRecognitionsPageInitiated(userId: widget.userId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(MyRecognitionsLoadMore(userId: widget.userId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MyRecognitionsBloc, MyRecognitionsState>(
          listenWhen: (previous, current) =>
              previous.recognitionsList != current.recognitionsList,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.recognitionsList);
          },
        ),
        BlocListener<MyRecognitionsBloc, MyRecognitionsState>(
          listenWhen: (previous, current) =>
              previous.exception != current.exception,
          listener: (context, state) {
            _pagingController.error = state.exception;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<MyRecognitionsBloc, MyRecognitionsState>(
      buildWhen: (previous, current) =>
          previous.recognitionsList != current.recognitionsList ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(MyRecognitionsState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(
              MyRecognitionsPageRefreshed(userId: '', completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(MyRecognitionsState state) =>
      CommonPagedListView<RecognitionEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.my_recognitions_label,
          icon: Icons.event,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.my_recognitions_label,
          icon: Icons.event,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, recognition, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemRecognitionView(
                entity: recognition,
                onCallback: (recognition) {
                  showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      showDragHandle: true,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.9,
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Image.network(
                                  '${UrlConstants.imageBaseUrl}${recognition.recognitionTypeIcon}',
                                  fit: BoxFit.contain,
                                  width: 64,
                                  height: 64,
                                ),
                                const SizedBox(height: 16),
                                Center(
                                  child: Text(recognition.byIdName!,
                                      style: AppTextStyles.s14w400Scrim()),
                                ),
                                Center(
                                  child: Text(recognition.recognitiondDate!,
                                      style: AppTextStyles.s14w700Primary()),
                                ),
                                const SizedBox(height: 32),
                                Text(recognition.message!,
                                    style: AppTextStyles.s14w400Scrim()),
                                const SizedBox(height: 32),
                                const Spacer(
                                  flex: 2,
                                ),
                                CustomButtonRouned(
                                  backgroundColor: Colors.black,
                                  title: S.current.done_label,
                                  onPressed: () {},
                                )
                              ],
                            ),
                          ),
                        );
                      });
                  ;
                },
              ),
            ),
          );
        },
      );
}
