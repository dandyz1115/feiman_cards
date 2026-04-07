/// 应用常量配置
class AppConstants {
  // 应用信息
  static const String appName = '费曼知识卡片';
  static const String appVersion = '1.0.0';

  // 存储键
  static const String cardsBoxName = 'feiman_cards';
  static const String settingsBoxName = 'settings';

  // 路由
  static const String routeHome = '/';
  static const String routeCreate = '/create';
  static const String routeCards = '/cards';
  static const String routeCardDetail = '/card/:id';
  static const String routeShare = '/share';

  // 卡片模板
  static const List<CardTemplate> templates = [
    CardTemplate(
      id: 'default',
      name: '简约',
      backgroundColor: '#FFFFFFFF',
      textColor: '#FF1F2937',
      accentColor: '#FF2563EB',
    ),
    CardTemplate(
      id: 'dark',
      name: '深色',
      backgroundColor: '#FF1F2937',
      textColor: '#FFFFFFFF',
      accentColor: '#FF60A5FA',
    ),
    CardTemplate(
      id: 'warm',
      name: '温暖',
      backgroundColor: '#FFFEF3C7',
      textColor: '#FF1F2937',
      accentColor: '#FFD97706',
    ),
    CardTemplate(
      id: 'green',
      name: '清新',
      backgroundColor: '#FFECFDF5',
      textColor: '#FF1F2937',
      accentColor: '#FF059669',
    ),
  ];

  // 费曼学习法引导文案
  static const List<String> feymanTips = [
    '想象你在教一个小学生，用最简单的语言解释',
    '避免使用专业术语，如果必须使用，请解释它',
    '用生活中的例子来类比这个概念',
    '如果卡壳了，回到学习材料重新理解',
  ];
}

/// 卡片模板
class CardTemplate {
  final String id;
  final String name;
  final String backgroundColor;
  final String textColor;
  final String accentColor;

  const CardTemplate({
    required this.id,
    required this.name,
    required this.backgroundColor,
    required this.textColor,
    required this.accentColor,
  });
}
