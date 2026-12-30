## 5.1.3

* Screenshot on pub.dev and in the README, topics for pub.dev search.

## 5.1.2

* README: changing the tab from outside the bar with `selectedIndex` (#77), with a test.

## 5.1.1

* Imports `package:flutter/widgets.dart` wherever Material isn't needed, so the package analyzes cleanly on Flutter 3.47+ (Material moving to `material_ui`) and still supports older Flutter versions.

## 5.1.0

First release as `google_nav_bar_ce`, a maintained fork of `google_nav_bar` 5.0.7.

- Buttons start in their final state and animate only when `active` changes (fixes icon flicker).
- `selectedGbuttonSize` for a fixed active tab size (#106 by @Vinicius-8).
- Tabs share the available width, so long labels (Russian, Portuguese, ...) no longer overflow on narrow screens (#110).
- `GButton(enabled: false)` disables a tab: it's drawn faded and can't be selected (#94, #85).
- Replaced deprecated `withOpacity`.
- Requires Dart 3.4 / Flutter 3.22.

## 5.0.7
* Fixed setState() called after dispose()
* Migrated to Android embedding v2

## 5.0.6
* Fixed GButton empty text extra spacing
* Migrated to Android embedding v2

## 5.0.5
* Fixed GButton onPressed not working

## 5.0.4
* Updated example

## 5.0.3
* Empty out the test file

## 5.0.2
* Use didUpdateWidget to set selectedIndex when rebuilding (thanks to JagandeepBrar)

## 5.0.1
* Null safety migration (thanks to Ascenio)
* Excluded example folder for publishing

## 4.0.1
* Reworked animations
* Customizable border

## 3.2.0

* Added customizable button border style and shadow
* Added navbar RTL support (thanks to hennonoman)
* Added semantic label (thanks to tsinis)

## 3.1.0

* Added customizable button border radius and navbar flex behaviour

## 3.0.3

* Added key for testing 2

## 3.0.2

* Added key for testing

## 3.0.1

* Removed unessasary code

## 3.0.0

* Make NavBar great again!

## 2.2.0

* Added Gradient Tab attributes

## 2.1.0

* Added Expandable toucharea, `tabMargin` and `debug` attributes

## 2.0.1

* Fix CupertinoIcons glitch

## 2.0.0

* Customizable tab curve, duration and flexible tabs

## 1.0.4

* added missing dispose method for animation Controller

## 1.0.3

* fix example and indentation, fixed icon size

## 1.0.2

* fixed button background color greyish issue onTap

## 1.0.1

* fixed selectedIndex button won't change after setState
* Added fresh new example and simple_example

## 1.0.0 

* Formatted code and readme

## 0.0.1 Unleashed

* My first widget was born







