# CPPClass

**Tags**: #class #C++ #

## 直接结论
在存在继承关系时，构造派生类对象一定会先构造基类子对象：

- 执行基类的构造函数
- 初始化基类中声明的所有成员变量
- 然后才进入派生类自身的构造过程 并初始化派生类的所有成员变量
- 只要一个类“可能被当作基类使用，并且通过基类指针删除派生类对象”，那么它的析构函数就必须是 virtual。
- 通过基类指针删除派生类对象  ---> class Derived : public Base     Base* p = new Derived;  delete p; 这里的 Base 类中的虚构函数必须声明为 virtual 。
- Base* p = new Derived;   这里就是使用 基类指针指向派生类对象。cpp 的多态特性。例如 我有一个 形状 Shape 类 ，还有 圆 类 、矩形类等全都继承 Shape 类。

## override 和 virtual 的关系（非常重要）

- 在派生类中：
```cpp 
void draw() override;
``` 
已经隐含是 virtual 了。 只要你打算重写基类的虚函数，就一律加 override。



