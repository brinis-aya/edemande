// Browser-only file helpers; the other builds get a stub that does nothing.
export 'save_file_stub.dart' if (dart.library.js_interop) 'save_file_web.dart';
