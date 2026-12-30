// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'gbutton.dart';

enum GnavStyle {
  google,
  oldSchool,
}

/// A Google-style bottom navigation bar: the selected tab grows to show
/// its label, the others show only their icon.
class GNav extends StatefulWidget {
  const GNav(
      {Key? key,
      required this.tabs,
      this.selectedIndex = 0,
      this.onTabChange,
      this.gap = 0,
      this.padding = const EdgeInsets.all(25),
      this.activeColor,
      this.color,
      this.rippleColor = Colors.transparent,
      this.hoverColor = Colors.transparent,
      this.backgroundColor = Colors.transparent,
      this.tabBackgroundColor = Colors.transparent,
      this.tabBorderRadius = 100.0,
      this.iconSize,
      this.textStyle,
      this.curve = Curves.easeInCubic,
      this.tabMargin = EdgeInsets.zero,
      this.debug = false,
      this.duration = const Duration(milliseconds: 500),
      this.tabBorder,
      this.tabActiveBorder,
      this.tabShadow,
      this.haptic = true,
      this.tabBackgroundGradient,
      this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
      this.style = GnavStyle.google,
      this.textSize,
      this.selectedGbuttonSize})
      : super(key: key);

  /// The tabs to show, in order.
  final List<GButton> tabs;

  /// Index of the selected tab. Change it to switch tabs from code.
  final int selectedIndex;

  /// Called with the new index when the user taps a tab.
  final ValueChanged<int>? onTabChange;

  /// Space between the icon and the text of the active tab.
  final double gap;

  /// Corner radius of the tab background.
  final double tabBorderRadius;

  /// Size of the tab icons.
  final double? iconSize;

  /// Icon and text color of the active tab.
  final Color? activeColor;

  /// Color behind the whole bar.
  final Color backgroundColor;

  /// Background color of the active tab.
  final Color tabBackgroundColor;

  /// Icon color of inactive tabs.
  final Color? color;
  final Color rippleColor;
  final Color hoverColor;

  /// Padding inside each tab.
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry tabMargin;
  final TextStyle? textStyle;

  /// How long the tab switch animation takes.
  final Duration duration;

  /// Curve of the tab switch animation.
  final Curve curve;
  final bool debug;

  /// Whether tapping a tab gives haptic feedback.
  final bool haptic;
  final Border? tabBorder;
  final Border? tabActiveBorder;
  final List<BoxShadow>? tabShadow;
  final Gradient? tabBackgroundGradient;

  /// How the tabs are spread across the bar.
  final MainAxisAlignment mainAxisAlignment;
  final GnavStyle? style;
  final double? textSize;
  final Size? selectedGbuttonSize;

  @override
  _GNavState createState() => _GNavState();
}

class _GNavState extends State<GNav> {
  late int selectedIndex;
  bool clickable = true;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  @override
  void didUpdateWidget(GNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      selectedIndex = widget.selectedIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: widget.backgroundColor,
        child: Row(
            mainAxisAlignment: widget.mainAxisAlignment,
            children: widget.tabs
                .map((t) => Flexible(
                        child: GButton(
                      textSize: widget.textSize,
                      style: widget.style,
                      key: t.key,
                      border: t.border ?? widget.tabBorder,
                      activeBorder: t.activeBorder ?? widget.tabActiveBorder,
                      shadow: t.shadow ?? widget.tabShadow,
                      borderRadius: t.borderRadius ??
                          BorderRadius.all(
                            Radius.circular(widget.tabBorderRadius),
                          ),
                      debug: widget.debug,
                      margin: t.margin ?? widget.tabMargin,
                      active: selectedIndex == widget.tabs.indexOf(t),
                      gap: t.gap ?? widget.gap,
                      iconActiveColor: t.iconActiveColor ?? widget.activeColor,
                      iconColor: t.iconColor ?? widget.color,
                      iconSize: t.iconSize ?? widget.iconSize,
                      textColor: t.textColor ?? widget.activeColor,
                      rippleColor: t.rippleColor ?? widget.rippleColor,
                      hoverColor: t.hoverColor ?? widget.hoverColor,
                      padding: t.padding ?? widget.padding,
                      textStyle: t.textStyle ?? widget.textStyle,
                      text: t.text,
                      icon: t.icon,
                      haptic: widget.haptic,
                      leading: t.leading,
                      curve: widget.curve,
                      backgroundGradient:
                          t.backgroundGradient ?? widget.tabBackgroundGradient,
                      backgroundColor:
                          t.backgroundColor ?? widget.tabBackgroundColor,
                      duration: widget.duration,
                      size: selectedIndex == widget.tabs.indexOf(t)
                          ? widget.selectedGbuttonSize
                          : null,
                      enabled: t.enabled,
                      onPressed: () {
                        if (!clickable || !t.enabled) return;
                        setState(() {
                          selectedIndex = widget.tabs.indexOf(t);
                          clickable = false;
                        });

                        t.onPressed?.call();

                        widget.onTabChange?.call(selectedIndex);

                        Future.delayed(widget.duration, () {
                          if (context.mounted) {
                            setState(() {
                              clickable = true;
                            });
                          }
                        });
                      },
                    )))
                .toList()));
  }
}
