import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

class CleanCard extends StatefulWidget {
  const CleanCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.borderRadius = 14,
    this.enableHover = false,
    this.backgroundColor,
    this.borderColor,
    this.width,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double borderRadius;
  final bool enableHover;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? width;

  @override
  State<CleanCard> createState() => _CleanCardState();
}

class _CleanCardState extends State<CleanCard> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null || widget.enableHover;
    final disableMotion = MediaQuery.disableAnimationsOf(context);

    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: interactive ? (_) => _hovered.value = true : null,
      onExit: interactive ? (_) => _hovered.value = false : null,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, isHovered, child) {
          return AnimatedContainer(
            duration: disableMotion
                ? Duration.zero
                : const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            width: widget.width,
            transform: (interactive && isHovered && !disableMotion)
                ? Matrix4.translationValues(0, -2, 0)
                : Matrix4.identity(),
            decoration: BoxDecoration(
              color: widget.backgroundColor ?? AppColors.bgCard,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: isHovered && interactive
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : (widget.borderColor ?? AppColors.borderSubtle),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A)
                      .withValues(alpha: isHovered && interactive ? 0.06 : 0.03),
                  blurRadius: isHovered && interactive ? 18 : 10,
                  offset: Offset(0, isHovered && interactive ? 6 : 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Material(
                color: Colors.transparent,
                child: widget.onTap != null
                    ? InkWell(
                        onTap: widget.onTap,
                        borderRadius: BorderRadius.circular(widget.borderRadius),
                        hoverColor: Colors.transparent,
                        splashColor: AppColors.primary.withValues(alpha: 0.05),
                        child: Padding(
                          padding: widget.padding,
                          child: child,
                        ),
                      )
                    : Padding(
                        padding: widget.padding,
                        child: child,
                      ),
              ),
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
