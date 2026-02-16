//Create random 10 first item

import 'package:flutter_lazy_loading/model/list_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final listState = NotifierProvider<DemoItemList, List<int>>(DemoItemList.new);

class LoadingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}

final loadingState = NotifierProvider<LoadingNotifier, bool>(LoadingNotifier.new);
