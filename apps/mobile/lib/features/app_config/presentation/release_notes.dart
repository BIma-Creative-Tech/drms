import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/config/app_env.dart';
import '../../../core/platform/browser.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/widgets/pk_ui.dart';
import '../domain/app_config.dart';

/// "Yang baru di versi X" + bullets from `GET /app/config` `releaseNotes` (plain text, rendered as text).
class ReleaseNotesList extends StatelessWidget {
  const ReleaseNotesList({super.key, required this.version, required this.notes});
  final String version;
  final List<String> notes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      key: const Key('release-notes'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const PkIconChip(icon: Icons.auto_awesome_outlined, size: 32),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                AppLocalizations.of(context).releaseNotesTitle(version),
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final n in notes)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 10),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: theme.colorScheme.primary, shape: BoxShape.circle),
                  ),
                ),
                Expanded(child: Text(n, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
      ],
    );
  }
}

/// Download link as on the blocking update screen (no browser package: the link is shown + copyable), or
/// "hubungi admin" when the server has no download URL. A Google Play build ([AppEnv.isPlayBuild]) never shows the
/// APK link (Device and Network Abuse policy): it offers "Buka Google Play" instead.
class UpdateDownloadLink extends ConsumerWidget {
  const UpdateDownloadLink({super.key, required this.url});
  final String? url;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(appEnvProvider).isPlayBuild) return const PlayStoreUpdateLink();
    final t = AppLocalizations.of(context);
    final url = this.url;
    if (url == null) return Text(t.updateContactAdmin, textAlign: TextAlign.center);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          t.updateDownloadHint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(PkRadius.sm),
          ),
          child: SelectableText(
            url,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const Key('update-copy-link'),
          onPressed: () => Clipboard.setData(ClipboardData(text: url)),
          icon: const Icon(Icons.copy),
          label: Text(t.copyLink),
        ),
      ],
    );
  }
}

/// Google Play build: "Buka Google Play" opens the store listing (the Play Store app takes the https link).
class PlayStoreUpdateLink extends ConsumerStatefulWidget {
  const PlayStoreUpdateLink({super.key});

  @override
  ConsumerState<PlayStoreUpdateLink> createState() => _PlayStoreUpdateLinkState();
}

class _PlayStoreUpdateLinkState extends ConsumerState<PlayStoreUpdateLink> {
  bool _failed = false;

  Future<void> _open() async {
    final ok = await ref.read(browserProvider).open(AppEnv.playStoreUrl);
    if (mounted) setState(() => _failed = !ok);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      key: const Key('update-play'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          t.updatePlayHint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          key: const Key('update-open-play'),
          onPressed: _open,
          icon: const Icon(Icons.shop_outlined),
          label: Text(t.updatePlayOpen),
        ),
        if (_failed) ...[
          const SizedBox(height: 8),
          Text(
            t.updatePlayOpenFailed,
            key: const Key('update-play-failed'),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
          ),
        ],
      ],
    );
  }
}

/// Home banner → this sheet: latest version, its release notes (when the server sends them) and the link.
Future<void> showUpdateAvailableSheet(BuildContext context, AppConfig cfg) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => UpdateAvailableSheet(cfg: cfg),
);

class UpdateAvailableSheet extends ConsumerWidget {
  const UpdateAvailableSheet({super.key, required this.cfg});
  final AppConfig cfg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final latest = cfg.latestAppVersion ?? '?';
    return SingleChildScrollView(
      key: const Key('update-sheet'),
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const PkIconChip(icon: Icons.system_update, size: 44),
              const SizedBox(width: 12),
              Expanded(child: Text(t.updateAvailable(latest), style: Theme.of(context).textTheme.titleLarge)),
            ],
          ),
          const SizedBox(height: 16),
          if (cfg.releaseNotes.isNotEmpty && cfg.latestAppVersion != null) ...[
            PkCard(
              child: ReleaseNotesList(version: latest, notes: cfg.releaseNotes),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            ref.watch(appEnvProvider).isPlayBuild ? t.updatePlayHowTo : t.updateHowTo,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          UpdateDownloadLink(url: cfg.appDownloadUrl),
        ],
      ),
    );
  }
}
