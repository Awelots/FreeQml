#include <QApplication>
#include <QMainWindow>
#include <QQuickWidget>
#include <QQuickStyle>
#include <QDockWidget>
#include <QToolBar>
#include <QAction>
#include <QFileSystemWatcher>
#include <QFile>
#include <QTimer>
#include <QDateTime>
#include <QJsonDocument>
#include <QJsonObject>
#include <QDir>
#include <QDebug>
#include <QQmlEngine>

QString loadQmlPathFromJson(const QString &jsonPath)
{
    QString qmlPath;
    if (QFile::exists(jsonPath)) {
        QFile file(jsonPath);
        if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
            QByteArray data = file.readAll();
            file.close();

            QJsonParseError parseError;
            QJsonDocument doc = QJsonDocument::fromJson(data, &parseError);
            if (parseError.error == QJsonParseError::NoError && doc.isObject()) {
                QJsonObject obj = doc.object();
                if (obj.contains("qmlPath"))
                    qmlPath = obj.value("qmlPath").toString();
            } else {
                qDebug() << "JSON解析失败:" << parseError.errorString();
            }
        }
    }
    return qmlPath;
}

QStringList listAllQmlFiles(const QString &dirPath)
{
    QStringList result;
    QDir dir(dirPath);
    if (!dir.exists())
        return result;

    QFileInfoList entries = dir.entryInfoList(QDir::Files | QDir::NoDotAndDotDot | QDir::Dirs);
    for (const QFileInfo &entry : entries) {
        if (entry.isDir()) {
            result.append(listAllQmlFiles(entry.absoluteFilePath())); // 递归
        } else if (entry.suffix().toLower() == "qml") {
            result.append(entry.absoluteFilePath());
        }
    }
    return result;
}

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    QMainWindow mainWindow;
    mainWindow.setWindowTitle("MainWindow with QML Dock - 热重载功能");
    mainWindow.resize(1200, 1000);

    QQuickStyle::setStyle("Basic");
    QQuickWidget *qquickWidget = new QQuickWidget;

    // 1️⃣ 从 JSON 获取 QML 路径
    QString jsonPath = QCoreApplication::applicationDirPath() + "/qml_config.json";
    QString qmlPath = loadQmlPathFromJson(jsonPath);
    if (qmlPath.isEmpty()) {
        qmlPath = "qml/Main.qml";
        qDebug() << "使用默认QML路径:" << qmlPath;
    } else {
        qDebug() << "从JSON读取到QML路径:" << qmlPath;
    }

    // 检查存在性
    if (!QFile::exists(qmlPath)) {
        qDebug() << "QML文件不存在:" << qmlPath;
    }

    qquickWidget->setSource(QUrl::fromLocalFile(qmlPath));
    qquickWidget->setResizeMode(QQuickWidget::SizeRootObjectToView);

    // 添加 QML Dock
    QDockWidget *dockWidget = new QDockWidget("QML Dock", &mainWindow);
    dockWidget->setWidget(qquickWidget);
    dockWidget->setAllowedAreas(Qt::AllDockWidgetAreas);
    mainWindow.addDockWidget(Qt::RightDockWidgetArea, dockWidget);

    // 工具栏
    QToolBar *toolBar = mainWindow.addToolBar("控制工具栏");
    QAction *refreshAction = new QAction("🔄", &mainWindow);
    refreshAction->setToolTip("重新加载QML文件");
    toolBar->addAction(refreshAction);

    // 文件监视器
    QFileSystemWatcher *fileWatcher = new QFileSystemWatcher(&mainWindow);

    auto reloadQML = [&](QString targetPath = QString()) {
        QString newQmlPath = qmlPath;

        // 如果是配置文件变动，重新加载配置
        if (!targetPath.isEmpty() && targetPath.endsWith("qml_config.json")) {
            QString updated = loadQmlPathFromJson(jsonPath);
            if (!updated.isEmpty() && updated != qmlPath) {
                qmlPath = updated;
                qDebug() << "\n\n\n\n检测到配置变化，新QML路径:" << qmlPath;
            }
        }

        qDebug() << "开始重新加载QML文件:" << qmlPath;
        qquickWidget->engine()->clearComponentCache();
        qquickWidget->setSource(QUrl());
        qquickWidget->setSource(QUrl::fromLocalFile(qmlPath));

        if (qquickWidget->status() == QQuickWidget::Error)
            qDebug() << "QML加载错误:" << qquickWidget->errors();
        else
            qDebug() << "QML文件重新加载成功 -" << QDateTime::currentDateTime().toString("hh:mm:ss");
    };

    QObject::connect(refreshAction, &QAction::triggered, [&]() { reloadQML(); });

    // 2️⃣ 添加监视：qml_config.json + qmlPath 所在目录
    QString qmlDirPath = QFileInfo(qmlPath).absolutePath();
    QStringList qmlFiles = listAllQmlFiles(qmlDirPath);
    qmlFiles.append(jsonPath); // 也监视配置文件本身
    fileWatcher->addPaths(qmlFiles);

    qDebug() << "监视的QML文件数:" << qmlFiles.size();

    // 3️⃣ 当文件发生变化时，延迟重载
    QObject::connect(fileWatcher, &QFileSystemWatcher::fileChanged,
                     [&](const QString &changedPath) {
        qDebug() << "\n\n\n\n检测到文件变化:" << changedPath;

        // 文件有时会被IDE暂时删除再创建，延迟重新添加
        QTimer::singleShot(800, [&, changedPath]() {
            if (QFile::exists(changedPath) && !fileWatcher->files().contains(changedPath)) {
                fileWatcher->addPath(changedPath);
                qDebug() << "重新添加文件监视:" << changedPath;
            }
        });

        // 延迟执行reload，保证写入完成
        QTimer::singleShot(150, [&, changedPath]() { reloadQML(changedPath); });
    });

    mainWindow.show();
    return app.exec();
}