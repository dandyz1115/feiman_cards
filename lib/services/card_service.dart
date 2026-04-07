import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/app_constants.dart';
import '../models/card_model.dart';

/// 卡片服务 - 管理卡片的 CRUD 操作
class CardService {
  static final CardService _instance = CardService._internal();
  factory CardService() => _instance;

  final Box<FeiManCard> _cardsBox;
  final _uuid = const Uuid();

  CardService._internal() : _cardsBox = Hive.box<FeiManCard>(AppConstants.cardsBoxName);

  /// 获取所有卡片
  List<FeiManCard> getAllCards() {
    final cards = _cardsBox.values.toList();
    cards.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return cards;
  }

  /// 根据 ID 获取卡片
  FeiManCard? getCardById(String id) {
    return _cardsBox.get(id);
  }

  /// 创建新卡片
  FeiManCard createCard({
    required String topic,
    required String explanation,
    required String analogy,
    List<String>? keyPoints,
    String? templateId,
  }) {
    final card = FeiManCard(
      id: _uuid.v4(),
      topic: topic,
      explanation: explanation,
      analogy: analogy,
      keyPoints: keyPoints ?? [],
      templateId: templateId ?? 'default',
      backgroundColor: AppConstants.templates.first.backgroundColor,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      shareCount: 0,
    );

    _cardsBox.put(card.id, card);
    return card;
  }

  /// 更新卡片
  void updateCard(FeiManCard card) {
    card.updatedAt = DateTime.now();
    _cardsBox.put(card.id, card);
  }

  /// 删除卡片
  void deleteCard(String id) {
    _cardsBox.delete(id);
  }

  /// 增加分享次数
  void incrementShareCount(String id) {
    final card = _cardsBox.get(id);
    if (card != null) {
      card.shareCount++;
      card.updatedAt = DateTime.now();
      _cardsBox.put(id, card);
    }
  }

  /// 获取卡片数量
  int getCardCount() {
    return _cardsBox.length;
  }
}
