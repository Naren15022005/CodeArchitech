import 'package:flutter_js/flutter_js.dart';

class JsRunner {
  JsRunner._();
  static final JsRunner instance = JsRunner._();

  final JavascriptRuntime _rt = getJavascriptRuntime();

  Future<String> run(String code) async {
    final wrapped = '''(function(){
var __logs = [];
try {
  if (typeof console === 'undefined') { console = {}; }
  console.log = function(){
    var args = Array.prototype.slice.call(arguments);
    var line = args.map(function(v){
      try { return (typeof v === 'string') ? v : JSON.stringify(v); } catch(e) { return String(v); }
    }).join(' ');
    __logs.push(line);
  };
  // --- user code ---
  \n$code  \n// --- end user code ---
} catch (e) {
  __logs.push('ERROR: ' + e);
}
return __logs.join('\n');
})();''';

    final res = _rt.evaluate(wrapped);
    // flutter_js returns a JsEvalResult with non-null stringResult in supported runtimes
    return res.stringResult.toString();
  }
}
