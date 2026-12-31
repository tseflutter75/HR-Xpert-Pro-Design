import 'package:flutter/material.dart';

/// Reusable employee card.
/// Kono model, GetX ba controller er upor depend kore na.
class EmployeeCard extends StatelessWidget {
  const EmployeeCard({
    super.key,
    required this.name,
    this.imageUrl,
    this.designation,
    this.department,
    this.company,
    this.mobile,
    this.whatsapp,
    this.email,
    this.onTap,
    this.onMessage,
    this.onCall,
    this.onWhatsApp,
    this.onEmail,
    this.whatsappIconAsset = 'assets/images/whatsapp.png',
  });

  final String name;
  final String? imageUrl;
  final String? designation;
  final String? department;
  final String? company;
  final String? mobile;
  final String? whatsapp;
  final String? email;

  final VoidCallback? onTap;
  final VoidCallback? onMessage;
  final VoidCallback? onCall;
  final VoidCallback? onWhatsApp;
  final VoidCallback? onEmail;

  final String whatsappIconAsset;

  static const _primary = Color(0xFF2563EB);
  static const _success = Color(0xFF16A34A);
  static const _whatsappColor = Color(0xFF128C7E);
  static const _title = Color(0xFF0F172A);
  static const _muted = Color(0xFF64748B);
  static const _border = Color(0xFFE2E8F0);

  static bool _has(String? value) => value != null && value.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    final orgLine = [department, company].where(_has).join(' • ');

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x140F172A),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: _border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Avatar(imageUrl: imageUrl, name: name),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: _title,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (_has(designation)) ...[
                            const SizedBox(height: 4),
                            _Badge(text: designation!),
                          ],
                          if (orgLine.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              orgLine,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: _muted,
                                fontSize: 12,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (onTap != null)
                      const Icon(Icons.chevron_right, color: _muted),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: _border),
                const SizedBox(height: 10),
                _InfoRow(
                  icon: Icons.phone_iphone,
                  label: 'Mobile',
                  value: mobile,
                ),
                _InfoRow(
                  icon: Icons.chat_bubble_outline,
                  label: 'WhatsApp',
                  value: whatsapp,
                ),
                _InfoRow(
                  icon: Icons.mail_outline,
                  label: 'Email',
                  value: email,
                  onTap: _has(email) ? onEmail : null,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _ActionButton(
                        label: 'SMS',
                        color: _primary,
                        icon: const Icon(Icons.message, size: 18),
                        onPressed: _has(mobile) ? onMessage : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ActionButton(
                        label: 'Call',
                        color: _success,
                        icon: const Icon(Icons.call, size: 18),
                        onPressed: _has(mobile) ? onCall : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _ActionButton(
                        label: 'WhatsApp',
                        color: _whatsappColor,
                        icon: Image.asset(
                          whatsappIconAsset,
                          width: 18,
                          height: 18,
                        ),
                        onPressed: _has(whatsapp) || _has(mobile)
                            ? onWhatsApp
                            : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.imageUrl, required this.name});

  final String? imageUrl;
  final String name;

  static const double _size = 72;

  @override
  Widget build(BuildContext context) {
    // Chobi na thakle ba load fail korle name er prothom letter dekhabe.
    final trimmed = name.trim();
    final fallback = Center(
      child: Text(
        trimmed.isEmpty ? '?' : trimmed.characters.first.toUpperCase(),
        style: const TextStyle(
          color: EmployeeCard._primary,
          fontSize: 26,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    return Container(
      width: _size,
      height: _size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: EmployeeCard._has(imageUrl)
          ? Image.network(
              Uri.encodeFull(imageUrl!),
              width: _size,
              height: _size,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => fallback,
            )
          : fallback,
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: EmployeeCard._primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final available = EmployeeCard._has(value);

    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 15, color: EmployeeCard._muted),
          const SizedBox(width: 8),
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: const TextStyle(color: EmployeeCard._muted, fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              available ? value! : 'Not Available',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: !available
                    ? EmployeeCard._muted
                    : onTap != null
                    ? EmployeeCard._primary
                    : EmployeeCard._title,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final Widget icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final foreground = enabled ? color : const Color(0xFF94A3B8);

    return Material(
      color: const Color(0xFFF8FAFC),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: EmployeeCard._border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Disabled button e tap korle jeno card er onTap na chole.
        onTap: onPressed ?? () {},
        child: SizedBox(
          height: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconTheme(
                data: IconThemeData(color: foreground),
                child: Opacity(opacity: enabled ? 1 : 0.4, child: icon),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
