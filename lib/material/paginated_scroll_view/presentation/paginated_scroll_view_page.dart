import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_cubit.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaginatedListView<T> extends StatefulWidget {
  final PaginatedCubit<T> cubit;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final ScrollController? controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final bool shrinkWrap;
  final Axis scrollDirection;
  final bool reverse;
  final Widget? loadingWidget;
  final Widget? itemLoadingWidget;
  const PaginatedListView({
    super.key,
    required this.cubit,
    required this.itemBuilder,
    this.controller,
    this.physics,
    this.padding,
    this.shrinkWrap = false,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.loadingWidget,
    this.itemLoadingWidget,
  });

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller ?? ScrollController();
    widget.cubit.loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        widget.cubit.hasMore &&
        !widget.cubit.state.isLoading) {
      widget.cubit.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaginatedCubit<T>, Async<List<T>>>(
      bloc: widget.cubit,
      builder: (context, state) {
        if (state.isLoading && widget.cubit.items.isEmpty) {
          if (widget.loadingWidget != null) {
            return Padding(
              padding: widget.padding ?? const EdgeInsets.all(16),
              child: widget.loadingWidget,
            );
          }
          if (widget.itemLoadingWidget != null) {
            return ListView.builder(
              padding: widget.padding ?? const EdgeInsets.all(16),
              itemCount: 2,
              scrollDirection: widget.scrollDirection,
              reverse: widget.reverse,
              itemBuilder: (ctx, i) => widget.itemLoadingWidget,
            );
          }
          return Padding(
            padding: widget.padding ?? const EdgeInsets.all(16),
            child: const Center(
              child: SpinKitLoadingWidget(),
            ),
          );
        }
        if (state.isFailure) {
          return AppFailWidget(
            onRetry: () => widget.cubit.loadMore(),
          );
        }

        final items = widget.cubit.items;
        final hasMore = widget.cubit.hasMore;

        return RefreshIndicator(
          onRefresh: () => widget.cubit.loadInitial(),
          child: ListView.builder(
            controller: _scrollController,
            physics: widget.physics,
            padding: widget.padding,
            shrinkWrap: widget.shrinkWrap,
            scrollDirection: widget.scrollDirection,
            reverse: widget.reverse,
            itemCount: items.length + (hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < items.length) {
                return widget.itemBuilder(context, items[index]);
              } else {
                return widget.itemLoadingWidget ??
                    widget.loadingWidget ??
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: SpinKitLoadingWidget()),
                    );
              }
            },
          ),
        );
      },
    );
  }
}

class PaginatedGridView<T> extends StatefulWidget {
  final PaginatedCubit<T> cubit;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final SliverGridDelegate gridDelegate;

  final ScrollController? controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final bool shrinkWrap;
  final Axis scrollDirection;
  final bool reverse;
  final Widget? loadingWidget;
  final Widget? itemLoadingWidget;

  const PaginatedGridView({
    super.key,
    required this.cubit,
    required this.itemBuilder,
    required this.gridDelegate,
    this.controller,
    this.physics,
    this.padding,
    this.shrinkWrap = false,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.loadingWidget,
    this.itemLoadingWidget,
  });

  @override
  State<PaginatedGridView<T>> createState() => _PaginatedGridViewState<T>();
}

class _PaginatedGridViewState<T> extends State<PaginatedGridView<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller ?? ScrollController();
    widget.cubit.loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        widget.cubit.hasMore &&
        !widget.cubit.state.isLoading) {
      widget.cubit.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaginatedCubit<T>, Async<List<T>>>(
      bloc: widget.cubit,
      builder: (context, state) {
        if (state.isLoading && widget.cubit.items.isEmpty) {
          return widget.loadingWidget != null
              ? widget.loadingWidget!
              : widget.itemLoadingWidget != null
                  ? GridView.builder(
                      controller: _scrollController,
                      gridDelegate: widget.gridDelegate,
                      physics: widget.physics,
                      padding: widget.padding,
                      shrinkWrap: widget.shrinkWrap,
                      scrollDirection: widget.scrollDirection,
                      reverse: widget.reverse,
                      itemCount: 4,
                      itemBuilder: (ctx, i) => widget.itemLoadingWidget,
                    )
                  : const Center(
                      child: SpinKitLoadingWidget(),
                    );
        }
        if (state.isFailure) {
          return AppFailWidget(
            onRetry: () => widget.cubit.loadMore(),
          );
        }

        final items = widget.cubit.items;
        final hasMore = widget.cubit.hasMore;

        return GridView.builder(
          controller: _scrollController,
          gridDelegate: widget.gridDelegate,
          physics: widget.physics,
          padding: widget.padding,
          shrinkWrap: widget.shrinkWrap,
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          itemCount: items.length + (hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index < items.length) {
              return widget.itemBuilder(context, items[index]);
            } else {
              return widget.itemLoadingWidget ??
                  widget.loadingWidget ??
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: SpinKitLoadingWidget()),
                  );
            }
          },
        );
      },
    );
  }
}

class PaginatedSliverGrid<T> extends StatefulWidget {
  final PaginatedCubit<T> cubit;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final SliverGridDelegate gridDelegate;

  final ScrollController controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final Widget? loadingWidget;
  final Widget? itemLoadingWidget;

  const PaginatedSliverGrid({
    super.key,
    required this.cubit,
    required this.itemBuilder,
    required this.gridDelegate,
    required this.controller,
    this.physics,
    this.padding,
    this.loadingWidget,
    this.itemLoadingWidget,
  });

  @override
  State<PaginatedSliverGrid<T>> createState() => _PaginatedSliverGridState<T>();
}

class _PaginatedSliverGridState<T> extends State<PaginatedSliverGrid<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller;
    widget.cubit.loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        widget.cubit.hasMore) {
      widget.cubit.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaginatedCubit<T>, Async<List<T>>>(
      bloc: widget.cubit,
      builder: (context, state) {
        if (state.isSuccess && state.data != null && state.data!.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppImage(
                      path: AppImages.emptyStateProducts,
                      height: 180,
                    ),
                    Text(appLocalizer.noData),
                  ],
                ),
              ),
            ),
          );
        }
        if (state.isLoading && widget.cubit.items.isEmpty) {
          if (widget.loadingWidget != null) {
            return SliverToBoxAdapter(child: widget.loadingWidget!);
          } else if (widget.itemLoadingWidget != null) {
            return SliverPadding(
              padding: widget.padding ?? EdgeInsets.zero,
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return widget.itemLoadingWidget;
                  },
                  childCount: 4,
                ),
                gridDelegate: widget.gridDelegate,
              ),
            );
          } else {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: SpinKitLoadingWidget()),
              ),
            );
          }
        }

        if (state.isFailure) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: AppFailWidget(
                onRetry: () => widget.cubit.loadMore(),
              ),
            ),
          );
        }

        final items = widget.cubit.items;
        final hasMore = widget.cubit.hasMore;

        return SliverPadding(
          padding: widget.padding ?? EdgeInsets.zero,
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index < items.length) {
                  return widget.itemBuilder(context, items[index]);
                } else {
                  return widget.itemLoadingWidget ??
                      widget.loadingWidget ??
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: SpinKitLoadingWidget()),
                      );
                }
              },
              childCount: items.length + (hasMore ? 1 : 0),
            ),
            gridDelegate: widget.gridDelegate,
          ),
        );
      },
    );
  }
}

class PaginatedSliverListView<T> extends StatefulWidget {
  final PaginatedCubit<T> cubit;
  final Widget Function(BuildContext context, T item) itemBuilder;

  final ScrollController controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final Widget? loadingWidget;
  final Widget? itemLoadingWidget;

  const PaginatedSliverListView({
    super.key,
    required this.cubit,
    required this.itemBuilder,
    required this.controller,
    this.physics,
    this.padding,
    this.loadingWidget,
    this.itemLoadingWidget,
  });

  @override
  State<PaginatedSliverListView<T>> createState() =>
      _PaginatedSliverListViewState<T>();
}

class _PaginatedSliverListViewState<T>
    extends State<PaginatedSliverListView<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller;
    widget.cubit.loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        widget.cubit.hasMore &&
        !widget.cubit.state.isLoading) {
      widget.cubit.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaginatedCubit<T>, Async<List<T>>>(
      bloc: widget.cubit,
      builder: (context, state) {
        if (state.isLoading && widget.cubit.items.isEmpty) {
          if (widget.loadingWidget != null) {
            return SliverToBoxAdapter(child: widget.loadingWidget!);
          } else if (widget.itemLoadingWidget != null) {
            return SliverPadding(
              padding: widget.padding ?? EdgeInsets.zero,
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => widget.itemLoadingWidget!,
                  childCount: 4,
                ),
              ),
            );
          } else {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: SpinKitLoadingWidget()),
              ),
            );
          }
        }

        if (state.isFailure) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: AppFailWidget(
                onRetry: () => widget.cubit.loadMore(),
              ),
            ),
          );
        }

        final items = widget.cubit.items;
        final hasMore = widget.cubit.hasMore;

        return SliverPadding(
          padding: widget.padding ?? EdgeInsets.zero,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index < items.length) {
                  return widget.itemBuilder(context, items[index]);
                } else {
                  return widget.itemLoadingWidget ??
                      widget.loadingWidget ??
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: SpinKitLoadingWidget()),
                      );
                }
              },
              childCount: items.length + (hasMore ? 1 : 0),
            ),
          ),
        );
      },
    );
  }
}
