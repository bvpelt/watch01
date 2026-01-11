import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class Watch01App extends Application.AppBase {
  // Keep a reference to your view so we can update it
  private var _view;
  private var logger = new Logger();
  private var propertieUtility = new PropertieUtility();

  function initialize() {
    AppBase.initialize();
  }

  // onStart() is called on application start up
  function onStart(state as Dictionary?) as Void {
    // Initialize any state you need here
    // Sync the boolean on app start
    syncCustomProfileBoolean();
  }

  // onStop() is called when your application is exiting
  function onStop(state as Dictionary?) as Void {}

  // Return the initial view of your application here
  function getInitialView() as [Views] or [Views, InputDelegates] {
    _view = new Watch01View();
    return [_view];
  }

  // This triggers when the user changes settings in Garmin Connect
  function onSettingsChanged() {
    // Sync the boolean when settings change
    syncCustomProfileBoolean();

    if (_view != null) {
      _view.updateSettings(); // Reload the colors
      WatchUi.requestUpdate(); // Force a screen redraw
    }
  }

  private function syncCustomProfileBoolean() {
    logger.logInfo("Watch01App", "Syncing custom profile boolean");
    var profile = propertieUtility.getPropertyNumber("ColorProfile", 0);

    var isCustom = ((profile != null) && (profile == 4));

    // Only update if it changed to avoid unnecessary writes
    var currentIsCustom = propertieUtility.getPropertyBoolean(
      "IsCustomProfile",
      false
    );

    logger.logInfo(
      "Watch01App",
      "Syncing custom profile boolean isCustom=" +
        isCustom +
        " currentIsCustom=" +
        currentIsCustom
    );

    if (currentIsCustom != isCustom) {
      Properties.setValue("IsCustomProfile", isCustom);
    }
  }
}

function getApp() as Watch01App {
  return Application.getApp() as Watch01App;
}
