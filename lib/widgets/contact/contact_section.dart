import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../common/glass_card.dart';
import '../common/section_wrapper.dart';

class ContactSection extends StatefulWidget {
  final Key sectionKey;
  const ContactSection({required this.sectionKey, super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  void _sendMessage() {
    if (!_formKey.currentState!.validate()) return;

    // Wire this up to your backend, Formspree, EmailJS, or a Cloud Function.
    // Kept as a client-side stub so the UI works out of the box on GitHub Pages.
    final subject = Uri.encodeComponent('Portfolio contact from ${_nameController.text}');
    final body = Uri.encodeComponent(
      '${_messageController.text}\n\n— ${_nameController.text} (${_emailController.text})',
    );
    _launch('mailto:${AppConstants.email}?subject=$subject&body=$body');

    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = Responsive.isMobile(context);
    final brightness = theme.brightness;

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          SectionHeading(
            eyebrow: 'Contact',
            title: 'Let\'s work together',
            subtitle: 'Have a project in mind or an opportunity to discuss? Reach out.',
            alignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _wrapFlexible(
                isMobile: isMobile,
                flex: 4,
                child: Column(
                  children: [
                    _ContactInfoTile(
                      icon: Icons.email_rounded,
                      label: 'Email',
                      value: AppConstants.email,
                      onTap: () => _launch('mailto:${AppConstants.email}'),
                    ),
                    const SizedBox(height: 16),
                    _ContactInfoTile(
                      icon: Icons.link_rounded,
                      label: 'LinkedIn',
                      value: 'linkedin.com/in/marzook',
                      onTap: () => _launch(AppConstants.linkedInUrl),
                    ),
                    const SizedBox(height: 16),
                    _ContactInfoTile(
                      icon: Icons.code_rounded,
                      label: 'GitHub',
                      value: 'github.com/marzook',
                      onTap: () => _launch(AppConstants.githubUrl),
                    ),
                    const SizedBox(height: 16),
                    _ContactInfoTile(
                      icon: Icons.location_on_rounded,
                      label: 'Location',
                      value: AppConstants.location,
                    ),
                  ],
                ),
              ),
              SizedBox(width: isMobile ? 0 : 32, height: isMobile ? 28 : 0),
              _wrapFlexible(
                isMobile: isMobile,
                flex: 6,
                child: GlassCard(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return 'Please enter your email';
                            if (!v.contains('@')) return 'Please enter a valid email';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _messageController,
                          maxLines: 5,
                          decoration: const InputDecoration(labelText: 'Message', border: OutlineInputBorder()),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a message' : null,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: _sendMessage,
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: const Text('Send Message'),
                        ),
                        if (_submitted) ...[
                          const SizedBox(height: 12),
                          Text(
                            'Your email client should have opened — thanks for reaching out!',
                            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.secondary),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          ),
        ],
      ),
    );
  }
}

class _ContactInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _ContactInfoTile({required this.icon, required this.label, required this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textMuted(brightness))),
                const SizedBox(height: 2),
                Text(value, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}

/// On desktop the two columns share the Row via flex; on mobile the Flex
/// is vertical and unconstrained, so the child is returned unwrapped
/// instead of an invalid zero-flex Expanded.
Widget _wrapFlexible({required bool isMobile, required int flex, required Widget child}) {
  return isMobile ? child : Expanded(flex: flex, child: child);
}
