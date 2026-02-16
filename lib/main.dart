import 'package:flutter/material.dart';
import 'package:flutter_lazy_loading/model/list_item.dart';
import 'package:flutter_lazy_loading/state/state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:progress_indicators/progress_indicators.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

/// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

/// The home page of the application that displays the lazy loading list.
class MyHomePage extends ConsumerWidget{
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var isLoadingState = ref.watch(loadingState);
    var dataLoaded = ref.watch(listState);

    return Scaffold(
      appBar: AppBar(title: Text(title),),
      body: LazyLoadScrollView(
          isLoading: isLoadingState,
          onEndOfPage: () => _loadMoreItem(context, ref),
         child: Scrollbar(
             child: ListView(
               children: [
                 ListView.builder(
                   shrinkWrap: true,
                     physics: NeverScrollableScrollPhysics(),
                     itemCount: dataLoaded.length,
                     itemBuilder: (context,position){
                      return MyListItem(position);
                     }
                 ),
                 isLoadingState == true ? JumpingDotsProgressIndicator(fontSize: 40.0,)
                     :
                     Container(),
               ],
             )
         ),
      ),
    );
  }

  /// Simulates a lazy load operation.
  ///
  /// Sets loading state to true, waits for 3 seconds, adds new items to the list,
  /// and then sets loading state to false.
  Future<void> _loadMoreItem(BuildContext context, WidgetRef ref) async{
    ref.read(loadingState.notifier).set(true);
    await Future.delayed(const Duration(seconds: 3));
    ref.read(listState.notifier).addAll(List.generate(10, (index) =>
    ref.read(listState).length + index));

    ref.read(loadingState.notifier).set(false);
  }
}

