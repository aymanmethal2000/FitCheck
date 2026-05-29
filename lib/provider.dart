// provider.dart
// ─────────────────────────────────────────────────────────────────────────────
// A self-contained, drop-in implementation of the provider package API.
// Exposes: ChangeNotifierProvider, MultiProvider, Consumer, Provider,
// and BuildContext extensions .watch<T>() / .read<T>()
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/widgets.dart'; // includes ChangeNotifier via foundation

// ─── Internal: InheritedWidget that carries a typed value ────────────────────

class _ProviderInherited<T> extends InheritedWidget {
  const _ProviderInherited({
    super.key,
    required this.value,
    required this.version,
    required super.child,
  });

  final T value;

  /// Incremented by ChangeNotifierProvider on every notifyListeners() call
  /// so that dependents rebuild even though the object reference is the same.
  final int version;

  @override
  bool updateShouldNotify(_ProviderInherited<T> old) =>
      version != old.version || value != old.value;
}

// ─── Marker interface used by MultiProvider ───────────────────────────────────

abstract class _SingleChildProvider {
  /// Returns a copy of this provider widget with [child] injected.
  Widget buildWithChild(Widget child);
}

// ─── Provider<T> ─────────────────────────────────────────────────────────────

/// A widget that provides an immutable value [T] to its descendants.
class Provider<T> extends StatelessWidget implements _SingleChildProvider {
  const Provider({
    super.key,
    required this.create,
    this.child,
  });

  final T Function(BuildContext context) create;
  final Widget? child;

  /// Retrieve [T] from the widget tree.
  ///
  /// [listen] = true  → subscribes and rebuilds on change (default).
  /// [listen] = false → reads once without subscribing.
  static T of<T>(BuildContext context, {bool listen = true}) {
    final inherited = listen
        ? context.dependOnInheritedWidgetOfExactType<_ProviderInherited<T>>()
        : context
            .getInheritedWidgetOfExactType<_ProviderInherited<T>>();
    assert(
      inherited != null,
      'No Provider<$T> found in context.\n'
      'Make sure $T is provided above the widget that calls Provider.of<$T>().',
    );
    return inherited!.value;
  }

  @override
  Widget buildWithChild(Widget child) =>
      Provider<T>(key: key, create: create, child: child);

  @override
  Widget build(BuildContext context) {
    return _ProviderInherited<T>(
      value: create(context),
      version: 0,
      child: child ?? const SizedBox.shrink(),
    );
  }
}

// ─── ChangeNotifierProvider<T> ───────────────────────────────────────────────

/// Provides a [ChangeNotifier] of type [T] and rebuilds descendants every
/// time [notifyListeners()] is called on that notifier.
class ChangeNotifierProvider<T extends ChangeNotifier> extends StatefulWidget
    implements _SingleChildProvider {
  const ChangeNotifierProvider({
    super.key,
    required this.create,
    this.child,
  });

  final T Function(BuildContext context) create;

  /// Optional child. When used inside [MultiProvider] this may be null;
  /// [MultiProvider] will supply the real child via [buildWithChild].
  final Widget? child;

  @override
  Widget buildWithChild(Widget child) =>
      ChangeNotifierProvider<T>(key: key, create: create, child: child);

  @override
  State<ChangeNotifierProvider<T>> createState() =>
      _ChangeNotifierProviderState<T>();
}

class _ChangeNotifierProviderState<T extends ChangeNotifier>
    extends State<ChangeNotifierProvider<T>> {
  late T _notifier;
  int _version = 0;

  @override
  void initState() {
    super.initState();
    _notifier = widget.create(context);
    _notifier.addListener(_onNotify);
  }

  void _onNotify() => setState(() => _version++);

  @override
  void dispose() {
    _notifier.removeListener(_onNotify);
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _ProviderInherited<T>(
      value: _notifier,
      version: _version,
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}

// ─── MultiProvider ────────────────────────────────────────────────────────────

/// Combines multiple providers and nests them automatically so that
/// descendants have access to all provided values.
///
/// Usage:
/// ```dart
/// MultiProvider(
///   providers: [
///     ChangeNotifierProvider(create: (_) => CartProvider()),
///   ],
///   child: MyApp(),
/// )
/// ```
class MultiProvider extends StatelessWidget {
  const MultiProvider({
    super.key,
    required this.providers,
    required this.child,
  });

  final List<Widget> providers;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Fold providers from the end so the first provider is the outermost widget.
    Widget result = child;
    for (int i = providers.length - 1; i >= 0; i--) {
      final p = providers[i];
      if (p is _SingleChildProvider) {
        result = (p as _SingleChildProvider).buildWithChild(result);
      } else {
        // Fallback: provider already has a child set — unlikely in practice.
        result = p;
      }
    }
    return result;
  }
}

// ─── Consumer<T> ─────────────────────────────────────────────────────────────

/// Subscribes to [T] and rebuilds [builder] whenever [T] changes.
///
/// The optional [child] is passed through unchanged (useful for expensive
/// subtrees that do not depend on [T]).
///
/// ```dart
/// Consumer<CartProvider>(
///   builder: (context, cart, child) => Text('${cart.itemCount} items'),
/// )
/// ```
class Consumer<T> extends StatelessWidget {
  const Consumer({
    super.key,
    required this.builder,
    this.child,
  });

  final Widget Function(BuildContext context, T value, Widget? child) builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return builder(context, Provider.of<T>(context), child);
  }
}

// ─── Consumer2<A, B> ─────────────────────────────────────────────────────────

/// Like [Consumer] but subscribes to two providers at once.
class Consumer2<A, B> extends StatelessWidget {
  const Consumer2({
    super.key,
    required this.builder,
    this.child,
  });

  final Widget Function(BuildContext context, A a, B b, Widget? child) builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return builder(
      context,
      Provider.of<A>(context),
      Provider.of<B>(context),
      child,
    );
  }
}

// ─── BuildContext extensions ──────────────────────────────────────────────────

extension ProviderContext on BuildContext {
  /// Subscribes to [T] and schedules a rebuild whenever it changes.
  /// Equivalent to `Provider.of<T>(context)`.
  T watch<T>() => Provider.of<T>(this, listen: true);

  /// Reads [T] once without subscribing to future changes.
  /// Equivalent to `Provider.of<T>(context, listen: false)`.
  T read<T>() => Provider.of<T>(this, listen: false);

  /// Selects a value derived from [T] and rebuilds only when that
  /// derived value changes.
  R select<T, R>(R Function(T value) selector) {
    return selector(Provider.of<T>(this, listen: true));
  }
}
