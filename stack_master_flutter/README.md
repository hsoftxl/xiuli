# 堆叠大师 - Flutter Flame 原生应用

一个从HTML5 Canvas游戏重构的Flutter原生应用，使用Flame游戏引擎。

## 项目结构

```
stack_master_flutter/
├── lib/
│   ├── main.dart                    # 入口文件
│   └── game/
│       ├── stack_game.dart         # 主游戏类
│       ├── game_state.dart         # 游戏状态管理
│       ├── components/
│       │   └── block.dart          # 方块组件
│       ├── config/
│       │   ├── levels.dart         # 关卡配置
│       │   └── themes.dart         # 主题配置
│       └── ui/
│           └── main_menu.dart      # 主菜单
└── pubspec.yaml
```

## 功能特性

- ✅ 完整的游戏循环和渲染系统
- ✅ 方块堆叠机制
- ✅ 10个关卡配置
- ✅ 护盾系统
- ✅ 完美对齐奖励
- ✅ 粒子特效
- ✅ 多个主题支持
- ✅ 状态管理（Provider）

## 核心技术转换

从HTML5/JS到Flutter/Flame的核心转换：

| 功能 | HTML5/JS | Flutter/Flame |
|------|-----------|----------------|
| 游戏循环 | requestAnimationFrame | Flame的update()方法 |
| 渲染 | Canvas API | Flame的render() + Flutter Canvas |
| 交互 | addEventListener('click') | Flame的TapDetector |
| 状态管理 | 全局gameState对象 | ChangeNotifier + Provider |
| 动画 | CSS/setTimeout | Flame动画系统 |
| 存储 | localStorage | shared_preferences |

## 如何运行

### 1. 确保环境准备

确保你已经安装了：
- Flutter SDK (>=3.0.0)
- 一个连接的设备或模拟器

### 2. 安装依赖

```bash
cd stack_master_flutter
flutter pub get
```

### 3. 运行项目

```bash
flutter run
```

## 依赖库

- `flutter`: Flutter SDK
- `flame`: ^1.10.0 - 游戏引擎
- `provider`: ^6.1.0 - 状态管理
- `shared_preferences`: ^2.2.0 - 本地存储
- `audioplayers`: ^5.2.0 - 音频播放
- `flame_audio`: ^2.1.0 - Flame音频扩展

## 游戏玩法

1. 点击屏幕或按空格键放下方块
2. 尽可能完美对齐方块获得护盾
3. 连续3次完美对齐额外奖励护盾
4. 失误时消耗护盾抵消失败
5. 达到目标层数通关

## 注意事项

当前项目是一个基础版本，包含：
- 完整的核心游戏机制
- 主菜单界面
- 基础的状态管理

如需完整功能（暂停菜单、游戏结束、通关界面等），可以继续扩展。
