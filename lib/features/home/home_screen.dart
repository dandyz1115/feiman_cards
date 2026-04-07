import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 首页
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // 首页不允许返回
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('费曼知识卡片'),
          actions: [
            IconButton(
              icon: const Icon(Icons.library_books),
              onPressed: () => context.push('/cards'),
              tooltip: '卡片库',
            ),
          ],
        ),
        body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 欢迎区域
              Text(
                '用费曼学习法，\n把知识变成卡片',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      height: 1.3,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                '用最简单的语言解释复杂的概念，并分享给他人',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),

              // 创建卡片按钮
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.push('/create'),
                  icon: const Icon(Icons.add_circle_outline, size: 24),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text('创建卡片', style: TextStyle(fontSize: 16)),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/cards'),
                  icon: const Icon(Icons.library_books),
                  label: const Text('查看卡片库'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 费曼学习法说明
              Text(
                '什么是费曼学习法？',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              _buildFeynmanCard(context),
              const SizedBox(height: 24),

              // 使用步骤
              Text(
                '如何使用？',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              _buildStepCard(context, '1', '选择一个知识点', '输入你想学习的概念或知识点'),
              const SizedBox(height: 8),
              _buildStepCard(context, '2', '用简单语言解释', '想象你在教小学生，避免专业术语'),
              const SizedBox(height: 8),
              _buildStepCard(context, '3', '举例子类比', '用生活中的例子来类比这个概念'),
              const SizedBox(height: 8),
              _buildStepCard(context, '4', '生成并分享', '美化卡片并分享到社交媒体'),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildFeynmanCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.school, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  '费曼技巧',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('费曼学习法的核心是：'),
            const SizedBox(height: 8),
            _buildTip('如果你不能简单解释它，你就没有真正理解它'),
            _buildTip('用通俗语言代替专业术语'),
            _buildTip('通过教学来检验自己的理解'),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: Colors.grey)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _buildStepCard(BuildContext context, String step, String title, String desc) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  step,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    desc,
                    style: Theme.of(context).textTheme.bodySmall,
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
