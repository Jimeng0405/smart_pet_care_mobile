import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'welcome_notifier.g.dart';

// part : Treat .dart + .g.dart as ONE file , This file and the generated file are ONE file split into two parts
// .g stand for generated
// .g.dart = generated Dart file

@riverpod
// @riverpod → tells Riverpod to generate provider
// _$IndexDot → auto-generated base class
// build() → initial value (starting state)
class IndexDot extends _$IndexDot {
  @override
  int build() {
    return 0;
  }

  void changeIndex(int value) {
    state = value;
  }
}

// run this in terminal to create the _$IndexDot : dart run build_runner build --delete-conflicting-outputs
// build : Generate code ONE TIME and stop
// watch : Keep watching files continuously
// --delete-conflicting-outputs : If old generated files conflict with new ones → delete old and regenerate
// build_runner scans your code → riverpod_generator recognizes @riverpod → generates code
// build_runner : A tool that generates code.
// riverpod_annotation : The @riverpod annotation marks this class for generation.
// riverpod_generator : actual code generator. It reads your code with @riverpod and generates:
