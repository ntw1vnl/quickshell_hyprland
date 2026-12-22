.pragma library

function objHasArrayProperty(obj, propName) {
  return obj.hasOwnProperty(propName) && Array.isArray(obj[propName]);
}

function objHasObjectProperty(obj, propName) {
  return obj.hasOwnProperty(propName) && typeof obj[propName] === "object";
}

function objHasBoolProperty(obj, propName) {
  return obj.hasOwnProperty(propName) && typeof obj[propName] === "boolean";
}

function objHasNumberProperty(obj, propName) {
  return obj.hasOwnProperty(propName) && typeof obj[propName] === "number";
}

function objHasStringProperty(obj, propName) {
  return obj.hasOwnProperty(propName) && typeof obj[propName] === "string";
}

function isThemeObjValid(jsonObj) {
  const keys = Object.keys(jsonObj);
  const expectedKeys = [
    "name",
    "isDark",
    "palette"
  ];
  let allKeysExisting = true;
  for (const key of expectedKeys) {
    if (!keys.includes(key)) {
      console.error(`Missing property ${key} for Theme object`);
      allKeysExisting = false; 
    }
  }
  return allKeysExisting;
}

function isColorPaletteObjValid(jsonObj) {
  const keys = Object.keys(jsonObj);
  const expectedKeys = [
    "background",
    "surface",
    "surfaceRaised",
    "surfaceSunken",
    "textPrimary",
    "textSecondary",
    "textMuted",
    "primary",
    "secondary",
    "border",
    "disabled",
    "success",
    "warning",
    "danger",
    "info"
  ];
  let allKeysExisting = true;
  for (const key of expectedKeys) {
    if (!keys.includes(key)) {
      console.error(`Missing property ${key} for Palette object`);
      allKeysExisting = false; 
    }
  }
  return allKeysExisting;
}

function createPaletteObj(jsonObj, parent) {
  if (!jsonObj || !isColorPaletteObjValid(jsonObj)) {
    return null;
  }
  const component = Qt.createComponent("../config/ColorPalette.qml");
  const obj = component.createObject(parent, {
    background: jsonObj.background, 
    surface: jsonObj.surface,
    surfaceRaised: jsonObj.surfaceRaised,
    surfaceSunken: jsonObj.surfaceSunken,
    textPrimary: jsonObj.textPrimary,
    textSecondary: jsonObj.textSecondary,
    textMuted: jsonObj.textMuted,
    primary: jsonObj.primary,
    secondary: jsonObj.secondary,
    border: jsonObj.border,
    disabled: jsonObj.disabled,
    success: jsonObj.success,
    warning: jsonObj.warning,
    danger: jsonObj.danger,
    info: jsonObj.info
  });
  if (!obj) {
    console.error(`error creating Palette object`);
  }
  return obj;
}

function createThemeObject(jsonObj, parent) {
  if (!jsonObj || !isThemeObjValid(jsonObj) ) {
    return null;
  }
  const paletteObj = createPaletteObj(jsonObj.palette);
  if (!paletteObj) {
    console.error("Error creating ColorPalette object");
    return null;
  }
  const component = Qt.createComponent("../config/Theme.qml");
  const obj = component.createObject(parent, {
    name: jsonObj.name,
    isDark: jsonObj.isDark,
    palette: paletteObj
  });
  if (obj == null) {
    console.error("Error creating Theme object");
    return null;
  }
  const palette = createPaletteObj(jsonObj.palette, obj);
  if (!palette) {
    return null;
  }
  obj.palette = palette;
  return obj;
}

function enumStringToValue(enumType, enumName, str, fallback) {
  try {
    return Qt.enumStringToValue(enumType, str);
  } catch (e) {
    console.error(`"${str}" is not a valid ${enumName} value. Using default value "${Qt.enumValueToString(enumType, fallback)}"`);
    return fallback;
  }
}

function addAlpha(color, value) {
  return Qt.rgba(color.r, color.g, color.b, value);
}
