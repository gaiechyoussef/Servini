import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/config/enums/loader_type_enum.dart';
import 'package:srp/generated/l10n.dart';

class BaseWidget<B extends BlocBase<S>, S> extends StatefulWidget {
  const BaseWidget({
    super.key,
    required this.bloc,
    required this.child,
    this.showLoader = false,
    this.loaderType = LoaderType.circular,
    this.onInit,
    this.onDispose,
    this.listenWhen,
    this.buildWhen,
    this.listener,
    this.loaderColor,
    this.overlayColor,
    this.customLoader,
    this.errorWidget,
    this.emptyWidget,
  });

  final B bloc;
  final Widget child;
  final bool showLoader;
  final LoaderType loaderType;

  /// Called once when the widget is initialized
  final Future<void> Function()? onInit;

  /// Called when the widget is disposed
  final void Function()? onDispose;

  /// Controls when the listener is called (for BlocListener functionality)
  final bool Function(S previous, S current)? listenWhen;

  /// Controls when the widget rebuilds (for BlocBuilder functionality)
  final bool Function(S previous, S current)? buildWhen;

  /// Listener for state changes
  final void Function(BuildContext context, S state)? listener;

  /// Custom loader color
  final Color? loaderColor;

  /// Overlay background color when loading
  final Color? overlayColor;

  /// Custom loader widget (overrides loaderType)
  final Widget? customLoader;

  /// Widget to show on error state
  final Widget Function(BuildContext context, String error)? errorWidget;

  /// Widget to show on empty state
  final Widget? emptyWidget;

  @override
  State<BaseWidget<B, S>> createState() => _BaseWidgetState<B, S>();
}

class _BaseWidgetState<B extends BlocBase<S>, S> extends State<BaseWidget<B, S>>
    with WidgetsBindingObserver {
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initAsync();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.onDispose?.call();
    super.dispose();
  }

  @override
  void didUpdateWidget(BaseWidget<B, S> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reinitialize if bloc changes
    if (oldWidget.bloc != widget.bloc) {
      _initAsync();
    }
  }

  Future<void> _initAsync() async {
    if (widget.onInit != null) {
      if (mounted) setState(() => _isLoading = true);
      try {
        await widget.onInit!();
        if (mounted) setState(() => _errorMessage = null);
      } catch (e) {
        if (mounted) {
          setState(() => _errorMessage = e.toString());
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    } else {
      _isLoading = widget.showLoader;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<B>.value(
      value: widget.bloc,
      child: widget.listener != null
          ? BlocListener<B, S>(
              listenWhen: widget.listenWhen,
              listener: widget.listener!,
              child: _buildContent(),
            )
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    if (widget.buildWhen != null) {
      return BlocBuilder<B, S>(
        buildWhen: widget.buildWhen,
        builder: (context, state) => _buildBody(context, state),
      );
    }
    return _buildBody(context, widget.bloc.state);
  }

  Widget _buildBody(BuildContext context, S state) {
    // Show error widget if available
    if (_errorMessage != null && widget.errorWidget != null) {
      return widget.errorWidget!(context, _errorMessage!);
    }

    return Stack(
      children: [
        widget.child,
        if (_isLoading) _buildLoaderOverlay(),
        if (_errorMessage != null && widget.errorWidget == null)
          _buildDefaultErrorWidget(),
      ],
    );
  }

  Widget _buildLoaderOverlay() {
    return Positioned.fill(
      child: Container(
        color: widget.overlayColor ?? Colors.black.withValues(alpha: .3),
        alignment: Alignment.center,
        child: widget.customLoader ?? _getLoaderByType(),
      ),
    );
  }

  Widget _getLoaderByType() {
    final color = widget.loaderColor;

    switch (widget.loaderType) {
      case LoaderType.circular:
        return CircularProgressIndicator(
          valueColor:
              color != null ? AlwaysStoppedAnimation<Color>(color) : null,
        );
      case LoaderType.linear:
        return SizedBox(
          width: 200,
          child: LinearProgressIndicator(
            valueColor:
                color != null ? AlwaysStoppedAnimation<Color>(color) : null,
          ),
        );
      case LoaderType.shimmer:
        return Container(
          width: 100,
          height: 20,
          decoration: BoxDecoration(
            color: color ?? Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
    }
  }

  Widget _buildDefaultErrorWidget() {
    return Positioned.fill(
      child: Container(
        color: Colors.white.withValues(alpha: .95),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  _errorMessage ?? Localized.of(context).uknown_error_occured,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
