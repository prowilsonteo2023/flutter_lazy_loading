//Create random 10 first item

import 'package:flutter_lazy_loading/model/list_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider for the list of items.
// Exposes a [DemoItemList] notifier which manages a List<int>.
final listState = NotifierProvider<DemoItemList, List<int>>(DemoItemList.new);

/// Notifier to manage the loading state of the application.
class LoadingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  /// Sets the loading state to [value].
  void set(bool value) => state = value;
}

// Provider for the loading state.
// Exposes a boolean indicating if an async operation is in progress.
final loadingState = NotifierProvider<LoadingNotifier, bool>(LoadingNotifier.new);
