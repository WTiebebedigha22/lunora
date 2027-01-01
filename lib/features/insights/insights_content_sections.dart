part of 'insights_screen.dart';

extension _InsightsContentSections on _InsightsScreenState {
  Future<void> _openSource(InsightsEntry entry) async {
    final uri = Uri.parse(entry.url);
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open this source.')),
    );
  }

  Widget _forYouCard(({EducationCard card, String subtitle}) f) {
    final card = f.card;
    final saved = widget.state.education.isSaved(card.id);
    return GestureDetector(
      onTap: () => _open(card),
      child: Container(
        decoration: BoxDecoration(
          color: LunoraTokens.card,
          borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
          border: Border.all(color: LunoraTokens.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                EducationIllustration(
                  category: card.category,
                  size: MediaQuery.of(context).size.width - 40,
                  rounded: false,
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () => _toggleSave(card),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        saved ? Icons.bookmark : Icons.bookmark_border,
                        size: 18,
                        color:
                            saved ? LunoraTokens.purple : LunoraTokens.inkSoft,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    f.subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                      color: LunoraTokens.purple,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    card.title,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: LunoraTokens.ink,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    card.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: LunoraTokens.inkSoft,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'Read more',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: LunoraTokens.purple,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        size: 14,
                        color: LunoraTokens.purple,
                      ),
                      const Spacer(),
                      Text(
                        '${card.readMinutes} min',
                        style: TextStyle(
                          fontSize: 11,
                          color: LunoraTokens.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(EducationCard card) {
    final saved = widget.state.education.isSaved(card.id);
    final read = widget.state.education.isRead(card.id);

    return GestureDetector(
      onTap: () => _open(card),
      child: Container(
        width: 190,
        // No fixed height — card grows with its content.
        decoration: BoxDecoration(
          color: LunoraTokens.card,
          borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
          border: Border.all(color: LunoraTokens.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                EducationIllustration(
                  category: card.category,
                  size: 190,
                  rounded: false,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => _toggleSave(card),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        saved ? Icons.bookmark : Icons.bookmark_border,
                        size: 16,
                        color:
                            saved ? LunoraTokens.purple : LunoraTokens.inkSoft,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    card.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: LunoraTokens.ink,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${card.readMinutes} min',
                        style: TextStyle(
                          fontSize: 11,
                          color: LunoraTokens.inkSoft,
                        ),
                      ),
                      if (read) ...[
                        const SizedBox(width: 6),
                        const Icon(Icons.check_circle,
                            size: 12, color: LunoraTokens.success),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
