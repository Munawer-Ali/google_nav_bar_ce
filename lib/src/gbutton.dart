import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:google_nav_bar_ce/google_nav_bar.dart';

import 'button.dart';

/// One tab of a [GNav].
class GButton extends StatefulWidget {
  final bool? active;
  final bool? debug;
  final bool? haptic;
  final double? gap;

  /// Icon color when inactive. Overrides [GNav.color].
  final Color? iconColor;
  final Color? rippleColor;
  final Color? hoverColor;

  /// Icon color when active. Overrides [GNav.activeColor].
  final Color? iconActiveColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;
  final double? iconSize;

  /// Called when the tab is tapped, in addition to [GNav.onTabChange].
  final Function? onPressed;

  /// Label shown when this tab is active.
  final String text;

  /// Icon of the tab.
  final IconData icon;

  /// Background of the tab when active. Overrides [GNav.tabBackgroundColor].
  final Color? backgroundColor;
  final Duration? duration;
  final Curve? curve;
  final Gradient? backgroundGradient;

  /// Widget shown instead of [icon], for example an avatar or a badge.
  final Widget? leading;
  final BorderRadius? borderRadius;
  final Border? border;
  final Border? activeBorder;
  final List<BoxShadow>? shadow;

  /// Label read by screen readers. Defaults to [text].
  final String? semanticLabel;
  final GnavStyle? style;
  final double? textSize;
  final Size? size;

  /// Whether the tab can be selected. A disabled tab is drawn faded and
  /// ignores taps.
  final bool enabled;

  const GButton(
      {Key? key,
      this.active,
      this.haptic,
      this.backgroundColor,
      required this.icon,
      this.iconColor,
      this.rippleColor,
      this.hoverColor,
      this.iconActiveColor,
      this.text = '',
      this.textColor,
      this.padding,
      this.margin,
      this.duration,
      this.debug,
      this.gap,
      this.curve,
      this.textStyle,
      this.iconSize,
      this.leading,
      this.onPressed,
      this.backgroundGradient,
      this.borderRadius,
      this.border,
      this.activeBorder,
      this.shadow,
      this.semanticLabel,
      this.style = GnavStyle.google,
      this.textSize,
      this.size,
      this.enabled = true})
      : super(key: key);

  @override
  _GButtonState createState() => _GButtonState();
}

class _GButtonState extends State<GButton> {
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel ?? widget.text,
      enabled: widget.enabled,
      child: _maybeDisabled(SizedBox(
        width: widget.size != null ? widget.size!.width : null,
        height: widget.size != null ? widget.size!.height : null,
        child: Button(
          textSize: widget.textSize,
          style: widget.style,
          borderRadius: widget.borderRadius,
          border: widget.border,
          activeBorder: widget.activeBorder,
          shadow: widget.shadow,
          debug: widget.debug,
          duration: widget.duration,
          iconSize: widget.iconSize,
          active: widget.active,
          onPressed: () {
            if (!widget.enabled) return;
            if (widget.haptic!) HapticFeedback.selectionClick();
            widget.onPressed?.call();
          },
          padding: widget.padding,
          margin: widget.margin,
          gap: widget.gap,
          color: widget.backgroundColor,
          rippleColor: widget.rippleColor,
          hoverColor: widget.hoverColor,
          gradient: widget.backgroundGradient,
          curve: widget.curve,
          leading: widget.leading,
          iconActiveColor: widget.iconActiveColor,
          iconColor: widget.iconColor,
          icon: widget.icon,
          text: Text(
            widget.text,
            style: widget.textStyle ??
                TextStyle(
                  fontWeight: FontWeight.w600,
                  color: widget.textColor,
                ),
          ),
        ),
      )),
    );
  }

  Widget _maybeDisabled(Widget child) => widget.enabled
      ? child
      : IgnorePointer(child: Opacity(opacity: 0.38, child: child));
}
