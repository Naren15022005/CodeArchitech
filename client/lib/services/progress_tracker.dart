/// Simple in-memory progress tracker for submodules and modules.
/// Not persisted across app restarts (keeps state during runtime).
class ProgressTracker {
  static final Map<String, double> _progress = {};

  static double getSubmoduleProgress(String key) {
    return _progress[key] ?? 0.0;
  }

  static void setSubmoduleProgress(String key, double value) {
    final v = value.clamp(0.0, 1.0);
    _progress[key] = v;
  }

  static double getModuleProgress(List<String> keys) {
    if (keys.isEmpty) return 0.0;
    final sum = keys.fold<double>(0.0, (s, k) => s + getSubmoduleProgress(k));
    return sum / keys.length;
  }
}
