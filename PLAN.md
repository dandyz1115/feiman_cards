# 飞满卡片 (FeiMan Cards) - 实现计划

## 项目概述

**应用名称**: 飞满卡片 (FeiMan Cards)  
**核心理念**: 费曼学习法 - 用简单的语言解释复杂的概念  
**应用类型**: 知识卡片生成与分享工具  

**核心功能**:
1. 输入知识点，生成费曼风格卡片
2. 卡片美化和编辑
3. 分享到社交媒体
4. 本地收藏管理

---

## 技术栈

- **前端**: Flutter 3.x + Dart
- **状态管理**: Provider / Riverpod
- **本地存储**: Hive / SharedPreferences
- **图片处理**: image_picker + image_editor
- **分享功能**: share_plus + image_gallery_saver
- **后端** (可选): Supabase (用户同步)

---

## 项目结构

```
feiman_cards/
├── lib/
│   ├── main.dart                    # 应用入口
│   ├── app.dart                     # App 组件
│   │
│   ├── core/                        # 核心模块
│   │   ├── constants/               # 常量定义
│   │   ├── theme/                   # 主题配置
│   │   └── utils/                   # 工具函数
│   │
│   ├── features/                    # 功能模块
│   │   ├── home/                    # 首页
│   │   │   └── home_screen.dart
│   │   ├── create/                  # 创建卡片
│   │   │   ├── create_card_screen.dart
│   │   │   ├── feyman_input_widget.dart
│   │   │   └── card_preview_widget.dart
│   │   ├── cards/                   # 卡片管理
│   │   │   ├── cards_list_screen.dart
│   │   │   └── card_detail_screen.dart
│   │   └── share/                   # 分享功能
│   │       └── share_screen.dart
│   │
│   ├── models/                      # 数据模型
│   │   └── card_model.dart
│   │
│   └── services/                    # 服务层
│       ├── card_service.dart        # 卡片服务
│       ├── storage_service.dart     # 本地存储
│       └── share_service.dart       # 分享服务
│
├── assets/
│   ├── images/                      # 图片资源
│   ├── fonts/                       # 字体资源
│   └── templates/                   # 卡片模板
│
└── pubspec.yaml
```

---

## 数据模型

```dart
class FeiManCard {
  String id;                         // 卡片 ID
  String topic;                      // 知识点主题
  String explanation;                // 费曼解释（简单语言）
  String analogy;                    // 类比示例
  List<String> keyPoints;            // 关键要点
  String backgroundColor;            // 卡片背景色
  String template;                   // 卡片模板
  DateTime createdAt;                // 创建时间
  DateTime updatedAt;                // 更新时间
  int shareCount;                    // 分享次数
}
```

---

## 实现步骤

### 阶段 1: 项目初始化 (1 小时)
- [x] 创建 Flutter 项目
- [ ] 配置依赖包
- [ ] 创建项目结构
- [ ] 配置主题和路由

### 阶段 2: 核心功能开发 (4-6 小时)
- [ ] 卡片数据模型
- [ ] 本地存储服务
- [ ] 创建卡片页面
  - [ ] 输入知识点
  - [ ] 费曼解释引导
  - [ ] 类比示例输入
- [ ] 卡片预览和编辑
- [ ] 卡片列表和详情

### 阶段 3: 分享功能 (2-3 小时)
- [ ] 生成卡片图片
- [ ] 分享到微信/微博
- [ ] 保存到相册
- [ ] 复制文字内容

### 阶段 4: UI 优化 (2-3 小时)
- [ ] 卡片模板设计
- [ ] 动画效果
- [ ] 主题切换
- [ ] 响应式布局

### 阶段 5: 后端集成 (可选)
- [ ] 用户登录
- [ ] 云端同步
- [ ] 卡片发现页

---

## 依赖包

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI 基础
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  
  # 状态管理
  flutter_riverpod: ^2.4.9
  
  # 路由
  go_router: ^14.0.0
  
  # 本地存储
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  
  # 图片处理
  image_picker: ^1.0.7
  image_gallery_saver: ^2.0.0
  
  # 分享功能
  share_plus: ^7.2.0
  
  # 权限
  permission_handler: ^11.3.0
  
  # 路径
  path_provider: ^2.1.2
```

---

## 费曼学习法流程

1. **选择知识点** - 用户输入要学习的概念
2. **解释概念** - 用简单语言解释（像教小学生）
3. **发现盲点** - 识别解释不清的地方
4. **类比简化** - 用生活中的例子类比
5. **生成卡片** - 美化为可分享的卡片

---

## 卡片模板示例

### 模板 A: 简约风格
```
┌─────────────────────────┐
│  📚 费曼卡片            │
│                         │
│  主题：{topic}          │
│                         │
│  {explanation}          │
│                         │
│  💡 类比：{analogy}     │
│                         │
│  #费曼学习法            │
└─────────────────────────┘
```

### 模板 B: 卡片风格
```
╔═════════════════════════╗
║   🎓 FeiMan Card        ║
║   ------------------   ║
║   Topic: {topic}        ║
║                         ║
║   In simple words:      ║
║   {explanation}         ║
║                         ║
║   Like: {analogy}       ║
╚═════════════════════════╝
```

---

## 时间估算

| 阶段 | 时间 |
|------|------|
| 项目初始化 | 1 小时 |
| 核心功能 | 4-6 小时 |
| 分享功能 | 2-3 小时 |
| UI 优化 | 2-3 小时 |
| 后端集成 | 待定 |
| **总计** | **9-13 小时** |

---

## 下一步

1. 配置项目依赖
2. 创建数据模型
3. 实现首页和创建卡片功能
