import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utils/responsive_helper.dart';
import '../theme/app_theme.dart';

class ResponsiveButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isOutlined;
  final bool isFullWidth;
  final EdgeInsets? padding;
  final double? fontSize;
  final FontWeight? fontWeight;
  final BorderRadius? borderRadius;
  final bool isLoading;

  const ResponsiveButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.isOutlined = false,
    this.isFullWidth = false,
    this.padding,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final buttonPadding =
        padding ??
        EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : (isTablet ? 20 : 24),
          vertical: isMobile ? 12 : (isTablet ? 14 : 16),
        );

    final buttonFontSize = fontSize ?? (isMobile ? 14 : (isTablet ? 15 : 16));
    final buttonFontWeight = fontWeight ?? FontWeight.w600;
    final defaultBackgroundColor = backgroundColor ?? ArmyTheme.armyGreen;
    final defaultTextColor = textColor ?? Colors.white;

    Widget buttonChild = isLoading
        ? SizedBox(
            width: isMobile ? 16 : 20,
            height: isMobile ? 16 : 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                isOutlined ? defaultBackgroundColor : defaultTextColor,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                FaIcon(
                  icon!,
                  size: isMobile ? 14 : 16,
                  color: isOutlined ? defaultBackgroundColor : defaultTextColor,
                ),
                SizedBox(width: isMobile ? 6 : 8),
              ],
              Flexible(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: buttonFontSize,
                    fontWeight: buttonFontWeight,
                    color: isOutlined
                        ? defaultBackgroundColor
                        : defaultTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );

    if (isOutlined) {
      return SizedBox(
        width: isFullWidth ? double.infinity : null,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            padding: buttonPadding,
            side: BorderSide(color: defaultBackgroundColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius:
                  borderRadius ??
                  BorderRadius.circular(isMobile ? 8 : (isTablet ? 10 : 12)),
            ),
            minimumSize: Size(
              isMobile ? 100 : (isTablet ? 120 : 140),
              isMobile ? 40 : (isTablet ? 44 : 48),
            ),
          ),
          child: buttonChild,
        ),
      );
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: defaultBackgroundColor,
          foregroundColor: defaultTextColor,
          padding: buttonPadding,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius:
                borderRadius ??
                BorderRadius.circular(isMobile ? 8 : (isTablet ? 10 : 12)),
          ),
          minimumSize: Size(
            isMobile ? 100 : (isTablet ? 120 : 140),
            isMobile ? 40 : (isTablet ? 44 : 48),
          ),
        ),
        child: buttonChild,
      ),
    );
  }
}

class ResponsiveIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? size;
  final EdgeInsets? padding;
  final String? tooltip;

  const ResponsiveIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size,
    this.padding,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final buttonSize = size ?? (isMobile ? 40 : (isTablet ? 44 : 48));
    final iconSize = isMobile ? 18.0 : (isTablet ? 20.0 : 22.0);
    final buttonPadding = padding ?? EdgeInsets.all(isMobile ? 8 : 10);

    final defaultIconColor = iconColor ?? ArmyTheme.armyBlack;

    Widget button = Container(
      width: buttonSize,
      height: buttonSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(buttonSize / 2),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: FaIcon(icon, size: iconSize, color: defaultIconColor),
        padding: buttonPadding,
        constraints: const BoxConstraints(),
      ),
    );

    if (tooltip != null) {
      button = Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}
