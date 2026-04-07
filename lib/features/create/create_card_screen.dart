import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/card_service.dart';
import '../../core/constants/app_constants.dart';

/// 创建卡片页面
class CreateCardScreen extends StatefulWidget {
  const CreateCardScreen({super.key});

  @override
  State<CreateCardScreen> createState() => _CreateCardScreenState();
}

class _CreateCardScreenState extends State<CreateCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _topicController = TextEditingController();
  final _explanationController = TextEditingController();
  final _analogyController = TextEditingController();

  int _currentStep = 0;
  bool _isSaving = false;

  @override
  void dispose() {
    _topicController.dispose();
    _explanationController.dispose();
    _analogyController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _currentStep++;
      });
    }
  }

  void _previousStep() {
    setState(() {
      _currentStep--;
    });
  }

  Future<void> _saveCard() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final cardService = CardService();
      cardService.createCard(
        topic: _topicController.text.trim(),
        explanation: _explanationController.text.trim(),
        analogy: _analogyController.text.trim(),
      );

      if (mounted) {
        setState(() {
          _isSaving = false;
        });
        _showSuccessDialog();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('保存失败：$e')),
        );
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            const Text('创建成功'),
          ],
        ),
        content: const Text('你的知识卡片已创建完成'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // 关闭对话框
              context.go('/cards');   // 跳转到卡片列表
            },
            child: const Text('查看卡片'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context); // 关闭对话框
              // 重置表单
              _topicController.clear();
              _explanationController.clear();
              _analogyController.clear();
              setState(() {
                _currentStep = 0;
              });
            },
            child: const Text('继续创建'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('创建卡片'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Column(
        children: [
          // 进度指示器
          LinearProgressIndicator(
            value: (_currentStep + 1) / 3,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
          // 表单内容
          Expanded(
            child: _currentStep == 0
                ? _buildTopicInput()
                : _currentStep == 1
                    ? _buildExplanationInput()
                    : _buildAnalogyInput(),
          ),
          // 底部按钮
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _isSaving ? null : _previousStep,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('上一步'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            if (_currentStep > 0) const SizedBox(width: 12),
            Expanded(
              flex: _currentStep > 0 ? 1 : 2,
              child: FilledButton.icon(
                onPressed: _isSaving
                    ? null
                    : (_currentStep < 2 ? _nextStep : _saveCard),
                icon: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : (_currentStep < 2
                        ? const Icon(Icons.arrow_forward)
                        : const Icon(Icons.check)),
                label: Text(_isSaving
                    ? '保存中...'
                    : (_currentStep < 2 ? '下一步' : '完成')),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 步骤 1: 输入知识点
  Widget _buildTopicInput() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '第一步',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Text('选择一个知识点'),
          const SizedBox(height: 24),

          Form(
            key: _formKey,
            child: TextFormField(
              controller: _topicController,
              decoration: const InputDecoration(
                labelText: '知识点主题',
                hintText: '例如：什么是量子力学？',
                prefixIcon: Icon(Icons.lightbulb_outline),
              ),
              maxLines: 2,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '请输入知识点主题';
                }
                return null;
              },
            ),
          ),

          const SizedBox(height: 32),

          // 提示卡片
          Card(
            color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tips_and_updates,
                           size: 20,
                           color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 8),
                      const Text('小贴士', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('选择一个你真正想理解的概念，越具体越好'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 步骤 2: 费曼解释
  Widget _buildExplanationInput() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '第二步',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Text('用简单语言解释'),
          const SizedBox(height: 24),

          Form(
            key: _formKey,
            child: TextFormField(
              controller: _explanationController,
              decoration: const InputDecoration(
                labelText: '你的解释',
                hintText: '想象你在教一个小学生...',
                prefixIcon: Icon(Icons.edit_note),
              ),
              maxLines: 8,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '请输入你的解释';
                }
                return null;
              },
            ),
          ),

          const SizedBox(height: 16),

          // 费曼技巧提示
          ...AppConstants.feymanTips.map((tip) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• ', style: TextStyle(color: Colors.grey)),
                Expanded(child: Text(tip, style: const TextStyle(fontSize: 13))),
              ],
            ),
          )),
        ],
      ),
    );
  }

  /// 步骤 3: 类比示例
  Widget _buildAnalogyInput() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '第三步',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Text('举例子、做类比'),
          const SizedBox(height: 24),

          Form(
            key: _formKey,
            child: TextFormField(
              controller: _analogyController,
              decoration: const InputDecoration(
                labelText: '类比示例',
                hintText: '这就像是...',
                prefixIcon: Icon(Icons.compare_arrows),
              ),
              maxLines: 4,
              textInputAction: TextInputAction.done,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '请输入类比示例';
                }
                return null;
              },
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('示例：', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(text: '解释量子隧穿效应：\n', style: TextStyle(fontStyle: FontStyle.italic)),
                        const TextSpan(text: '粒子可以穿过势垒...\n\n', style: TextStyle(color: Colors.grey)),
                        const TextSpan(text: '类比：\n', style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(
                          text: '就像你穿过一堵墙——在经典世界里不可能，但在量子世界里，只要概率足够小但非零，就有可能发生！',
                          style: TextStyle(color: Theme.of(context).colorScheme.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
