import 'package:flutter/material.dart';

/// Reusable notice card.
/// Expand state parent theke ashe, tai scroll korleo hariye jay na.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.title,
    required this.isExpanded,
    required this.onToggle,
    this.description,
    this.publishDate,
    this.attachmentPreview,
    this.onDownload,
  });

  final String title;
  final String? description;
  final String? publishDate;
  final bool isExpanded;
  final VoidCallback onToggle;

  /// Attachment na thakle null din.
  final Widget? attachmentPreview;
  final VoidCallback? onDownload;

  static const _primary = Color(0xFF2563EB);
  static const _tint = Color(0xFFEFF6FF);
  static const _title = Color(0xFF0F172A);
  static const _body = Color(0xFF475569);
  static const _muted = Color(0xFF64748B);
  static const _border = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    final hasDescription = (description ?? '').trim().isNotEmpty;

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
          side: BorderSide(
            color: isExpanded ? const Color(0xFFBFDBFE) : _border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header: pura ongsho tap kore open/close kora jay.
            InkWell(
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: _tint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.campaign_outlined,
                        color: _primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: isExpanded ? null : 2,
                            overflow: isExpanded ? null : TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: _title,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              if (publishDate != null) ...[
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 13,
                                  color: _muted,
                                ),
                                const SizedBox(width: 5),
                                Flexible(
                                  child: Text(
                                    publishDate!,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: _muted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                              if (attachmentPreview != null) ...[
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.attach_file,
                                  size: 14,
                                  color: _muted,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: _muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: isExpanded
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Divider(height: 1, color: _border),
                          const SizedBox(height: 12),
                          Text(
                            hasDescription
                                ? description!
                                : 'No description available',
                            style: const TextStyle(
                              color: _body,
                              fontSize: 13,
                              height: 1.55,
                            ),
                          ),
                          if (attachmentPreview != null) ...[
                            const SizedBox(height: 14),
                            _attachment(),
                          ],
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  Widget _attachment() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 150, child: attachmentPreview),
          Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.fromLTRB(12, 4, 6, 4),
            child: Row(
              children: [
                const Icon(Icons.attach_file, size: 16, color: _muted),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Attachment',
                    style: TextStyle(
                      color: _title,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (onDownload != null)
                  TextButton.icon(
                    onPressed: onDownload,
                    style: TextButton.styleFrom(foregroundColor: _primary),
                    icon: const Icon(Icons.download_rounded, size: 18),
                    label: const Text('Download'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
