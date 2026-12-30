# google_nav_bar_ce

[![pub package](https://img.shields.io/pub/v/google_nav_bar_ce.svg)](https://pub.dev/packages/google_nav_bar_ce)

A maintained fork of [google_nav_bar](https://pub.dev/packages/google_nav_bar) by Soo Xiao Tong, which has not been released since October 2024. Same API.

**Switching from google_nav_bar:** change the dependency to `google_nav_bar_ce: ^5.1.3` and imports to `package:google_nav_bar_ce/google_nav_bar.dart`.

**What's fixed in this fork**
- No icon flicker: the active tab doesn't animate in on first build and buttons only animate when the selection changes
- `selectedGbuttonSize` to set a fixed size for the active tab (#106 by @Vinicius-8)
- Long labels no longer cause "A RenderFlex overflowed" on narrow screens (#110)
- `GButton(enabled: false)` to disable a tab, for example for guest users (#94)
- No deprecation warnings, widget tests

A modern google style nav bar for flutter.

![google_nav_bar](https://user-images.githubusercontent.com/13378059/107119496-8cc72800-68ba-11eb-96c6-9bc8efe1a898.gif)


GoogleNavBar is a Flutter widget designed by [Aurelien Salomon](https://dribbble.com/shots/5925052-Google-Bottom-Bar-Navigation-Pattern/) and developed by [sooxt98](https://www.instagram.com/sooxt98/).


<img src="https://raw.githubusercontent.com/Munawer-Ali/google_nav_bar_ce/main/screenshots/google_nav_bar.png" width="360" alt="GNav bottom bars in three color styles" />

## Getting Started

Add this to your package's `pubspec.yaml` file:
```
...
dependencies:
  google_nav_bar_ce: ^5.1.3
  
```

Now in your Dart code, you can use:
```
import 'package:google_nav_bar_ce/google_nav_bar.dart';
```

## Usage

Style your tab globally with GNav's attribute, if you wish to style tab separately, use GButton's attribute

``` dart
GNav(
  rippleColor: Colors.grey[800], // tab button ripple color when pressed
  hoverColor: Colors.grey[700], // tab button hover color
  haptic: true, // haptic feedback
  tabBorderRadius: 15, 
  tabActiveBorder: Border.all(color: Colors.black, width: 1), // tab button border
  tabBorder: Border.all(color: Colors.grey, width: 1), // tab button border
  tabShadow: [BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8)], // tab button shadow
  curve: Curves.easeOutExpo, // tab animation curves
  duration: Duration(milliseconds: 900), // tab animation duration
  gap: 8, // the tab button gap between icon and text 
  color: Colors.grey[800], // unselected icon color
  activeColor: Colors.purple, // selected icon and text color
  iconSize: 24, // tab button icon size
  tabBackgroundColor: Colors.purple.withOpacity(0.1), // selected tab background color
  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5), // navigation bar padding
  selectedGbuttonSize: Size(500, 50), // Customize the size of the selected GButton
  tabs: [
    GButton(
      icon: LineIcons.home,
      text: 'Home',
    ),
    GButton(
      icon: LineIcons.heart_o,
      text: 'Likes',
    ),
    GButton(
      icon: LineIcons.search,
      text: 'Search',
    ),
    GButton(
      icon: LineIcons.user,
      text: 'Profile',
    )
  ]
)
```

View the example folder

There are 4 different use case included in the /example directory, go try it out!


### Changing the tab from outside the bar

You don't need the bar's state or a `GlobalKey`. Keep the index in your own state and pass it as `selectedIndex`; the bar animates to it, for example when a drawer item is tapped:

```dart
GNav(
  selectedIndex: _index,
  onTabChange: (i) => setState(() => _index = i),
  tabs: const [...],
)

// in the drawer
onTap: () => setState(() => _index = 2),
```

## FAQ

**Is google_nav_bar still maintained?**
The original package has not had a release since 2024. `google_nav_bar_ce` is a maintained fork with the same API.

**google_nav_bar icon flickers when switching tabs?**
Fixed in `google_nav_bar_ce`, buttons now start in their final state and only animate when the selection changes.

**GNav overflows with long tab labels. How do I fix it?**
In `google_nav_bar_ce` the tabs share the width of the bar, so a long label shrinks its tab instead of overflowing.

**How do I disable a tab in GNav?**
Use `GButton(enabled: false, ...)`. The tab is drawn faded and tapping it does nothing.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/google_nav_bar_ce/issues).
