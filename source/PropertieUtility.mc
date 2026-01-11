using Toybox.Application.Properties;
using Toybox.Lang;

class PropertieUtility {
  // Helper function to safely get number properties
  public function getPropertyNumber(propertyKey, defaultValue) {
    var value = Properties.getValue(propertyKey);

    if (value == null) {
      return defaultValue;
    }

    // Handle both String and Number types
    if (value instanceof Lang.String) {
      return value.toNumber();
    } else if (value instanceof Lang.Number) {
      return value;
    } else {
      return defaultValue;
    }
  }

  public function getPropertyBoolean(propertyKey, defaultValue) {
    var value = Properties.getValue(propertyKey);

    if (value == null) {
      return defaultValue;
    }

    // Handle both String and Number types
    if (value instanceof Lang.Boolean) {
      return value;
    } else if (value instanceof Lang.String) {
      return value.equals("true");
    } else {
      return defaultValue;
    }
  }
}
