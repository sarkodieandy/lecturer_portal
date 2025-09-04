import 'package:flutter/material.dart';
import '../utils/responsive_helper.dart';
import '../theme/app_theme.dart';

class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final bool isClickable;

  const ResponsiveCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.borderRadius,
    this.boxShadow,
    this.onTap,
    this.isClickable = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final cardPadding = padding ?? EdgeInsets.all(
      isMobile ? 16 : (isTablet ? 20 : 24),
    );

    final cardMargin = margin ?? EdgeInsets.all(
      isMobile ? 8 : (isTablet ? 12 : 16),
    );

    final cardBorderRadius = borderRadius ?? BorderRadius.circular(
      isMobile ? 12 : (isTablet ? 16 : 20),
    );

    final defaultBoxShadow = boxShadow ?? [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: isMobile ? 8 : (isTablet ? 12 : 16),
        offset: Offset(0, isMobile ? 2 : (isTablet ? 4 : 6)),
      ),
    ];

    Widget card = Container(
      margin: cardMargin,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: cardBorderRadius,
        boxShadow: defaultBoxShadow,
      ),
      child: Padding(
        padding: cardPadding,
        child: child,
      ),
    );

    if (onTap != null || isClickable) {
      card = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: cardBorderRadius,
          child: card,
        ),
      );
    }

    return card;
  }
}

class ResponsiveListTile extends StatelessWidget {
  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsets? contentPadding;
  final Color? tileColor;
  final bool dense;

  const ResponsiveListTile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.contentPadding,
    this.tileColor,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final tilePadding = contentPadding ?? EdgeInsets.symmetric(
      horizontal: isMobile ? 16 : (isTablet ? 20 : 24),
      vertical: isMobile ? 8 : (isTablet ? 12 : 16),
    );

    return ListTile(
      leading: leading,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
      contentPadding: tilePadding,
      tileColor: tileColor,
      dense: dense || isMobile,
    );
  }
}

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? color;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final double? width;
  final double? height;
  final Alignment? alignment;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius,
    this.boxShadow,
    this.width,
    this.height,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final containerPadding = padding ?? EdgeInsets.all(
      isMobile ? 16 : (isTablet ? 20 : 24),
    );

    final containerMargin = margin ?? EdgeInsets.all(
      isMobile ? 8 : (isTablet ? 12 : 16),
    );

    final containerBorderRadius = borderRadius ?? BorderRadius.circular(
      isMobile ? 12 : (isTablet ? 16 : 20),
    );

    return Container(
      width: width,
      height: height,
      margin: containerMargin,
      padding: containerPadding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: containerBorderRadius,
        boxShadow: boxShadow,
      ),
      alignment: alignment,
      child: child,
    );
  }
}
