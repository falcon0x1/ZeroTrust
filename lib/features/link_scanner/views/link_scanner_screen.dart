import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/cyber_scaffold.dart';
import '../../../core/widgets/animations/radar_pulse.dart';
import '../controllers/link_scanner_controller.dart';
import '../data/models/link_scan_result.dart';

class LinkScannerScreen extends StatelessWidget {
  const LinkScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LinkScannerController());
    final urlController = TextEditingController();

    // Use CyberScaffold and wrap body with RadarPulse
    return CyberScaffold(
      enableScanLine: false, // Usage of custom RadarPulse instead
      body: RadarPulse(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      const SizedBox(height: 24),

                      // URL Input
                      _buildUrlInput(context, urlController, controller),
                      const SizedBox(height: 16),

                      // Scan Button
                      _buildScanButton(context, urlController, controller),
                    ],
                  ),
                ),
              ),

              // Error Message
              Obx(() => _buildError(context, controller)),

              // Scan Result
              Obx(() => _buildResult(controller)),

              // History
              Obx(() => _buildHistoryHeader(context, controller)),
              Obx(() => _buildHistory(controller)),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.caution.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.caution.withValues(alpha: 0.3),
              ),
            ),
            child: const Icon(
              Icons.link_off,
              color: AppColors.caution,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LINK ANALYZER',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.caution,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                Text(
                  'Scan for phishing & malware',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrlInput(
    BuildContext context,
    TextEditingController urlController,
    LinkScannerController controller,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.caution.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: -5,
          ),
        ],
      ),
      child: TextField(
        controller: urlController,
        keyboardType: TextInputType.url,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => controller.scanUrl(urlController.text),
        style: const TextStyle(fontFamily: 'monospace'),
        decoration: InputDecoration(
          hintText: 'Paste suspicious link here...',
          prefixIcon: const Icon(Icons.link, color: AppColors.caution),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.paste, color: AppColors.textMuted),
                tooltip: 'Paste from clipboard',
                onPressed: () async {
                  final data = await Clipboard.getData('text/plain');
                  if (data?.text != null) {
                    urlController.text = data!.text!;
                  }
                },
              ),
              Obx(
                () => controller.isLoading.value
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.caution,
                          ),
                        ),
                      )
                    : IconButton(
                        icon: const Icon(
                          Icons.search,
                          color: AppColors.caution,
                        ),
                        onPressed: () => controller.scanUrl(urlController.text),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScanButton(
    BuildContext context,
    TextEditingController urlController,
    LinkScannerController controller,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [AppColors.caution, Color(0xFFFF8C00)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.caution.withValues(alpha: 0.4),
            blurRadius: 20,
            spreadRadius: -5,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Obx(
        () => ElevatedButton.icon(
          onPressed: controller.isLoading.value
              ? null
              : () => controller.scanUrl(urlController.text),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          icon: controller.isLoading.value
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.background,
                  ),
                )
              : const Icon(Icons.security_rounded, color: AppColors.background),
          label: Text(
            controller.isLoading.value ? 'ANALYZING...' : 'SCAN URL',
            style: const TextStyle(
              color: AppColors.background,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, LinkScannerController controller) {
    if (controller.error.value.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.critical.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.critical.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.error_outline, color: AppColors.critical),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  controller.error.value,
                  style: const TextStyle(color: AppColors.critical),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResult(LinkScannerController controller) {
    final result = controller.lastResult.value;
    if (result == null) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: _ScanResultCard(result: result),
      ),
    );
  }

  Widget _buildHistoryHeader(
    BuildContext context,
    LinkScannerController controller,
  ) {
    if (controller.scanHistory.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.history, color: AppColors.neonCyan, size: 18),
                const SizedBox(width: 8),
                Text(
                  'RECENT SCANS',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.neonCyan,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: controller.clearHistory,
              child: const Text('CLEAR', style: TextStyle(letterSpacing: 1)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistory(LinkScannerController controller) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) =>
              _HistoryItem(result: controller.scanHistory[index]),
          childCount: controller.scanHistory.length,
        ),
      ),
    );
  }
}

class _ScanResultCard extends StatelessWidget {
  final LinkScanResult result;

  const _ScanResultCard({required this.result});

  Color get _statusColor {
    if (result.isSafe) return AppColors.safe;
    if (result.isPhishing || result.isMalicious) return AppColors.critical;
    return AppColors.caution;
  }

  IconData get _statusIcon {
    if (result.isSafe) return Icons.verified_user;
    if (result.isPhishing) return Icons.phishing;
    if (result.isMalicious) return Icons.dangerous;
    return Icons.warning;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _statusColor.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: _statusColor.withValues(alpha: 0.2),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_statusIcon, color: _statusColor, size: 48),
                ),
                const SizedBox(height: 16),
                Text(
                  result.status.toUpperCase(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: _statusColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  result.statusDescription,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.link, color: AppColors.neonCyan, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      'SCANNED URL:',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.neonCyan,
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  result.url,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.cloud_sync,
                      color: AppColors.textMuted,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'SOURCE: ',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      result.scanSource.toUpperCase(),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: result.scanSource.contains('Cloud')
                            ? AppColors.neonCyan
                            : AppColors.caution,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                if (result.detections.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Divider(color: AppColors.border),
                  const SizedBox(height: 8),
                  ...result.detections.map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.warning_amber,
                            size: 14,
                            color: _statusColor,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              d,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: _statusColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final LinkScanResult result;

  const _HistoryItem({required this.result});

  Color get _statusColor {
    if (result.isSafe) return AppColors.safe;
    if (result.isPhishing || result.isMalicious) return AppColors.critical;
    return AppColors.caution;
  }

  IconData get _statusIcon {
    if (result.isSafe) return Icons.check_circle_outline;
    if (result.isPhishing) return Icons.phishing_outlined;
    if (result.isMalicious) return Icons.dangerous_outlined;
    return Icons.warning_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _statusColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(_statusIcon, color: _statusColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.url,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  result.status.toUpperCase(),
                  style: TextStyle(
                    color: _statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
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
