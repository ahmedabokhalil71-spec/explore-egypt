import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? subtitle;

  final Widget? leading;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  final List<Widget> actions;
  final Widget? titleWidget;
  final Widget? bottom;
  final Widget? flexibleSpace;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? shadowColor;

  final double height;
  final double elevation;
  final double toolbarHeight;

  final EdgeInsetsGeometry? padding;
  final ShapeBorder? shape;

  final bool centerTitle;
  final bool automaticallyImplyLeading;
  final bool showDivider;

  final double? leadingWidth;
  final double? titleSpacing;

  const CustomAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.showBackButton = false,
    this.onBackPressed,
    this.actions = const [],
    this.titleWidget,
    this.bottom,
    this.flexibleSpace,
    this.backgroundColor,
    this.foregroundColor,
    this.shadowColor,
    this.height = 60,
    this.toolbarHeight = 60,
    this.elevation = 0,
    this.padding,
    this.shape,
    this.centerTitle = false,
    this.automaticallyImplyLeading = false,
    this.showDivider = false,
    this.leadingWidth,
    this.titleSpacing,
  });

  @override
  Size get preferredSize => Size.fromHeight(
    toolbarHeight + (bottom == null ? 0 : height - toolbarHeight),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      foregroundColor: foregroundColor ?? theme.colorScheme.onSurface,
      shadowColor: shadowColor,
      elevation: elevation,
      toolbarHeight: toolbarHeight,
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leadingWidth: leadingWidth,
      titleSpacing: titleSpacing,
      shape: shape,
      flexibleSpace: flexibleSpace,
      title:
          titleWidget ??
          (title != null
              ? Column(
                  crossAxisAlignment: centerTitle
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: foregroundColor,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: foregroundColor?.withValues(alpha: 0.7),
                        ),
                      ),
                  ],
                )
              : null),
      actions: actions.isEmpty ? null : actions,
      bottom: bottom == null
          ? null
          : PreferredSize(
              preferredSize: Size.fromHeight(height - toolbarHeight),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showDivider)
                    Divider(height: 1, thickness: 1, color: theme.dividerColor),
                  bottom!,
                ],
              ),
            ),
    );
  }
}
