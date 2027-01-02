#ifndef AICHATASSISTANT_H
#define AICHATASSISTANT_H

#include "mostQtHeaders.h"
#include "configmanager.h"
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QJsonArray>
#include <QJsonObject>
#include <QMap>
#include "chatdelegate.h"
#include "latexoutputfilter.h"
#include "llm/llm_stream.hpp"

class QEditor;

class AIChatAssistant : public QWidget
{
    Q_OBJECT
public:
    explicit AIChatAssistant(QWidget *parent = nullptr);
    ~AIChatAssistant() override;

    void setQueryText(const QString &text);
    void clearConversation();
    void executeQuery();

    static QString streamDeltaText(const std::string &eventData);
    static QString toolCallText(const QString &name, const QString &arguments, const QString &result);
    static void setStreamedAnswer(QJsonArray &messages, const QString &answer);
    static void removeStoppedTurn(QJsonArray &messages, const QString &stopNote);
    static QJsonObject fromAnthropicContent(const QJsonArray &content);
    static QJsonArray openAIMessages(const QJsonArray &messages);
    static QJsonArray anthropicMessages(const QJsonArray &messages);
    static QString compileReport(const QList<LatexLogEntry> &entries, const QString &baseDir, bool logUpdated);

    // tool functions working on a given editor, arg is the JSON argument object of the tool call
    static QString tfGetText(QEditor *ed, const QString &arg);
    static QString tfReplaceText(QEditor *ed, const QString &arg);
    static QString tfReplaceRange(QEditor *ed, const QString &arg);
    static QString tfInsert(QEditor *ed, const QString &arg);
    static QString tfUndo(QEditor *ed, const QString &arg);
signals:
    void insertText(QString text);
    void executeMacro(QString script);

private slots:
    void slotSend(bool fromToolCall=false);
    void slotInsert();
    void slotAddFavourite();
    void slotManageFavourites();
    void slotCopyText();
    void slotOptions();
    void slotSearch();
    void slotUpdateResults();
    void slotAnimateWorking();
    void slotCheckCompile();
    void onRequestError(QNetworkReply::NetworkError code);
    void onRequestCompleted(QNetworkReply *nreply);
    void onTreeViewClicked(const QModelIndex &index);
    void insertTextClicked(const QModelIndex &index);
    void slotShowContextMenu(const QPoint &pos);

protected:
    bool eventFilter(QObject *obj, QEvent *event) override;

    QTreeView *treeView;
    QToolButton *m_btSend;
    QAction *m_actSend;
    QToolButton *m_btInsert;
    QAction *m_actInsert;
    QToolButton *m_btOptions;
    QAction *m_actOptions;
    QTextEdit *leEntry;
    QLineEdit *m_leSearch;
    QToolButton *m_btSearch;
    QAction *m_actSearch;
    QListView *chatView;
    QStandardItemModel *chatmodel;
    QSplitter *hlBrowser;
    QAction *m_actShow;
    QAction *m_actManageFavourites;
    QMenu *m_newChatMenu;

    QString m_response;
    QMap<int,QJsonObject> m_streamToolCalls; // tool calls assembled from streamed deltas
    QMap<int,QJsonObject> m_streamContent; // content blocks assembled from streamed deltas (anthropic format)
    QString m_conversationFileName;

    QJsonArray ja_messages;

    QTimer *m_timer = nullptr;
    llm::SseParser m_sse; // carries partial SSE lines/events between reads

    QTimer *m_workingTimer = nullptr; // active while a query is being processed
    int m_workingFrame = 0;

    QList<QJsonObject> m_pendingToolCalls; // tool calls of the last answer which are not yet executed
    QTimer *m_compileTimer = nullptr; // active while a tool call waits for the compilation to finish
    QJsonObject m_compileToolCall;
    QDateTime m_logTimeBeforeCompile;

    ConfigManager *config;

    QNetworkAccessManager *networkManager;
    QNetworkReply *m_reply = nullptr;
    void generateNewConversationName();
    void writeToFile(QString filename, QString content);
    QString makeJsonDoc() const;
    void updateConversationForChatview();
    void setWorking(bool working);
    QString workingText() const;
    void abortRequest();
    void deleteStreamTimer();
    void resetSendButton();
    void updateStreamedConversation(const QByteArray &data, bool endOfStream);
    QJsonArray makeFunctionsJsonArray(bool opanAIFormat=true) const;
    void handleToolCall(QJsonObject jo);
    void processPendingToolCalls();
    void addToolResultMessage(const QJsonObject &toolCall, const QString &result);
    void collectStreamToolCalls(const std::string &eventData);
    QJsonArray streamedContent() const;

    void addMessage (const QString &text, Sender sender);
    void insertTextAtCursor(const QString &text);

    QString tfGetFilename(const QString arg=QString()) const;
    QString tfGetListFiles(const QString arg=QString()) const;
    QString tfGetSelection(const QString arg=QString()) const;
    QString tfRunMacro(const QString arg) const; //TODO ?
    QString tfGetLog(const QString arg=QString()) const;
    QString tfSetCursor(const QString arg) const;
    QString tfSetSelection(const QString arg) const;
    QString tfGetCursorPosition(const QString arg=QString()) const;
    QString tfGetLineLength(const QString arg) const;
    QString tfGetNumberLines(const QString arg) const;
    QString tfFindText(const QString arg,bool regExp=false) const;
    QString tfReplaceSelectedText(const QString arg) const;

    QString tfCompileFile(const QString arg=QString());

    static QMap<QString,int> retrieveToolArguments(const QString &parameter);
    static QMap<QString,QString> retrieveToolArgumentsString(const QString &parameter);

    struct ToolFunction
    {
        QString name;
        QString description;
        QString parameter;
        std::function<QString(const QString)> func;
    };
    QList<ToolFunction> m_toolFunctions;
    /*!
     * \brief register functions as tools for AI provider
     */
    void registerToolFunctions();

    // handle favourite queries
    struct FavouriteQuery
    {
        QString title;
        QString query;
    };
    QList<FavouriteQuery> m_favouriteQueries;

    void loadFavourites();
    void storeFavourites();
    void updateFavouriteMenu();
};

#endif // AICHATASSISTANT_H
