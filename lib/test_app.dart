import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

import 'test_app_bindings_generated.dart';

const String _libName = 'test_app';

final DynamicLibrary _dylib = () {
  if (Platform.isMacOS || Platform.isIOS) {
    return DynamicLibrary.open('$_libName.framework/$_libName');
  }
  if (Platform.isAndroid || Platform.isLinux) {
    return DynamicLibrary.open('lib$_libName.so');
  }
  if (Platform.isWindows) {
    return DynamicLibrary.open('$_libName.dll');
  }
  throw UnsupportedError('Unknown platform: ${Platform.operatingSystem}');
}();

final TestAppBindings _bindings = TestAppBindings(_dylib);

int calculate(int a, int b, String op) {
  final Pointer<Char> opPtr = op.toNativeUtf8().cast<Char>();
  try {
    return _bindings.calculate(a, b, opPtr);
  } finally {
    malloc.free(opPtr);
  }
}

String getFormattedResult(int a, int b, String op, int result) {
  final Pointer<Char> opPtr = op.toNativeUtf8().cast<Char>();
  try {
    final Pointer<Char> resultPtr = _bindings.get_formatted_result(
      a,
      b,
      opPtr,
      result,
    );
    final String str = resultPtr.cast<Utf8>().toDartString();
    _bindings.free_string(resultPtr);
    return str;
  } finally {
    malloc.free(opPtr);
  }
}
