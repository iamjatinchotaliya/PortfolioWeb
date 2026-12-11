import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/icon_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/url_helper.dart';
import '../../../data/models/personal_info.dart';
import '../common/animated_button.dart';
import '../common/flip_card_3d.dart';

class HeroSection extends StatefulWidget {
  final PersonalInfo personalInfo;
  final Function(String) onNavigate;

  const HeroSection({
    super.key,
    required this.personalInfo,
    required this.onNavigate,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    final topInset = MediaQuery.paddingOf(context).top + 96;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.sizeOf(context).height,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).scaffoldBackgroundColor,
            Theme.of(context).colorScheme.primary.withOpacity(0.05),
          ],
        ),
      ),
      child: Center(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: AppConstants.maxWideContentWidth,
          ),
          padding: ResponsiveHelper.getResponsivePadding(context).copyWith(
            top: topInset,
            bottom: isMobile ? 48 : 64,
          ),
          child: isMobile || isTablet
              ? _buildMobileLayout()
              : _buildDesktopLayout(),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildAnimation(),
        const SizedBox(height: 48),
        _buildContent(),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 6, child: _buildContent()),
        const SizedBox(width: 64),
        Expanded(flex: 5, child: _buildAnimation()),
      ],
    );
  }

  Widget _buildContent() {
    return AnimationLimiter(
      child: Column(
        crossAxisAlignment: ResponsiveHelper.isMobile(context)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 500),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(child: widget),
          ),
          children: [
            Text(
              'Hello, I\'m',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: ResponsiveHelper.isMobile(context)
                  ? TextAlign.center
                  : TextAlign.left,
            ),
            const SizedBox(height: 8),
            Text(
              widget.personalInfo.name,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: ResponsiveHelper.getResponsiveValue(
                  context: context,
                  mobile: 36,
                  tablet: 48,
                  desktop: 57,
                ),
              ),
              textAlign: ResponsiveHelper.isMobile(context)
                  ? TextAlign.center
                  : TextAlign.left,
            ),
            const SizedBox(height: 16),
            _buildRotatingText(),
            if (widget.personalInfo.tagline.trim().isNotEmpty) ...[
              const SizedBox(height: 24),
              Text(
                widget.personalInfo.tagline,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
                textAlign: ResponsiveHelper.isMobile(context)
                    ? TextAlign.center
                    : TextAlign.left,
              ),
            ],
            const SizedBox(height: 32),
            _buildActionButtons(),
            const SizedBox(height: 32),
            _buildSocialLinks(),
          ],
        ),
      ),
    );
  }

  Widget _buildRotatingText() {
    final centered = !ResponsiveHelper.isDesktop(context);
    return AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.3),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: Align(
          alignment: centered ? Alignment.center : Alignment.centerLeft,
          child: Container(
            key: ValueKey<String>(widget.personalInfo.title),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppTheme.primaryGradient
                    .map((c) => c.withOpacity(0.2))
                    .toList(),
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            ),
            child: Text(
              widget.personalInfo.title,
              textAlign: centered ? TextAlign.center : TextAlign.left,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
    );
  }

  Widget _buildActionButtons() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: ResponsiveHelper.isDesktop(context)
          ? WrapAlignment.start
          : WrapAlignment.center,
      children: [
        AnimatedButton(
          text: 'View Projects',
          onPressed: () => widget.onNavigate('projects'),
          icon: Icons.work_outline,
        ),
        AnimatedButton(
          text: 'Contact Me',
          onPressed: () => widget.onNavigate('contact'),
          isPrimary: false,
          icon: Icons.email_outlined,
        ),
      ],
    );
  }

  Widget _buildSocialLinks() {
    final social = widget.personalInfo.social;
    final socialLinks = [
      ('GitHub', social.github),
      ('LinkedIn', social.linkedin),
      ('X', social.twitter),
      (
        'Instagram',
        social.instagram.trim().isNotEmpty
            ? social.instagram
            : 'https://www.instagram.com/jatinverse23/',
      ),
      ('Dribbble', social.dribbble),
      ('Medium', social.medium),
    ].where((link) => link.$2.trim().isNotEmpty);

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: ResponsiveHelper.isDesktop(context)
          ? WrapAlignment.start
          : WrapAlignment.center,
      children: socialLinks.map((link) {
        return _SocialIconButton(
          onTap: () => UrlHelper.launchURL(link.$2),
          icon: IconHelper.social(link.$1),
        );
      }).toList(),
    );
  }

  Widget _buildAnimation() {
    final available = MediaQuery.sizeOf(context).width - 64;
    final preferred = ResponsiveHelper.getResponsiveValue(
      context: context,
      mobile: 220.0,
      tablet: 300.0,
      desktop: 420.0,
    );
    final modelSize = preferred.clamp(160.0, available.clamp(160.0, 480.0));

    return Container(
      constraints: BoxConstraints(
        maxHeight: ResponsiveHelper.isMobile(context) ? 350 : 550,
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Rotating gradient background
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _controller.value * 2 * 3.14159,
                  child: Container(
                    width: modelSize + 24,
                    height: modelSize + 24,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: AppTheme.primaryGradient
                            .map((c) => c.withOpacity(0.1))
                            .toList(),
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),

            // Flip Card: Image -> 3D Model on tap
            FlipCard3D(
              imagePath: widget.personalInfo.avatar,
              modelSrc:
                  'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
              width: modelSize,
              height: modelSize,
              autoRotate: true,
              cameraOrbit: '0deg 75deg 105%',
              imagefit: BoxFit.cover,
              isCircle: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final VoidCallback onTap;
  final FaIconData icon;

  const _SocialIconButton({required this.onTap, required this.icon});

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppTheme.animationFast,
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _isHovered
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            widget.icon.data,
            color: _isHovered
                ? Colors.white
                : Theme.of(context).colorScheme.primary,
            size: 20,
          ),
        ),
      ),
    );
  }
}
