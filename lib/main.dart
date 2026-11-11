import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/app_settings/app_settings_notifier.dart';
import 'package:smart_pet_care/common/app_status/app_status.dart';
import 'package:smart_pet_care/common/app_status/app_status_gates.dart';
import 'package:smart_pet_care/common/routes/routes.dart';
import 'package:smart_pet_care/common/services/deep_links.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/app_styles.dart';
import 'package:smart_pet_care/l10n/app_localizations.dart';
import 'package:smart_pet_care/pages/global.dart';

void main() async {
  await Global.init();
  // shared marketplace links (smartpetcare://listing/<id>)
  DeepLinks.init();
  // maintenance / switched off sections (admin website) , before runApp so it
  // gets the back button before the Navigator during maintenance
  AppStatus.instance.start();
  runApp(ProviderScope(child: const MyApp()));
  // ProviderScope : It “activates Riverpod for the whole app”
}

final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // language / dark mode changed in settings -> rebuild with the new locale & theme
    ref.watch(appSettingsProvider);
    return ScreenUtilPlusInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (_) => tr.appTitle,
          theme: AppTheme.themeData(),
          locale: AppLocale.locale,
          // texts of the app (lib/l10n) + of flutter's own widgets (date picker , back button ...)
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          navigatorKey: navKey,
          // maintenance mode (admin website) covers every page
          builder: (context, child) =>
              MaintenanceGate(child: child ?? const SizedBox.shrink()),
          // onGenerateRoute : Better for larger apps or when passing arguments
          // if your app is using onGenerateRoute, then calling Navigator.pushNamed() will trigger onGenerateRoute.
          onGenerateRoute: (settings) {
            return AppPages.generateRouteSettings(settings);
          },
        );
      },
    );
  }
}

//You're not storing 1 in appCount.
// You're storing a Provider object.
// print(appCount);
// does NOT print: 1
// It prints something like: Provider<int>
final appCount = StateProvider<int>((ref) {
  // Provider<int>((ref){}): It creates a piece of data , gives you a value that cannot be changed.
  // StateProvider<int>((ref){}) : gives you a value that can change.
  return 3;
});

class MyHomePage extends ConsumerWidget {
  // ConsumerWidget : A widget that gives you access to ref so you can use providers inside UI
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // state variables are stored in the State object
    // ref : is your toolbox to interact with providers
    // ref.watch : Keep tracking this provider continuously (It is continuous tracking)
    // ref.refresh : Force restart the provider once (It runs only when you trigger it)
    // ref.read : Just give me value once
    // provider is autoDispose , without watch only read will not update because after update then will autodispose , watch will keep listening
    final count = ref.watch(appCount);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('Riverpod App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Hero(
              tag: 'num',
              child: Material(
                child: Text(
                  '$count',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            heroTag: '1',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return SecondPage();
                  },
                ),
              );
            },
            // ref.read(appCount) :	Current value
            // ref.watch(appCount) :	Current value + keeps listening
            // ref.read(appCount.notifier) :	Controller/notifier (used to change the value)
            tooltip: 'Increment',
            child: const Icon(Icons.next_plan),
          ),
          FloatingActionButton(
            heroTag: '2',
            onPressed: () {
              ref.read(appCount.notifier).state++;
            },
            // ref.read(appCount) :	Current value
            // ref.watch(appCount) :	Current value + keeps listening
            // ref.read(appCount.notifier) :	Controller/notifier (used to change the value)
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

class SecondPage extends ConsumerWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count2 = ref.watch(appCount);
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Hero(
          // That “red text + yellow underline for a millisecond” is not Riverpod or your logic — it’s Flutter’s debug paint + Hero animation behavior.
          // So hero work fine with image , icon , container
          // dont use text so wrap with material or container
          tag: 'num',
          child: Material(
            child: Text('$count2', style: TextStyle(fontSize: 100.sp)),
          ),
        ),
      ),
    );
  }
}
