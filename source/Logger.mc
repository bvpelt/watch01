using Toybox.Time.Gregorian;

class Logger {
  private function log(source, severity, message) {
    var now = Gregorian.info(Time.now(), Time.FORMAT_LONG);
    var timeStamp = Lang.format("[$1$:$2$:$3$] ", [
      now.hour.format("%02d"),
      now.min.format("%02d"),
      now.sec.format("%02d"),
    ]);
    System.println(
      timeStamp + " - " + source + ": " + severity + " " + message
    );
  }

  public function logDebug(source, message) {
    log(source, "DEBUG", message);
  }

  public function logInfo(source, message) {
    log(source, "INFO ", message);
  }

  public function logWarn(source, message) {
    log(source, "WARN ", message);
  }

  public function logError(source, message) {
    log(source, "ERROR", message);
  }
}
