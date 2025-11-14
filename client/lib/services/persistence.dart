// Platform conditional export. The real implementation is in
// `persistence_io.dart` (mobile/desktop) and `persistence_web.dart` (web).
export 'persistence_io.dart' if (dart.library.html) 'persistence_web.dart';
