# QString-arg-FieldWidth_Alignment

**Tags:** #QString #Qt #StringFormat #C++ #FieldWidth #Alignment

---

## 1. Purpose / 功能
`QString::arg()` 用于将字符串中的占位符 `%1`, `%2` 等替换为实际值，并可指定 **输出宽度、对齐方式**。

- 方便做 **状态栏显示、控制台输出、表格对齐**。
- 可以控制数字左对齐或右对齐，以及填充字符。

---

## 2. Function Signature / 函数原型
```cpp
QString QString::arg(int a, int fieldWidth = 0, int base = 10, QChar fillChar = ' ')
QString QString::arg(double a, int fieldWidth = 0, char format = 'g', int precision = -1, QChar fillChar = ' ')
QString QString::arg(const QString &a, int fieldWidth = 0, QChar fillChar = ' ')
```
- a: 要替换的值
- fieldWidth: 输出字段最小宽度
- 正数 → 右对齐
- 负数 → 左对齐
- fillChar: 宽度不足时填充的字符（默认空格 ' '）

---

## 3. Examples / 示例
```cpp
int line = 1;
int lineCount = 53;
QString s;

s = QString("Progress: %1%").arg((int)(line * 1.0 / lineCount * 100), 2);
// 输出: "Progress:  1%"  （数字右对齐，占两位宽度）
```
