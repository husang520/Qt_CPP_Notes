# Qt_Syntax

## 在 Qt 中：
- 没有 parent 的 QWidget = 独立窗口 
- 例如：

```cpp
rightfloatWindow = new RightFloatWindow;
```

- 虽然有 parent 一旦设置了 Qt::ToolTip  → 它在行为上仍然表现为 顶级悬浮窗

---

- Qt 异形悬浮窗（Floating Shaped Widget）常见用途：
- 桌面助手

- 悬浮快捷入口

- IM 悬浮头像

- 游戏工具窗

- 桌面宠物