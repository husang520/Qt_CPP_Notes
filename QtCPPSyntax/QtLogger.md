# QtLogger

## 这里介绍一下在 vnote 源码中看到 Logger

- qInstallMessageHandler(&Logger::log); 通过条函数来加载 Logger；
- 该函数需要在 main 函数中的  QMainWindow win; 实例化之前，抢先调用，否则，无法产生效果。
- 另外需要配合 ***logger.h*** 文件来使用。
- 下面就是 ***logger.h*** 文件的所有代码。

```cpp
#ifndef LOGGER_H
#define LOGGER_H

#include <QString>
#include <QDebug>
#include <QFileInfo>

class Logger
{
public:
    Logger() = delete;

    static void log(QtMsgType p_type, const QMessageLogContext &p_context, const QString &p_msg)
    {
        QByteArray localMsg = p_msg.toUtf8();
        QString header;
        switch (p_type) {
        case QtDebugMsg:
            header = "Debug:";
            break;

        case QtInfoMsg:
            header = "Info:";
            break;

        case QtWarningMsg:
            header = "Warning:";
            break;

        case QtCriticalMsg:
            header = "Critical:";
            break;

        case QtFatalMsg:
            header = "Fatal:";

        default:
            break;
        }

        QString srcFile = QFileInfo(p_context.file).fileName();
        std::string fileStr = srcFile.toStdString();
        const char *file = fileStr.c_str();
        switch (p_type) {
        case QtDebugMsg:
        case QtInfoMsg:
        case QtWarningMsg:
        case QtCriticalMsg:
            fprintf(stderr, "%s(%s:%u) %s\n",
                    header.toStdString().c_str(), file, p_context.line, localMsg.constData());
            break;
        case QtFatalMsg:
            fprintf(stderr, "%s(%s:%u) %s\n",
                    header.toStdString().c_str(), file, p_context.line, localMsg.constData());
            abort();
        }

        fflush(stderr);
    }
};

#endif
```

- 最终就能看到类似这种的输出：
```cpp
Debug:(pegmarkdownhighlighter.cpp:567) use Markdown highlighter theme "Default"
Debug:(hunspellclient.cpp:23)  HunspellClient::HunspellClient
Warning:(loader.cpp:86) No language dictionaries for the language: "zh_CN" trying to load en_US as default
Warning:(loader.cpp:89) No language dictionaries for the language: "en_US"
Warning:(loader.cpp:86) No language dictionaries for the language: "zh_CN" trying to load en_US as default
Warning:(loader.cpp:89) No language dictionaries for the language: "en_US"
```



