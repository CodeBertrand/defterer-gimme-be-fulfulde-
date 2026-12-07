import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AboutDeveloperSection extends StatelessWidget {
  const AboutDeveloperSection({super.key});

  void _copyValue(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label copié : $value'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurface.withValues(alpha: 0.72),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            'À PROPOS',
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 1.2,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface.withValues(alpha: 0.65),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.45),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Deftere Gimmi',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'v1.0.0',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Recueil de 107 cantiques en Fulfuldé — Consultation 100 % hors-ligne.',
                style: mutedStyle,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Divider(
                  height: 1,
                  color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              Text(
                'Développeur',
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 0.6,
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Bertrand Houtoumtai Boukar',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              const _InfoRow(
                icon: Icons.location_on_outlined,
                value: 'Yaoundé, Cameroun',
              ),
              _InfoRow(
                icon: Icons.phone_outlined,
                value: '+237 692 063 014',
                onTap: () => _copyValue(context, 'Numéro', '+237 692 063 014'),
              ),
              _InfoRow(
                icon: Icons.mail_outline,
                value: 'hbdev40@gmail.com',
                onTap: () => _copyValue(context, 'E-mail', 'hbdev40@gmail.com'),
              ),
              _InfoRow(
                icon: Icons.code,
                value: '@CodeBertrand',
                onTap: () => _copyValue(
                  context,
                  'GitHub',
                  'https://github.com/CodeBertrand',
                ),
              ),
              _InfoRow(
                icon: Icons.work_outline,
                value: 'Houtoumtai Boukar Bertrand',
                onTap: () => _copyValue(
                  context,
                  'LinkedIn',
                  'Houtoumtai Boukar Bertrand',
                ),
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.value,
    this.onTap,
    this.isLast = false,
  });

  final IconData icon;
  final String value;
  final VoidCallback? onTap;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 2),
          child: Row(
            children: [
              Icon(icon, size: 18, color: colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
              if (onTap != null)
                Icon(
                  Icons.copy_rounded,
                  size: 15,
                  color: colorScheme.onSurface.withValues(alpha: 0.45),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
