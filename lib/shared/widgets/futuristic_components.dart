import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';

class FuturisticCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final bool glowEffect;

  const FuturisticCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.glowEffect = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget card = Container(
      margin: margin ?? const EdgeInsets.all(AppConstants.margin),
      padding: padding ?? const EdgeInsets.all(AppConstants.padding),
      decoration: BoxDecoration(
        gradient: AppTheme.voidGradient,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: AppTheme.neonCyan.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: glowEffect
            ? [
                BoxShadow(
                  color: AppTheme.neonCyan.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ]
            : [
                BoxShadow(
                  color: AppTheme.neonCyan.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
      ),
      child: child,
    );

    if (onTap != null) {
      card = GestureDetector(
        onTap: onTap,
        child: card,
      );
    }

    return card
        .animate()
        .fadeIn(duration: AppConstants.mediumAnimation)
        .slideY(begin: 0.3, end: 0);
  }
}

class VoiceWaveAnimation extends StatelessWidget {
  final bool isRecording;
  final bool isPlaying;
  final double size;

  const VoiceWaveAnimation({
    super.key,
    this.isRecording = false,
    this.isPlaying = false,
    this.size = 100,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.neonCyan.withOpacity(0.3),
                width: 2,
              ),
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .scaleXY(
                begin: 1.0,
                end: 1.2,
                duration: const Duration(milliseconds: 1500),
              )
              .fadeOut(delay: const Duration(milliseconds: 500)),

          // Middle ring
          Container(
            width: size * 0.7,
            height: size * 0.7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.electricBlue.withOpacity(0.5),
                width: 2,
              ),
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .scaleXY(
                begin: 1.0,
                end: 1.1,
                duration: const Duration(milliseconds: 1000),
              )
              .fadeOut(delay: const Duration(milliseconds: 300)),

          // Inner core
          Container(
            width: size * 0.4,
            height: size * 0.4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppTheme.cyberGradient,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonCyan.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              isRecording
                  ? Icons.mic
                  : isPlaying
                      ? Icons.volume_up
                      : Icons.mic_none,
              color: AppTheme.voidBlack,
              size: size * 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class NeonButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? color;

  const NeonButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.color,
  });

  @override
  State<NeonButton> createState() => _NeonButtonState();
}

class _NeonButtonState extends State<NeonButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final buttonColor = widget.color ?? AppTheme.neonCyan;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: buttonColor,
            width: _isPressed ? 3 : 2,
          ),
          boxShadow: _isPressed
              ? [
                  BoxShadow(
                    color: buttonColor.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
              : [
                  BoxShadow(
                    color: buttonColor.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.isLoading)
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(buttonColor),
                ),
              )
            else if (widget.icon != null)
              Icon(
                widget.icon,
                color: buttonColor,
                size: 20,
              ),
            if ((widget.icon != null || widget.isLoading) && widget.text.isNotEmpty)
              const SizedBox(width: 8),
            if (widget.text.isNotEmpty)
              Text(
                widget.text,
                style: TextStyle(
                  color: buttonColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 1.2,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class HolographicText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  const HolographicText({
    super.key,
    required this.text,
    this.style,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? Theme.of(context).textTheme.headlineLarge!;

    return Stack(
      children: [
        // Shadow layer for depth
        Text(
          text,
          textAlign: textAlign,
          style: baseStyle.copyWith(
            color: AppTheme.holographicPink.withOpacity(0.3),
            shadows: [
              Shadow(
                color: AppTheme.holographicPink.withOpacity(0.5),
                offset: const Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        // Main text
        Text(
          text,
          textAlign: textAlign,
          style: baseStyle.copyWith(
            foreground: Paint()
              ..shader = AppTheme.cyberGradient.createShader(
                const Rect.fromLTWH(0, 0, 200, 70),
              ),
            shadows: [
              Shadow(
                color: AppTheme.neonCyan.withOpacity(0.5),
                offset: const Offset(0, 0),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
