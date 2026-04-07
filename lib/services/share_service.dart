import 'dart:io';
import 'dart:typed_data' as typed_data;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import '../models/card_model.dart';
import '../core/constants/app_constants.dart';

/// 分享服务 - 处理卡片截图和分享
class ShareService {
  static final ShareService _instance = ShareService._internal();
  factory ShareService() => _instance;

  ShareService._internal();

  /// 分享卡片到社交媒体（文本）
  Future<void> shareCard(FeiManCard card) async {
    try {
      final shareText = '''
【费曼知识卡片】${card.topic}

💡 解释：
${card.explanation}

🔄 类比：
${card.analogy}

---
来自「费曼知识卡片」App
用费曼学习法，把知识变成卡片
📱 点击下载：应用商店搜索「费曼知识卡片」
''';

      await Share.share(
        shareText,
        subject: card.topic,
      );
    } catch (e) {
      throw Exception('分享失败：$e');
    }
  }

  /// 生成并分享卡片图片
  Future<typed_data.Uint8List?> generateCardImage(
    FeiManCard card,
  ) async {
    try {
      final controller = ScreenshotController();

      // 获取卡片模板
      final template = AppConstants.templates.firstWhere(
        (t) => t.id == card.templateId,
        orElse: () => AppConstants.templates.first,
      );

      // 创建卡片组件
      final cardWidget = _buildShareCardWidget(card, template);

      // 捕获截图
      final image = await controller.captureFromWidget(
        Container(
          color: Colors.transparent,
          child: cardWidget,
        ),
        delay: const Duration(milliseconds: 100),
        pixelRatio: 2.0, // 高清截图
      );

      return image;
    } catch (e) {
      debugPrint('生成卡片图片失败：$e');
      return null;
    }
  }

  /// 保存卡片图片到相册
  Future<bool> saveCardToAlbum(
    FeiManCard card,
  ) async {
    try {
      // 请求存储权限
      var status = await Permission.storage.status;
      if (!status.isGranted) {
        status = await Permission.storage.request();
        if (!status.isGranted) {
          // 尝试请求管理所有文件权限（Android 11+）
          status = await Permission.manageExternalStorage.request();
        }
      }

      // 生成图片
      final image = await generateCardImage(card);
      if (image == null) return false;

      // 保存到相册
      final result = await ImageGallerySaver.saveImage(
        image,
        name: 'feiman_${DateTime.now().millisecondsSinceEpoch}',
        quality: 95,
      );

      return result['isSuccess'] ?? false;
    } catch (e) {
      debugPrint('保存失败：$e');
      throw Exception('保存失败：$e');
    }
  }

  /// 分享卡片图片
  Future<void> shareCardImage(FeiManCard card) async {
    try {
      // 生成图片
      final image = await generateCardImage(card);
      if (image == null) {
        throw Exception('生成图片失败');
      }

      // 保存到临时目录
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/feiman_card_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = await File(filePath).create();
      await file.writeAsBytes(image);

      // 分享图片
      final result = await Share.shareXFiles(
        [XFile(filePath)],
        text: '''
【费曼知识卡片】${card.topic}

用费曼学习法，把知识变成卡片
📱 应用商店搜索「费曼知识卡片」
''',
        subject: card.topic,
      );

      // 分享成功后增加计数
      return;
    } catch (e) {
      throw Exception('分享失败：$e');
    }
  }

  /// 构建分享卡片组件
  Widget _buildShareCardWidget(FeiManCard card, CardTemplate template) {
    return Container(
      width: 360,
      constraints: const BoxConstraints(minHeight: 520),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _hexToColor(template.backgroundColor),
            _hexToColor(template.backgroundColor).withOpacity(0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 顶部区域
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 顶部标识
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _hexToColor(template.accentColor).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.school,
                        color: _hexToColor(template.accentColor),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '费曼知识卡片',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _hexToColor(template.textColor),
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          'Feynman Cards',
                          style: TextStyle(
                            fontSize: 11,
                            color: _hexToColor(template.textColor).withOpacity(0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // 分类图标
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: _hexToColor(template.accentColor).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        _getCategoryEmoji(card.topic),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // 分隔线
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            height: 1,
            color: _hexToColor(template.textColor).withOpacity(0.15),
          ),

          const SizedBox(height: 20),

          // 主题区域
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              card.topic,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.4,
                color: _hexToColor(template.textColor),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 解释区域
          _buildContentSection(
            icon: Icons.edit_note,
            title: '解释',
            content: card.explanation,
            template: template,
          ),

          const SizedBox(height: 16),

          // 类比区域
          _buildContentSection(
            icon: Icons.compare_arrows,
            title: '类比',
            content: card.analogy,
            template: template,
          ),

          const Spacer(),

          const SizedBox(height: 20),

          // 底部信息
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _hexToColor(template.accentColor).withOpacity(0.15),
                  _hexToColor(template.accentColor).withOpacity(0.05),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                // 分隔线
                Container(
                  height: 1,
                  color: _hexToColor(template.accentColor).withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                // App 信息
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.school,
                      size: 18,
                      color: _hexToColor(template.accentColor),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '费曼知识卡片',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: _hexToColor(template.accentColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '用费曼学习法，把知识变成卡片',
                  style: TextStyle(
                    fontSize: 12,
                    color: _hexToColor(template.textColor).withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 14),
                // 下载引导
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: _hexToColor(template.accentColor),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.download_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '应用商店搜索「费曼知识卡片」',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // QR 码占位符（可选）
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '扫码下载',
                      style: TextStyle(
                        fontSize: 11,
                        color: _hexToColor(template.textColor).withOpacity(0.5),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.qr_code,
                      size: 14,
                      color: _hexToColor(template.textColor).withOpacity(0.5),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentSection({
    required IconData icon,
    required String title,
    required String content,
    required CardTemplate template,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: _hexToColor(template.accentColor),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: _hexToColor(template.textColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.7,
              color: _hexToColor(template.textColor).withOpacity(0.85),
            ),
          ),
        ],
      ),
    );
  }

  String _getCategoryEmoji(String topic) {
    if (topic.contains('物理') || topic.contains('科学')) return '🔬';
    if (topic.contains('数学')) return '📐';
    if (topic.contains('编程') || topic.contains('代码')) return '💻';
    if (topic.contains('历史')) return '📜';
    if (topic.contains('文学')) return '📚';
    if (topic.contains('艺术')) return '🎨';
    if (topic.contains('音乐')) return '🎵';
    if (topic.contains('经') || topic.contains('济')) return '💰';
    if (topic.contains('心') || topic.contains('理')) return '🧠';
    return '💡';
  }

  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse(hex, radix: 16));
  }
}
