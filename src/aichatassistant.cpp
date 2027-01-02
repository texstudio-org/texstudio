#include "aichatassistant.h"
#include <QNetworkReply>
#include <QNetworkProxyFactory>
#include <QJsonDocument>
#include <QJsonArray>
#include "aiquerystoragemodel.h"
#include <QShortcut>
#include "texstudio.h"

extern Texstudio *txsInstance;

AIChatAssistant::AIChatAssistant(QWidget *parent)
    : QWidget{parent}
{
    config=dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());

    m_btSearch=new QToolButton();
    m_actSearch=new QAction(this);
    m_actSearch->setIcon(getRealIcon("edit-find"));
    m_actSearch->setToolTip(tr("Search in previous conversations"));
    connect(m_actSearch,&QAction::triggered,this,&AIChatAssistant::slotSearch);
    m_btSearch->setDefaultAction(m_actSearch);
    m_leSearch=new QLineEdit();
    m_leSearch->setPlaceholderText(tr("Search in conversations"));
    auto *hlayoutSearch=new QHBoxLayout();
    hlayoutSearch->addWidget(m_leSearch);
    hlayoutSearch->addWidget(m_btSearch);

    AIQueryStorageModel *model=new AIQueryStorageModel(this);
    QString path=config->configBaseDir;
    if(!path.endsWith(QDir::separator())) path+=QDir::separator();
    path+=QString("ai_conversation");
    model->setStoragePath(path);
    treeView=new QTreeView();
    treeView->setModel(model);
    connect(treeView, &QTreeView::clicked, this, &AIChatAssistant::onTreeViewClicked);

    auto *vtreeLayout=new QVBoxLayout();
    vtreeLayout->addLayout(hlayoutSearch);
    vtreeLayout->addWidget(treeView);
    QWidget *wdgtTree=new QWidget();
    wdgtTree->setLayout(vtreeLayout);

    chatView = new QListView(this);
    chatmodel = new QStandardItemModel(this);

    ChatDelegate *delegate = new ChatDelegate();
    connect(delegate,&ChatDelegate::insertTextClicked,this,&AIChatAssistant::insertTextClicked);
    chatView->setItemDelegate(delegate);
    chatView->setModel(chatmodel);
    chatView->setVerticalScrollMode(QAbstractItemView::ScrollPerPixel);
    chatView->setSelectionMode(QAbstractItemView::NoSelection);
    chatView->setSpacing(2);
    chatView->setHorizontalScrollBarPolicy(Qt::ScrollBarAsNeeded);
    chatView->setContextMenuPolicy(Qt::CustomContextMenu);
    QShortcut *shortcutInsert = new QShortcut(QKeySequence::Copy, chatView);
    connect(shortcutInsert,&QShortcut::activated,this,&AIChatAssistant::slotCopyText);
    connect(chatView,&QListView::customContextMenuRequested,this,&AIChatAssistant::slotShowContextMenu);

    hlBrowser=new QSplitter();
    hlBrowser->addWidget(wdgtTree);
    hlBrowser->addWidget(chatView);

    wdgtTree->hide();

    // Set the stretch factors (30:70 ratio)
    // NaN may have been stored in the settings by older versions
    int ratio=qIsNaN(config->ai_splitter) ? 30 : qRound(config->ai_splitter*100);
    hlBrowser->setStretchFactor(0, ratio);  // 30% for wdgtTree
    hlBrowser->setStretchFactor(1, 100-ratio);  // 70% for chatView

    leEntry=new QTextEdit();
    leEntry->setPlaceholderText(tr("Enter your query here"));
    QAction *actAccept=new QAction(leEntry);
    connect(actAccept, &QAction::triggered,this,&AIChatAssistant::slotSend);
    actAccept->setShortcut(QKeySequence(Qt::CTRL + Qt::Key_Return));
    actAccept->setShortcutContext(Qt::WidgetWithChildrenShortcut);
    leEntry->installEventFilter(this);
    leEntry->addAction(actAccept);
    m_actSend=new QAction(this);
    m_actSend->setIcon(getRealIcon("document-send"));
    m_actSend->setToolTip(tr("Send Query to AI provider (ctrl+enter)"));
    connect(m_actSend,&QAction::triggered,this,&AIChatAssistant::slotSend);
    m_btSend=new QToolButton();
    m_btSend->setDefaultAction(m_actSend);

    m_actInsert=new QAction(this);
    m_actInsert->setIcon(getRealIcon("download"));
    m_actInsert->setToolTip(tr("Insert response"));
    connect(m_actInsert,&QAction::triggered,this,&AIChatAssistant::slotInsert);
    m_btInsert=new QToolButton();
    m_btInsert->setDefaultAction(m_actInsert);
    auto *actFavorite=new QAction(this);
    actFavorite->setIcon(getRealIcon("bookmark-new"));
    actFavorite->setToolTip(tr("Add favourite query"));
    connect(actFavorite,&QAction::triggered,this,&AIChatAssistant::slotAddFavourite);
    auto *btFavorite=new QToolButton();
    btFavorite->setDefaultAction(actFavorite);
    m_actOptions=new QAction(this);
    m_actOptions->setIcon(getRealIcon("configure"));
    m_actOptions->setToolTip(tr("Options"));
    connect(m_actOptions,&QAction::triggered,this,&AIChatAssistant::slotOptions);
    m_btOptions=new QToolButton();
    m_btOptions->setDefaultAction(m_actOptions);

    auto *hlayout=new QHBoxLayout();
    hlayout->addWidget(leEntry);
    auto *vl=new QVBoxLayout();
    vl->addWidget(m_btSend,0,Qt::AlignTop);
    vl->addWidget(m_btInsert,0,Qt::AlignTop);
    vl->addWidget(btFavorite,0,Qt::AlignTop);
    auto *vspacer=new QSpacerItem(20,40,QSizePolicy::Minimum,QSizePolicy::Expanding);
    vl->addSpacerItem(vspacer);
    vl->addWidget(m_btOptions,0,Qt::AlignBottom);
    hlayout->addLayout(vl);
    auto *wdgt=new QWidget();
    wdgt->setLayout(hlayout);

    m_newChatMenu=new QMenu();
    m_actShow=new QAction(tr("&Show/Hide previous conversations"),this);
    connect(m_actShow,&QAction::triggered,[=](){
        wdgtTree->setVisible(!wdgtTree->isVisible());
    });
    m_newChatMenu->addAction(m_actShow);
    m_actManageFavourites=new QAction(tr("Manage favourites"),this);
    connect(m_actManageFavourites,&QAction::triggered,this,&AIChatAssistant::slotManageFavourites);
    m_newChatMenu->addAction(m_actManageFavourites);
    m_newChatMenu->addSeparator();

    auto *actNewChat=new QAction(this);
    actNewChat->setIcon(getRealIcon("document-new"));
    actNewChat->setToolTip(tr("Start a new conversation"));
    connect(actNewChat,&QAction::triggered,this,&AIChatAssistant::clearConversation);
    auto *btNewChat=new QToolButton();
    btNewChat->setDefaultAction(actNewChat);
    btNewChat->setPopupMode(QToolButton::MenuButtonPopup);
    btNewChat->setMenu(m_newChatMenu);
    auto *topLayout=new QHBoxLayout();
    topLayout->setContentsMargins(0,0,0,3);
    topLayout->addWidget(btNewChat,0,Qt::AlignLeft);
    topLayout->addStretch();
    auto *topWidget=new QWidget();
    topWidget->setLayout(topLayout);

    auto *splt=new QSplitter();
    splt->setOrientation(Qt::Vertical);
    splt->addWidget(hlBrowser);
    splt->addWidget(wdgt);

    auto *ly=new QVBoxLayout();
    ly->setSpacing(0);
    ly->addWidget(topWidget);
    ly->addWidget(splt);
    setLayout(ly);
    setWindowTitle(tr("AI chat assistant"));
    leEntry->setFocus();

    resize(config->ai_width,config->ai_height);

    networkManager = new QNetworkAccessManager(this);

    m_workingTimer=new QTimer(this);
    m_workingTimer->setInterval(400);
    connect(m_workingTimer,&QTimer::timeout,this,&AIChatAssistant::slotAnimateWorking);

    m_compileTimer=new QTimer(this);
    m_compileTimer->setInterval(200);
    connect(m_compileTimer,&QTimer::timeout,this,&AIChatAssistant::slotCheckCompile);

    // register AI tool functions
    registerToolFunctions();

    // load favourites
    loadFavourites();
}

AIChatAssistant::~AIChatAssistant()
{
    // store favourites
    storeFavourites();

    config->ai_width=width();
    config->ai_height=height();
    QList<int> sizes=hlBrowser->sizes();
    if(sizes[0]+sizes[1]>0) // both are 0 if the splitter was never laid out
        config->ai_splitter=sizes[0]/(double)(sizes[0]+sizes[1]);
    if (networkManager) {
        networkManager->deleteLater();
        networkManager=nullptr;
    }
    delete m_newChatMenu;
}
/*!
 * \brief preset query text
 * This comes typically from a macro
 * \param text
 */
void AIChatAssistant::setQueryText(const QString &text)
{
    leEntry->setText(text);
}
/*!
 * \brief start a new conversation
 */
void AIChatAssistant::clearConversation()
{
    abortRequest();
    ja_messages=QJsonArray();
    // clear result widget
    chatmodel->clear();
    // clear textedit
    leEntry->clear();
    // append new filename to list of conversations
    generateNewConversationName();
}
/*!
 * \brief execute query from outer level
 * This is used when macros are involved
 */
void AIChatAssistant::executeQuery()
{
    slotSend();
}
/*!
 * \brief send question to ai provider
 */
void AIChatAssistant::slotSend(bool fromToolCall)
{
    // start new conversation if not yet set
    if(m_conversationFileName.isEmpty()){
        generateNewConversationName();
    }
    if(config->ai_provider==0){
        //disabled
        // TODO
        qDebug()<<"AI provider disabled. Please activate in options.";
        if(fromToolCall){
            // disabled while a tool call was pending, nothing will follow
            setWorking(false);
            resetSendButton();
        }
        return;
    }
    if(m_reply || m_compileTimer->isActive()){
        // if reply or a compilation is awaited, stop waiting
        if(m_compileTimer->isActive()){
            addToolResultMessage(m_compileToolCall,"operation:cancelled. The user stopped waiting for the compilation.");
            // the other calls of the same answer need a result as well
            for(const QJsonObject &toolCall:std::as_const(m_pendingToolCalls)){
                addToolResultMessage(toolCall,"operation:cancelled. The user stopped the query.");
            }
        }
        abortRequest();
        removeStoppedTurn(ja_messages,tr("Query stopped."));
        updateConversationForChatview();
        return;
    }
    QString question=leEntry->toPlainText();
    // a tool call needs to be answered even if the entry has been cleared meanwhile
    if(question.isEmpty() && !fromToolCall){
        return;
    }
    if(!networkManager){
        networkManager = new QNetworkAccessManager();
        if(!networkManager) return;
    }
    // clear previous response
    m_response.clear();
    m_streamToolCalls.clear();
    m_streamContent.clear();
    // add question to treeWidget
    // TODO !

    QString url;
    switch(config->ai_provider){
        case 1: url="https://api.mistral.ai/v1/chat/completions";
            break;
        case 2: url="https://api.openai.com/v1/chat/completions";
            break;
        case 3: url=config->ai_apiurl;
            break;
        case 4: url="https://api.anthropic.com/v1/messages";
            break;
        case 5: url="https://openrouter.ai/api/v1/chat/completions";
            break;
        default:
            url="https://api.mistral.ai/v1/chat/completions";
    }

    QJsonObject dd;
    dd["model"]=config->ai_preferredModel;

    if(url.endsWith("/v1/messages")){
        // anthropic compatible API, max_tokens is required
        dd["max_tokens"]=config->ai_maxTokens;
    }

    if(config->ai_provider==1){
        // check if temperature is valid
        bool ok;
        float t=config->ai_temperature.toFloat(&ok);
        if(ok && t>0 && t<=2){
            dd["temperature"]=config->ai_temperature;
        }
    }
    if(config->ai_provider==2){
        // work-around for openai
        bool ok;
        float val=config->ai_temperature.toFloat(&ok);
        if(ok && val>=0 && val<=2){
            dd["temperature"]=val;
        }
    }
    if(config->ai_streamResults){
        dd["stream"] = true;
        m_sse.reset();
        m_timer=new QTimer();
        m_timer->setInterval(100);
        connect(m_timer,&QTimer::timeout,this,&AIChatAssistant::slotUpdateResults);
    }
    if(config->ai_useFunctions){
        // advertise available tool calls
        bool useOpenAIFormat=!url.endsWith("/v1/messages");
        QJsonArray ja_functions=makeFunctionsJsonArray(useOpenAIFormat);
        dd["tools"]=ja_functions;
    }
    const bool useAnthropicFormat=url.endsWith("/v1/messages");
    if(ja_messages.isEmpty() and !config->ai_systemPrompt.isEmpty()){
        // add system prompt to conversation, only as first message
        QJsonObject ja_message;
        ja_message["role"]="system";
        QString msg=config->ai_systemPrompt;
        msg.replace("%txsSelectedText%",tfGetSelection());
        ja_message["content"]=msg;
        ja_messages.append(ja_message);
    }
    if(!fromToolCall){
        // add message from user to conversation
        // skip when called from tool call
        QJsonObject ja_message;
        ja_message["role"]="user";
        // prepend selected text to question
        ja_message["content"]=question;

        // for now single questions only
        //ja_messages=QJsonArray();
        ja_messages.append(ja_message);
    }

    if(useAnthropicFormat){
        // the system prompt is not part of the messages, but needs to be sent with each request
        const QJsonObject jo_first=ja_messages.first().toObject();
        if(jo_first["role"].toString()=="system"){
            dd["system"]=jo_first["content"];
        }
        dd["messages"]=anthropicMessages(ja_messages);
    }else{
        dd["messages"]=openAIMessages(ja_messages);
    }

    QJsonDocument jsonDoc(dd);
    QString data=jsonDoc.toJson();
    if(useAnthropicFormat){
        // anthropic compatible API
        QNetworkRequest request = QNetworkRequest(QUrl(url));
        request.setRawHeader("User-Agent", "TeXstudio Chat Assistant");
        request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
        request.setRawHeader("Accept", "application/json");
        request.setRawHeader("x-api-key", QString("%1").arg(config->ai_apikey).toUtf8());
        request.setRawHeader("anthropic-version", "2023-06-01");
        m_reply = networkManager->post(request,data.toUtf8());
    }else{
        // openAI compatible API
        QNetworkRequest request = QNetworkRequest(QUrl(url));
        request.setRawHeader("User-Agent", "TeXstudio Chat Assistant");
        request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
        request.setRawHeader("Accept", "application/json");
        request.setRawHeader("Authorization", QString("Bearer %1").arg(config->ai_apikey).toUtf8());
        m_reply = networkManager->post(request,data.toUtf8());
    }
    QNetworkReply *reply=m_reply;
    connect(reply, &QNetworkReply::finished, this, [this,reply](){ onRequestCompleted(reply); });
#if QT_VERSION_MAJOR<6
    connect(m_reply, SIGNAL(error(QNetworkReply::NetworkError)), this, SLOT(onRequestError(QNetworkReply::NetworkError)));
#else
    connect(m_reply, &QNetworkReply::errorOccurred, this, &AIChatAssistant::onRequestError);
#endif
    // use btSend as stop button
    m_actSend->setToolTip(tr("Stop current query !"));
    m_actSend->setIcon(getRealIcon("stop"));
    if(m_timer){
        m_timer->start();
    }
    // show query and busy indicator right away
    setWorking(true);
    updateConversationForChatview();
}
/*!
 * \brief insert response
 * Cut response to meanigful part and insert it to the editor
 */
void AIChatAssistant::slotInsert()
{
    if(m_response.isEmpty()) return;
    insertTextAtCursor(m_response);
}
/*!
 * \brief add current query as "favourite" for easy reuse
 */
void AIChatAssistant::slotAddFavourite()
{
    QString question=leEntry->toPlainText();
    if(question.isEmpty()){
        return;
    }
    // ask for a name for the favourite
    bool ok;
    QString name = QInputDialog::getText(this, tr("Add favourite query"),
                                         tr("Name for favourite query:"), QLineEdit::Normal,
                                         question.left(20), &ok);
    if (ok && !name.isEmpty()) {
        FavouriteQuery fq;
        fq.title=name;
        fq.query=question;
        m_favouriteQueries.append(fq);
        updateFavouriteMenu();
    }
}

void AIChatAssistant::slotManageFavourites()
{
    QDialog dlg(this);
    dlg.setWindowTitle(tr("Manage favourites"));

    auto *table=new QTableWidget(&dlg);
    table->setColumnCount(1);
    table->setHorizontalHeaderLabels({tr("Title")});
    table->setSelectionBehavior(QAbstractItemView::SelectRows);
    table->setSelectionMode(QAbstractItemView::SingleSelection);
    table->setAlternatingRowColors(true);
    table->horizontalHeader()->setStretchLastSection(true);

    auto *queryEdit=new QTextEdit(&dlg);
    queryEdit->setPlaceholderText(tr("Query"));
    queryEdit->setEnabled(false);

    QList<QString> queries;
    queries.reserve(m_favouriteQueries.size());

    table->setRowCount(m_favouriteQueries.size());
    for(int row=0;row<m_favouriteQueries.size();++row){
        table->setItem(row,0,new QTableWidgetItem(m_favouriteQueries.at(row).title));
        queries.append(m_favouriteQueries.at(row).query);
    }

    auto *moveUp=new QPushButton(tr("Move up"),&dlg);
    auto *moveDown=new QPushButton(tr("Move down"),&dlg);
    auto *remove=new QPushButton(tr("Remove"),&dlg);
    auto *controls=new QHBoxLayout();
    controls->addWidget(moveUp);
    controls->addWidget(moveDown);
    controls->addWidget(remove);
    controls->addStretch();

    auto moveRow=[table,&queries](int offset){
        const int row=table->currentRow();
        const int target=row+offset;
        if(row<0 || target<0 || target>=table->rowCount()){
            return;
        }
        queries.swapItemsAt(row,target);
        QTableWidgetItem *item=table->takeItem(row,0);
        table->setItem(row,0,table->takeItem(target,0));
        table->setItem(target,0,item);
        table->selectRow(target);
    };
    connect(moveUp,&QPushButton::clicked,[moveRow](){ moveRow(-1); });
    connect(moveDown,&QPushButton::clicked,[moveRow](){ moveRow(1); });
    connect(remove,&QPushButton::clicked,[table,&queries,queryEdit](){
        const int row=table->currentRow();
        if(row>=0){
            queries.removeAt(row);
            table->removeRow(row);
            if(table->rowCount()==0){
                queryEdit->clear();
                queryEdit->setEnabled(false);
            }
        }
    });

    connect(table,&QTableWidget::currentCellChanged,
            [table,queryEdit,&queries](int currentRow,int, int, int){
        if(currentRow<0 || currentRow>=queries.size()){
            queryEdit->clear();
            queryEdit->setEnabled(false);
            return;
        }
        QSignalBlocker blocker(queryEdit);
        queryEdit->setEnabled(true);
        queryEdit->setPlainText(queries.at(currentRow));
    });
    connect(queryEdit,&QTextEdit::textChanged,[table,queryEdit,&queries](){
        const int row=table->currentRow();
        if(row>=0 && row<queries.size()){
            queries[row]=queryEdit->toPlainText();
        }
    });

    auto *buttonBox=new QDialogButtonBox(QDialogButtonBox::Ok|QDialogButtonBox::Cancel,&dlg);
    connect(buttonBox,&QDialogButtonBox::accepted,[this,&dlg,table,&queries](){
        QList<FavouriteQuery> favourites;
        for(int row=0;row<table->rowCount();++row){
            const QString title=table->item(row,0)->text().trimmed();
            const QString query=queries.at(row);
            if(title.isEmpty() || query.isEmpty()){
                QMessageBox::warning(&dlg,tr("Invalid favourite"),
                                     tr("Favourite titles and queries must not be empty."));
                return;
            }
            favourites.append({title,query});
        }
        m_favouriteQueries=favourites;
        updateFavouriteMenu();
        dlg.accept();
    });
    connect(buttonBox,&QDialogButtonBox::rejected,&dlg,&QDialog::reject);

    auto *splitter=new QSplitter(Qt::Horizontal,&dlg);
    splitter->addWidget(table);
    splitter->addWidget(queryEdit);
    splitter->setStretchFactor(0,1);
    splitter->setStretchFactor(1,2);

    auto *layout=new QVBoxLayout(&dlg);
    layout->addWidget(splitter);
    layout->addLayout(controls);
    layout->addWidget(buttonBox);
    dlg.resize(600,350);
    if(table->rowCount()>0){
        table->selectRow(0);
    }
    dlg.exec();
}

void AIChatAssistant::slotCopyText()
{
    // find index with selection
    QModelIndex index;
    for(int row=0;row<chatmodel->rowCount();++row){
        QModelIndex idx=chatmodel->index(row,0);
        if(idx.data(Qt::UserRole+1).toInt()>-1 && idx.data(Qt::UserRole+2).toInt()>-1){
            index=idx;
            break;
        }
    }
    if(index.isValid()){
        const QString text=index.data(Qt::DisplayRole).toString();
        int pos1=index.data(Qt::UserRole+1).toInt();
        int pos2=index.data(Qt::UserRole+2).toInt();
        if(pos1>-1 && pos2>0){
            QTextDocument doc;
            doc.setMarkdown(text);
            QTextCursor cursor(&doc);
            cursor.setPosition(pos1);
            cursor.setPosition(pos2,QTextCursor::KeepAnchor);
            QString txt=cursor.selectedText();
            txt.replace(QChar::ParagraphSeparator,"\n");
            QApplication::clipboard()->setText(txt);
        }
    }
}
/*!
 * \brief show a dialog
 * Ask for textedit with systemprompt
 * Slider with temperature
 */
void AIChatAssistant::slotOptions()
{
    QDialog dlg;
    auto *ly=new QVBoxLayout();
    auto *leSystemPrompt=new QTextEdit();
    if(!ja_messages.isEmpty()){
        leSystemPrompt->setEnabled(false);
        if(ja_messages.first()["role"]=="system")
            leSystemPrompt->setText(ja_messages.first()["content"].toString());
        leSystemPrompt->setToolTip(tr("System prompt can't be altered mid-conversation"));
    }else{
        leSystemPrompt->setText(config->ai_systemPrompt);
        if(config->ai_systemPrompt.isEmpty()){
            leSystemPrompt->setPlaceholderText(tr("System prompt"));
        }
    }
    ly->addWidget(leSystemPrompt);
    auto *leTemp=new QLineEdit();
    leTemp->setText(config->ai_temperature);
    // use validator which allow 0.0 to 1.0/2.0
    float maxTemp=1.0;
    QRegularExpression rx("0\\.[0-9]*|1");
    if(config->ai_provider==2){
        maxTemp=2.0;
        rx.setPattern("[01]\\.[0-9]*|2");
    }
    if(config->ai_provider==3){
        leTemp->setEnabled(false);
        leTemp->setText(tr("-"));
        leTemp->setToolTip(tr("Temperature not supported for local models"));
    }else{
        auto *validator=new QRegularExpressionValidator(rx);
        leTemp->setValidator(validator);
        leTemp->setToolTip(tr("Values between 0 and %1").arg(maxTemp));
    }
    // add label in front of slider
    auto *lblTemp=new QLabel(tr("Temperature"));
    auto *hl=new QHBoxLayout();
    hl->addWidget(lblTemp);
    hl->addWidget(leTemp);
    ly->addLayout(hl);
    auto *sbMaxTokens=new QSpinBox();
    sbMaxTokens->setRange(1,10000000);
    sbMaxTokens->setValue(config->ai_maxTokens);
    auto *lblMaxTokens=new QLabel(tr("Max tokens"));
    auto *hlMaxTokens=new QHBoxLayout();
    hlMaxTokens->addWidget(lblMaxTokens);
    hlMaxTokens->addWidget(sbMaxTokens);
    ly->addLayout(hlMaxTokens);
    auto *cbStream=new QCheckBox(tr("Stream results"));
    cbStream->setChecked(config->ai_streamResults);
    ly->addWidget(cbStream);

    auto *buttonBox = new QDialogButtonBox(QDialogButtonBox::Ok
                                     | QDialogButtonBox::Cancel);

    connect(buttonBox, &QDialogButtonBox::accepted,[&](){
        if(ja_messages.isEmpty())
            config->ai_systemPrompt=leSystemPrompt->toPlainText();
        if(config->ai_provider!=3)
            config->ai_temperature=leTemp->text();
        config->ai_maxTokens=sbMaxTokens->value();
        config->ai_streamResults=cbStream->isChecked();
        dlg.close();
    });
    connect(buttonBox, &QDialogButtonBox::rejected, [&](){
        dlg.close();
    });
    ly->addWidget(buttonBox);
    dlg.setLayout(ly);
    dlg.exec();
}
/*!
 * \brief filter old conversations
 */
void AIChatAssistant::slotSearch()
{
    QString text=m_leSearch->text();
    AIQueryStorageModel *model=dynamic_cast<AIQueryStorageModel *>(treeView->model());
    model->setFilter(text);
}
/*!
 * \brief read stream results from ai provider
 */
 void AIChatAssistant::slotUpdateResults()
{
     if (!m_reply || m_reply->error() != QNetworkReply::NoError) return;
     QByteArray data=m_reply->readAll();
     if(!data.isEmpty()){
         updateStreamedConversation(data,false);
     }
}
/*!
 * \brief handle communication error with ai provider
 */
void AIChatAssistant::onRequestError(QNetworkReply::NetworkError code)
{
    qDebug()<<"Error:"<<code;
    if(m_reply){
        qDebug()<<m_reply->errorString();

        setWorking(false);
        // present error in textBrowser
        addMessage(QString("Error: "+m_reply->errorString()),Sender::Error);

        resetSendButton();
        m_reply->deleteLater();
    }
    m_reply=nullptr;
    deleteStreamTimer();
}
/*!
 * \brief stop a running request without any further processing of its reply
 */
void AIChatAssistant::abortRequest()
{
    deleteStreamTimer();
    if(m_reply){
        m_reply->disconnect(this); // abort() emits signals synchronously
        m_reply->abort();
        m_reply->deleteLater();
        m_reply=nullptr;
    }
    m_compileTimer->stop(); // the compilation itself keeps running
    m_pendingToolCalls.clear();
    setWorking(false);
    resetSendButton();
}

void AIChatAssistant::deleteStreamTimer()
{
    if(m_timer){
        m_timer->stop();
        delete m_timer;
        m_timer=nullptr;
    }
}

void AIChatAssistant::resetSendButton()
{
    m_actSend->setToolTip(tr("Send Query to AI provider"));
    m_actSend->setIcon(getRealIcon("document-send"));
}
/*!
 * \brief show/hide the animated "is working" item at the end of the chat view
 */
void AIChatAssistant::setWorking(bool working)
{
    if(working){
        if(!m_workingTimer->isActive()){
            m_workingFrame=0;
            m_workingTimer->start();
        }
        return;
    }
    m_workingTimer->stop();
    for(int row=chatmodel->rowCount()-1;row>=0;--row){
        if(chatmodel->item(row)->data(Qt::UserRole).toInt()==static_cast<int>(Sender::Working)){
            chatmodel->removeRow(row);
        }
    }
}

QString AIChatAssistant::workingText() const
{
    QStringList dots{"○","○","○"};
    dots[m_workingFrame%dots.size()]="●";
    return dots.join(' ');
}

void AIChatAssistant::slotAnimateWorking()
{
    ++m_workingFrame;
    QStandardItem *item=chatmodel->item(chatmodel->rowCount()-1);
    if(item && item->data(Qt::UserRole).toInt()==static_cast<int>(Sender::Working)){
        item->setText(workingText());
    }
}
/*!
 * \brief handle received data from AI provider
 */
void AIChatAssistant::onRequestCompleted(QNetworkReply *nreply)
{
    deleteStreamTimer();
    if (!nreply || nreply->error() != QNetworkReply::NoError) return;
    QByteArray data=nreply->readAll();
    const bool isStream=nreply->header(QNetworkRequest::ContentTypeHeader).toString().startsWith("text/event-stream");
    if(isStream){
        // data may be empty as slotUpdateResults has already read everything, still the stream needs to be finished
        updateStreamedConversation(data,true);
        if(!m_streamToolCalls.isEmpty() && config->ai_useFunctions){
            QJsonArray ja_toolCalls;
            for(const QJsonObject &tc:std::as_const(m_streamToolCalls)){
                ja_toolCalls.append(tc);
            }
            nreply->deleteLater();
            m_reply=nullptr;
            QJsonObject jo_message;
            if(!m_response.isEmpty()){
                // text before the tool call was already added while streaming, it belongs to the same message
                ja_messages.removeLast();
                jo_message["content"]=m_response;
            }
            jo_message["tool_calls"]=ja_toolCalls;
            if(!m_streamContent.isEmpty()){
                jo_message["anthropic_content"]=streamedContent();
            }
            m_streamToolCalls.clear();
            handleToolCall(jo_message);
            return;
        }
    }else{
        QJsonDocument doc=QJsonDocument::fromJson(data);
        QJsonObject obj=doc.object();
        QJsonArray arr=obj["choices"].toArray();
        if(arr.size()>0){
            QJsonObject ja_choice=arr[0].toObject();
            if(ja_choice["finish_reason"].toString().startsWith("tool") && config->ai_useFunctions){
                // tool call, handle instead of inserting
                // completely ignored when disabled
                nreply->deleteLater();
                m_reply=nullptr;
                handleToolCall(ja_choice["message"].toObject());
                return;
            }else{
                QJsonObject ja_message=ja_choice["message"].toObject();
                ja_messages.append(ja_message); // update conversation
                m_response=ja_message["content"].toString();
                updateConversationForChatview();
                // check if macro, then execute instead of insert
                if(m_response.contains("```javascript")||m_response.contains("```bash")){ // mistral ai sometimes declares txs macros as bash
                    m_actInsert->setToolTip(tr("Execute as macro"));
                }else{
                    m_actInsert->setToolTip(tr("Insert into text"));
                }
            }
        }else{
            // try anthropic api format
            if(obj.contains("type")&&obj["type"].toString()=="message"){
                if(obj["stop_reason"].toString()=="max_tokens" || obj["stop_reason"].toString()=="refusal"){
                    //request was aborted, show error
                    nreply->deleteLater();
                    m_reply=nullptr;
                    addMessage(QString("Error: "+obj["stop_reason"].toString()),Sender::Error);
                    setWorking(false);
                    resetSendButton();
                    return;
                }
                QJsonObject ja_message=fromAnthropicContent(obj["content"].toArray()); // get to same format as openai
                if(ja_message.contains("tool_calls") && config->ai_useFunctions){
                    nreply->deleteLater();
                    m_reply=nullptr;
                    handleToolCall(ja_message);
                    return;
                }
                ja_message.remove("tool_calls");
                ja_message.remove("anthropic_content");
                ja_messages.append(ja_message); // update conversation
                m_response=ja_message["content"].toString();
                updateConversationForChatview();
                // check if macro, then execute instead of insert
                if(m_response.contains("```javascript")||m_response.contains("```bash")){ // mistral ai sometimes declares txs macros as bash
                    m_actInsert->setToolTip(tr("Execute as macro"));
                }else{
                    m_actInsert->setToolTip(tr("Insert into text"));
                }
            }
        }
    }
    nreply->deleteLater();
    m_reply=nullptr;
    setWorking(false);
    resetSendButton();
    // update record of conversation
    if(config->ai_recordConversation){
        QString conv=makeJsonDoc();
        writeToFile(m_conversationFileName,conv);
    }
}
/*!
 * \brief show query and results of recorded conversation
 * \param index
 */
void AIChatAssistant::onTreeViewClicked(const QModelIndex &index)
{
    abortRequest();
    AIQueryStorageModel *model=dynamic_cast<AIQueryStorageModel *>(treeView->model());
    QString filename=model->getFileName(index);
    QFile file(filename);
    if(file.open(QIODevice::ReadOnly)){
        QByteArray data=file.readAll();
        QJsonDocument doc=QJsonDocument::fromJson(data);
        QJsonObject obj=doc.object();
        ja_messages=obj["messages"].toArray();
        updateConversationForChatview();
        // prepare last response
        QJsonObject ja_message=ja_messages.last().toObject();
        m_response=ja_message["content"].toString();
        // check if macro, then execute instead of insert
        if(m_response.contains("```javascript")||m_response.contains("```bash")){ // mistral ai sometimes declares txs macros as bash
            m_actInsert->setToolTip(tr("Execute as macro"));
        }else{
            if(m_response.contains("```latex")){
                m_actInsert->setToolTip(tr("Insert code into text"));
            }else{
                m_actInsert->setToolTip(tr("Insert into text"));
            }
        }
    }else{
        // no query sent yet
        ja_messages=QJsonArray();
        chatmodel->clear();
    }
}
/*! \brief insert text from response to editor
 * This is used when clicking the "Insert" button in the chat view
 * \param index
 */
void AIChatAssistant::insertTextClicked(const QModelIndex &index)
{
    QString text=index.data(Qt::DisplayRole).toString();
    insertTextAtCursor(text);
}
/*!
 * \brief show context menu in chat view, e.g. for copying parts of the response
 * \param pos
 */
void AIChatAssistant::slotShowContextMenu(const QPoint &pos)
{
    QModelIndex index=chatView->indexAt(pos);
    if(index.isValid()){
        QMenu menu;
        QAction *actCopy=new QAction(tr("&Copy"),&menu);
        connect(actCopy,&QAction::triggered,this,&AIChatAssistant::slotCopyText);
        menu.addAction(actCopy);
        menu.exec(chatView->viewport()->mapToGlobal(pos));
    }
}
/*!
 * \brief filter out global ctrl+enter shortcut
 * Let's leEntry handle ctrl+enter (send) instead
 * \param obj
 * \param event
 * \return
 */
bool AIChatAssistant::eventFilter(QObject *obj, QEvent *event)
{

    if (obj == leEntry &&
        (event->type() == QEvent::ShortcutOverride ||
         event->type() == QEvent::KeyPress)) {
        auto *keyEvent = static_cast<QKeyEvent *>(event);

        if (keyEvent->modifiers() == Qt::ControlModifier &&
            (keyEvent->key() == Qt::Key_Return ||
             keyEvent->key() == Qt::Key_Enter)) {
            if (event->type() == QEvent::ShortcutOverride) {
                event->accept();       // prevent the window shortcut
                return false;          // continue normal event delivery
            }

            slotSend();
            return true;
        }
    }

    return QWidget::eventFilter(obj, event);
}
/*!
 * \brief generate a new conversation file name
 */
void AIChatAssistant::generateNewConversationName()
{
    const QString fileName=QDateTime::currentDateTime().toString("yyyyMMddHHmmss")+"_conversation.json";
    m_conversationFileName=config->configBaseDir+"/ai_conversation/"+fileName;

    AIQueryStorageModel *model=dynamic_cast<AIQueryStorageModel *>(treeView->model());
    model->addFileName(fileName);
}
/*!
 * \brief write content to file
 * \param filename
 * \param content
 */
void AIChatAssistant::writeToFile(QString filename, QString content)
{
    QFileInfo fi(filename);
    QDir dir=fi.dir();
    if(!dir.exists()){
        dir.mkpath(fi.absolutePath());
    }

    QFile file(filename);
    if (file.open(QIODevice::WriteOnly)) {
        QTextStream stream(&file);
        stream << content;
        file.close();
    }
}
/*!
 * \brief construct json document
 * \return
 */
QString AIChatAssistant::makeJsonDoc() const
{
    QJsonObject dd;
    dd["model"]=config->ai_preferredModel;
    if(!config->ai_systemPrompt.isEmpty()){
        // add system prompt to query
        QJsonObject ja_message;
        ja_message["role"]="system";
        ja_message["content"]=config->ai_systemPrompt;
    }
    //ja_messages is updated externally
    dd["messages"]=ja_messages;

    QJsonDocument jsonDoc(dd);
    QString data=jsonDoc.toJson();
    return data;
}
/*!
 * \brief AIChatAssistant::updateConversationForChatview
 * Show conversation in chatview, e.g. as bubbles
 * \return
 */
void AIChatAssistant::updateConversationForChatview()
{
    chatmodel->clear();
    for(auto it=ja_messages.begin();it!=ja_messages.end();++it){
        QJsonObject obj=it->toObject();
        QString role=obj["role"].toString();
        const QString cnt=obj["content"].toString();
        if(role=="user"){
            addMessage(cnt,Sender::Me);
        }else if(role=="assistant"){
            if(!cnt.isEmpty()){
                addMessage(cnt,Sender::Them);
            }
            const QJsonArray ja_toolCalls=obj["tool_calls"].toArray();
            for(const QJsonValue &v:ja_toolCalls){
                const QJsonObject call=v.toObject();
                // ids may repeat within a conversation, so take the first matching result following the call
                QString result;
                for(auto res=it+1;res!=ja_messages.end();++res){
                    const QJsonObject message=(*res).toObject();
                    if(message["role"]=="tool" && message["tool_call_id"]==call["id"]){
                        result=message["content"].toString();
                        break;
                    }
                }
                const QJsonObject function=call["function"].toObject();
                addMessage(toolCallText(function["name"].toString(),function["arguments"].toString(),result),Sender::Tool);
            }
        }
    }
    if(m_workingTimer->isActive()){
        addMessage(workingText(),Sender::Working);
    }
}
/*!
 * \brief compact one line representation of a tool call
 */
QString AIChatAssistant::toolCallText(const QString &name, const QString &arguments, const QString &result)
{
    auto shorten=[](const QString &text,int maxLength){
        const QString line=text.simplified();
        return line.length()>maxLength ? line.left(maxLength)+"…" : line;
    };
    QString args=arguments.trimmed();
    if(args=="{}") args.clear();
    QString line=QString("🔧 %1(%2)").arg(name,shorten(args,60));
    if(!result.isEmpty()){
        line+=" → "+shorten(result,80);
    }
    return line;
}
/*!
 * \brief add or update the answer which is currently being streamed
 * Only a previous partial answer is replaced, questions and tool calls/results are kept.
 */
void AIChatAssistant::setStreamedAnswer(QJsonArray &messages, const QString &answer)
{
    if(answer.isEmpty()) return;
    const QJsonObject last=messages.isEmpty() ? QJsonObject() : messages.last().toObject();
    if(last["role"]=="assistant" && !last.contains("tool_calls")){
        messages.removeLast();
    }
    messages.append(QJsonObject{{"role","assistant"},{"content",answer}});
}
/*!
 * \brief bring the conversation into a consistent state after the user stopped a query
 * The unanswered question is removed. Executed tool calls are kept, as they may have changed the document.
 */
void AIChatAssistant::removeStoppedTurn(QJsonArray &messages, const QString &stopNote)
{
    auto lastMessage=[&messages](){
        return messages.isEmpty() ? QJsonObject() : messages.last().toObject();
    };
    if(lastMessage()["role"]=="assistant" && !lastMessage().contains("tool_calls")){
        messages.removeLast(); // partially streamed answer
    }
    if(lastMessage()["role"]=="user"){
        messages.removeLast();
    }else if(lastMessage()["role"]=="tool"){
        messages.append(QJsonObject{{"role","assistant"},{"content",stopNote}});
    }
}
/*!
 * \brief read streamed conversation and update textBrowser
 * \param data bytes read from the reply since the last call
 * \param endOfStream true when the reply has finished
 */
void AIChatAssistant::updateStreamedConversation(const QByteArray &data, bool endOfStream)
{
    // reads end anywhere, m_sse keeps a partial event until the next read completes it
    const llm::SseCallback onEvent=[this](const llm::SseEvent &ev){
        m_response+=streamDeltaText(ev.data);
        collectStreamToolCalls(ev.data);
    };
    m_sse.feed(std::string_view(data.constData(),static_cast<size_t>(data.size())),onEvent);
    if(endOfStream){
        m_sse.finish(onEvent);
    }
    if(!m_streamToolCalls.isEmpty() && m_response.isEmpty()){
        return; // pure tool call, handled when the stream has finished
    }
    setStreamedAnswer(ja_messages,m_response);
    updateConversationForChatview();
}
/*!
 * \brief accumulate tool call fragments of one streamed event (openai or anthropic format)
 */
void AIChatAssistant::collectStreamToolCalls(const std::string &eventData)
{
    QJsonObject obj=QJsonDocument::fromJson(QByteArray::fromStdString(eventData)).object();
    QJsonArray arr=obj["choices"].toArray();
    if(arr.size()>0){
        const QJsonArray ja_calls=arr[0].toObject()["delta"].toObject()["tool_calls"].toArray();
        for(const QJsonValue &v:ja_calls){
            QJsonObject call=v.toObject();
            const int index=call["index"].toInt(0);
            QJsonObject &tc=m_streamToolCalls[index];
            QJsonObject fn=tc["function"].toObject();
            const QJsonObject dfn=call["function"].toObject();
            if(call.contains("id")&&!call["id"].toString().isEmpty()) tc["id"]=call["id"];
            tc["type"]="function";
            if(!dfn["name"].toString().isEmpty()) fn["name"]=fn["name"].toString()+dfn["name"].toString();
            fn["arguments"]=fn["arguments"].toString()+dfn["arguments"].toString();
            tc["function"]=fn;
        }
        return;
    }
    const QString type=obj["type"].toString();
    const int index=obj["index"].toInt(0);
    if(type=="content_block_start"){
        const QJsonObject block=obj["content_block"].toObject();
        m_streamContent[index]=block;
        if(block["type"].toString()=="tool_use"){
            QJsonObject &tc=m_streamToolCalls[index];
            tc["id"]=block["id"];
            tc["type"]="function";
            tc["function"]=QJsonObject{{"name",block["name"]},{"arguments",QString()}};
        }
    }else if(type=="content_block_delta"){
        const QJsonObject delta=obj["delta"].toObject();
        for(const QString &key:{QStringLiteral("text"),QStringLiteral("thinking"),QStringLiteral("signature")}){
            if(delta.contains(key)&&m_streamContent.contains(index)){
                QJsonObject &block=m_streamContent[index];
                block[key]=block[key].toString()+delta[key].toString();
            }
        }
        if(delta["type"].toString()=="input_json_delta"&&m_streamToolCalls.contains(index)){
            QJsonObject &tc=m_streamToolCalls[index];
            QJsonObject fn=tc["function"].toObject();
            fn["arguments"]=fn["arguments"].toString()+delta["partial_json"].toString();
            tc["function"]=fn;
        }
    }
}
/*!
 * \brief content blocks of a streamed answer in anthropic format
 * \return same content as in an answer which is not streamed
 */
QJsonArray AIChatAssistant::streamedContent() const
{
    QJsonArray ja_content;
    for(auto it=m_streamContent.cbegin();it!=m_streamContent.cend();++it){
        QJsonObject block=it.value();
        if(m_streamToolCalls.contains(it.key())){
            const QString arguments=m_streamToolCalls[it.key()]["function"].toObject()["arguments"].toString();
            block["input"]=QJsonDocument::fromJson(arguments.toUtf8()).object();
        }
        ja_content.append(block);
    }
    return ja_content;
}
/*!
 * \brief convert the content blocks of an anthropic answer to a message as it is used by openai
 * The original content is kept in "anthropic_content", see anthropicMessages.
 */
QJsonObject AIChatAssistant::fromAnthropicContent(const QJsonArray &content)
{
    QString text;
    QJsonArray ja_toolCalls;
    for(const QJsonValue &v:content){
        const QJsonObject block=v.toObject();
        const QString type=block["type"].toString();
        if(type=="text"){
            text+=block["text"].toString();
        }else if(type=="tool_use"){
            const QString arguments=QString::fromUtf8(QJsonDocument(block["input"].toObject()).toJson(QJsonDocument::Compact));
            ja_toolCalls.append(QJsonObject{
                {"id",block["id"]},
                {"type","function"},
                {"function",QJsonObject{{"name",block["name"]},{"arguments",arguments}}}
            });
        }
    }
    QJsonObject jo_message{
        {"role","assistant"},
        {"content",text},
        {"anthropic_content",content}
    };
    if(!ja_toolCalls.isEmpty()){
        jo_message["tool_calls"]=ja_toolCalls;
    }
    return jo_message;
}
/*!
 * \brief conversation as it is sent to openai compatible APIs
 */
QJsonArray AIChatAssistant::openAIMessages(const QJsonArray &messages)
{
    QJsonArray result;
    for(const QJsonValue &v:messages){
        QJsonObject jo_message=v.toObject();
        jo_message.remove("anthropic_content");
        result.append(jo_message);
    }
    return result;
}
/*!
 * \brief conversation as it is sent to anthropic compatible APIs
 * Tool calls and their results are content blocks. All results of one answer need to be in a single user message.
 * As long as an answer is in progress, its content has to be sent back unchanged as it may contain thinking blocks.
 */
QJsonArray AIChatAssistant::anthropicMessages(const QJsonArray &messages)
{
    int lastQuestion=-1;
    for(int i=0;i<messages.size();++i){
        if(messages[i].toObject()["role"].toString()=="user") lastQuestion=i;
    }
    QJsonArray result;
    QJsonArray ja_toolResults;
    for(int i=0;i<messages.size();++i){
        const QJsonObject jo_message=messages[i].toObject();
        const QString role=jo_message["role"].toString();
        if(role=="tool"){
            ja_toolResults.append(QJsonObject{
                {"type","tool_result"},
                {"tool_use_id",jo_message["tool_call_id"]},
                {"content",jo_message["content"]}
            });
            const bool isLastResult=(i+1==messages.size() || messages[i+1].toObject()["role"].toString()!="tool");
            if(isLastResult){
                result.append(QJsonObject{{"role","user"},{"content",ja_toolResults}});
                ja_toolResults=QJsonArray();
            }
        }else if(role=="user"){
            result.append(QJsonObject{{"role","user"},{"content",jo_message["content"]}});
        }else if(role=="assistant"){
            QJsonArray ja_content;
            if(i>lastQuestion && jo_message.contains("anthropic_content")){
                ja_content=jo_message["anthropic_content"].toArray();
            }else{
                const QString text=jo_message["content"].toString();
                if(!text.isEmpty()){
                    ja_content.append(QJsonObject{{"type","text"},{"text",text}});
                }
                const QJsonArray ja_toolCalls=jo_message["tool_calls"].toArray();
                for(const QJsonValue &v:ja_toolCalls){
                    const QJsonObject jo_function=v.toObject()["function"].toObject();
                    ja_content.append(QJsonObject{
                        {"type","tool_use"},
                        {"id",v.toObject()["id"]},
                        {"name",jo_function["name"]},
                        {"input",QJsonDocument::fromJson(jo_function["arguments"].toString().toUtf8()).object()}
                    });
                }
            }
            if(!ja_content.isEmpty()){
                result.append(QJsonObject{{"role","assistant"},{"content",ja_content}});
            }
        }
    }
    return result;
}
/*!
 * \brief text delta of one streamed event (openai or anthropic format)
 */
QString AIChatAssistant::streamDeltaText(const std::string &eventData)
{
    QJsonObject obj=QJsonDocument::fromJson(QByteArray::fromStdString(eventData)).object();
    QJsonArray arr=obj["choices"].toArray();
    if(arr.size()>0){
        QJsonObject ja_choice=arr[0].toObject();
        QJsonObject jo_delta=ja_choice["delta"].toObject();
        return jo_delta["content"].toString();
    }
    if(obj["type"].toString()=="content_block_delta"){
        return obj["delta"].toObject()["text"].toString();
    }
    return QString();
}
/*!
 * \brief generate json array with txs functions for AI provider
 * \return
 */
QJsonArray AIChatAssistant::makeFunctionsJsonArray(bool opanAIFormat) const
{
    QJsonArray ja_functions;
    if(opanAIFormat){
        for(ToolFunction tf:m_toolFunctions){
            QJsonObject jo_functionObject;
            jo_functionObject["type"]="function";
            QJsonObject jo_function;
            jo_function["name"]=tf.name;
            jo_function["description"]=tf.description;
            QStringList requiredParameters;
            if(tf.parameter.isEmpty()){
                jo_function["parameters"]=QJsonObject{
                    {"type","object"},
                    {"properties",QJsonObject()}
                };
            }else{
                QJsonObject jo_properties;
                QStringList parameters=tf.parameter.split("\n");
                foreach(const QString &param,parameters){
                    QStringList parts=param.split(":");
                    if(parts.size()==2){
                        QString paramName=parts[0].trimmed();
                        if(paramName.startsWith("*")){
                            paramName=paramName.mid(1);
                            requiredParameters.append(paramName);
                        }
                        QString paramDesc=parts[1].trimmed();
                        jo_properties[paramName]=QJsonObject{
                            {"type","string"},
                            {"description",paramDesc}
                        };
                    }
                }
                QJsonObject jo_params=QJsonObject{
                    {"type","object"},
                    {"properties",jo_properties}
                };
                if(!requiredParameters.isEmpty()){
                    jo_params["required"]=QJsonArray::fromStringList(requiredParameters);
                }
                jo_function["parameters"]=jo_params;
            }
            jo_functionObject["function"]=jo_function;
            ja_functions.append(jo_functionObject);
        }
    }else{
        // anthropic format
        for (const ToolFunction &tf : m_toolFunctions) {
            QJsonObject jo_tool;
            jo_tool["name"] = tf.name;
            jo_tool["description"] = tf.description;

            QJsonObject jo_properties;
            QJsonArray ja_required;

            if (!tf.parameter.isEmpty()) {
                const QStringList lines = tf.parameter.split("\n", Qt::SkipEmptyParts);
                for (const QString &line : lines) {
                    // split only on the first ':' so descriptions may contain colons
                    const int idx = line.indexOf(':');
                    if (idx < 0)
                        continue;

                    QString paramName = line.left(idx).trimmed();
                    const QString paramDesc = line.mid(idx + 1).trimmed();

                    if (paramName.startsWith('*')) {
                        paramName = paramName.mid(1).trimmed();
                        ja_required.append(paramName);
                    }
                    if (paramName.isEmpty())
                        continue;

                    jo_properties[paramName] = QJsonObject{
                        {"type", "string"},
                        {"description", paramDesc}
                    };
                }
            }

            QJsonObject jo_schema{
                {"type", "object"},
                {"properties", jo_properties}
            };
            if (!ja_required.isEmpty())
                jo_schema["required"] = ja_required;

            jo_tool["input_schema"] = jo_schema;
            ja_functions.append(jo_tool);
        }
    }

    return ja_functions;
}
/*! \brief handle tool calls from AI provider
 * This is used when the AI provider returns a function call instead of a text response
 * \param jo
 */
void AIChatAssistant::handleToolCall(QJsonObject jo)
{
    const QJsonArray ja_toolCalls=jo["tool_calls"].toArray();
    // the tool calls are part of the conversation, one answer may contain several calls
    jo["role"]="assistant";
    jo["content"]=jo["content"].toString();
    ja_messages.append(jo);
    for(const QJsonValue &toolCall:ja_toolCalls){
        m_pendingToolCalls.append(toolCall.toObject());
    }
    processPendingToolCalls();
}
/*!
 * \brief execute the pending tool calls in order and send the results to the AI provider
 * Returns early if a tool call has to wait, slotCheckCompile continues then.
 */
void AIChatAssistant::processPendingToolCalls()
{
    while(!m_pendingToolCalls.isEmpty()){
        const QJsonObject jo_toolCall=m_pendingToolCalls.takeFirst();
        const QJsonObject jo_function=jo_toolCall["function"].toObject();
        const QString name=jo_function["name"].toString();
        // each call needs an answer
        QString result="operation:failed, unknown function";
        for(const ToolFunction &tf:std::as_const(m_toolFunctions)){
            if(tf.name!=name) continue;
            qDebug()<<"Tool call:"<<tf.name;
            result=tf.func(jo_function["arguments"].toString());
            if(m_compileTimer->isActive()){
                m_compileToolCall=jo_toolCall;
                updateConversationForChatview();
                return;
            }
            break;
        }
        addToolResultMessage(jo_toolCall,result);
    }
    slotSend(true); // send updated conversation to AI provider
}

void AIChatAssistant::addToolResultMessage(const QJsonObject &toolCall, const QString &result)
{
    ja_messages.append(QJsonObject{
        {"role","tool"},
        {"tool_call_id",toolCall["id"].toString()},
        {"name",toolCall["function"].toObject()["name"].toString()},
        {"content",result}
    });
}

void AIChatAssistant::addMessage(const QString &text, Sender sender)
{
    QStandardItem *item = new QStandardItem(text);
    item->setData(static_cast<int>(sender), Qt::UserRole);
    chatmodel->appendRow(item);
    chatView->scrollTo(chatmodel->indexFromItem(item));
}
/*!
 * \brief AIChatAssistant::insertTextAtCursor
 * \param text
 */
void AIChatAssistant::insertTextAtCursor(const QString &text)
{
    if(text.contains("```")){
        QStringList parts=text.split("```");
        if(parts.size()>1){
            parts=parts[1].split("\n");
            if(parts.size()>1 && (parts[0]=="latex" || parts[0].isEmpty()) ){
                // insert latex code
                // only insert part after begin/end document as AI tends to give complete example documents
                parts.removeFirst();
                int start=parts.indexOf("\\begin{document}");
                int end=parts.indexOf("\\end{document}");
                if(start>=0 && end>=0){
                    // look for usepackage
                    auto usepackage=parts.filter("\\usepackage");
                    qDebug()<<"Usepackage:"<<usepackage; // insert usepackage
                    parts=parts.mid(start+1,end-start-1);
                    // remove empty lines at beginning and end
                    while(parts.size()>0 && parts.first().isEmpty()){
                        parts.removeFirst();
                    }
                    while(parts.size()>0 && parts.last().isEmpty()){
                        parts.removeLast();
                    }
                }
                QString text=parts.join("\n");
                emit insertText(text);
                return;
            }
            if(parts.size()>1 && parts[0]=="javascript"){
                parts.removeFirst();
                QString script=parts.join("\n");
                emit executeMacro(script);
                return;
            }
            if(parts.size()>1 && parts[0]=="bash"){
                parts.removeFirst();
                // filter out all lines starting with %, e.g. %SCRIPT
                for(int i=0;i<parts.size();++i){
                    if(parts[i].startsWith("%")){
                        parts.removeAt(i);
                        --i;
                    }
                }
                QString script=parts.join("\n");
                emit executeMacro(script);
            }
        }
    }else{
        // check if text=""" ... """ is repeated
        // this is used to manipulate selected text
        const int i=text.indexOf("text=\"\"\"");
        if(i>=0){
            int l=text.indexOf("\"\"\"",i+8); // find second delimiter
            QString m_response=text.mid(i+8,l-8-i);
            emit insertText(m_response);
        }else{
            // insert whole text
            emit insertText(text);
        }
    }
}
/*!
 * \brief implementation of tool function "get_filename"
 * \param arg
 * \return
 */
QString AIChatAssistant::tfGetFilename(const QString arg) const
{
    QString fn=txsInstance->getCurrentFileName();
    return fn;
}
/*!
 * \brief list of files for the current document, e.g. for \include/\input
 * \param arg ignored
 * \return
 */
QString AIChatAssistant::tfGetListFiles(const QString arg) const
{
    QList<LatexDocument *> docs = txsInstance->currentEditorView()->document->getListOfDocs();
    QStringList fileNames;
    for(LatexDocument *doc:docs){
        fileNames.append(doc->getFileName());
    }
    return fileNames.join("\n");
}

QString AIChatAssistant::tfGetSelection(const QString arg) const
{
    QString selectedText;
    QEditor *ed = txsInstance->currentEditor();
    if(ed){
        QDocumentCursor cursor = ed->cursor();
        if(cursor.hasSelection()){
            selectedText = cursor.selectedText();
        }
    }
    return selectedText;
}
/*!
 * \brief return compilation log for current file
 * \param arg
 * \return
 */
QString AIChatAssistant::tfGetLog(const QString arg) const
{
    QString log;
    QString fn=txsInstance->documents.getTemporaryCompileFileName();
    if(fn.isEmpty()){
        return "Operation failed: no compile file available";
    }
    QString foundPathname = txsInstance->findLogFile();
    if (foundPathname == "") {
        return "Operation failed: no log file available";;
    }
    // read-in log file
    QFile file(foundPathname);
    if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        QTextStream in(&file);
        log = in.readAll();
        file.close();
    } else {
        return "Operation failed: could not open log file";
    }
    return log;
}
namespace {
// document content with "\n" as line separator, independent of the line ending of the file
QString plainText(const QDocument *doc)
{
    return doc->textLines().join('\n');
}

// cursor at a character position of plainText()
QDocumentCursor cursorAtPosition(const QDocument *doc, const QString &content, int pos)
{
    const QString head=content.left(pos);
    return doc->cursor(head.count('\n'), pos-head.lastIndexOf('\n')-1);
}

QList<int> findAll(const QString &content, const QString &text)
{
    QList<int> positions;
    for(int pos=content.indexOf(text); pos>=0; pos=content.indexOf(text,pos+text.length())){
        positions<<pos;
    }
    return positions;
}

QString normalizeNewlines(QString text)
{
    return text.replace("\r\n","\n");
}
}
/*!
 * \brief provide text of current document to LLM
 * \param ed
 * \param arg optional startLine and endLine (0-based, inclusive), complete text if both are missing
 * \return
 */
QString AIChatAssistant::tfGetText(QEditor *ed, const QString &arg)
{
    if(!ed) return "operation:failed, no editor";
    const QDocument *doc=ed->document();
    const QMap<QString, int> args=retrieveToolArguments(arg);
    const int startLine=args.value("startLine",0);
    const int endLine=args.value("endLine",doc->lineCount()-1);
    if(startLine<0 || startLine>=doc->lineCount()) return "operation:failed, invalid start line number";
    if(endLine<startLine || endLine>=doc->lineCount()) return "operation:failed, invalid end line number";
    return QStringList(doc->textLines().mid(startLine,endLine-startLine+1)).join('\n');
}
/*!
 * \brief replace old_text with new_text if it occurs exactly expected_count times
 * \param ed
 * \param arg old_text, new_text, optional expected_count (default 1)
 * \return
 */
QString AIChatAssistant::tfReplaceText(QEditor *ed, const QString &arg)
{
    const QMap<QString, QString> args=retrieveToolArgumentsString(arg);
    if(!args.contains("old_text")) return "operation:failed, missing argument old_text";
    if(!args.contains("new_text")) return "operation:failed, missing argument new_text";
    const QString oldText=normalizeNewlines(args["old_text"]);
    if(oldText.isEmpty()) return "operation:failed, old_text must not be empty";
    const int expectedCount=retrieveToolArguments(arg).value("expected_count",1);
    if(expectedCount<1) return "operation:failed, expected_count must be 1 or more";
    if(!ed) return "operation:failed, no editor";
    QDocument *doc=ed->document();
    const QString content=plainText(doc);
    const QList<int> positions=findAll(content,oldText);
    if(positions.size()!=expectedCount){
        return QString("operation:failed, expected %1 occurrence(s) of old_text but found %2. Nothing was changed.").arg(expectedCount).arg(positions.size());
    }
    const QString newText=normalizeNewlines(args["new_text"]);
    doc->beginMacro(); // single undo step
    // back to front, so that earlier positions stay valid
    for(int i=positions.size()-1;i>=0;--i){
        QDocumentCursor cursor=cursorAtPosition(doc,content,positions[i]);
        const QDocumentCursor end=cursorAtPosition(doc,content,positions[i]+oldText.length());
        cursor.moveTo(end,QDocumentCursor::KeepAnchor);
        cursor.replaceSelectedText(newText);
    }
    doc->endMacro();
    return QString("operation:success. Replaced %1 occurrence(s).").arg(positions.size());
}
/*!
 * \brief replace a range of complete lines with new_text
 * \param ed
 * \param arg start_line, end_line, new_text
 * \return
 */
QString AIChatAssistant::tfReplaceRange(QEditor *ed, const QString &arg)
{
    const QMap<QString, QString> stringArgs=retrieveToolArgumentsString(arg);
    if(!stringArgs.contains("new_text")) return "operation:failed, missing argument new_text";
    const QMap<QString, int> intArgs=retrieveToolArguments(arg);
    if(!intArgs.contains("start_line")) return "operation:failed, missing argument start_line";
    if(!intArgs.contains("end_line")) return "operation:failed, missing argument end_line";
    if(!ed) return "operation:failed, no editor";
    QDocument *doc=ed->document();
    const int startLine=intArgs["start_line"];
    const int endLine=intArgs["end_line"];
    if(startLine<0 || startLine>=doc->lineCount()) return "operation:failed, invalid start line number";
    if(endLine<startLine || endLine>=doc->lineCount()) return "operation:failed, invalid end line number";

    QDocumentCursor cursor(doc,startLine,0,endLine,doc->line(endLine).length());
    QString new_text=normalizeNewlines(stringArgs["new_text"]);
    doc->beginMacro();
    if(new_text.isEmpty()){
        // remove lines
        cursor.eraseLine();
    }else{
        cursor.replaceSelectedText(new_text);
    }
    doc->endMacro();
    return QString("operation:success. Replaced lines %1-%2.").arg(startLine).arg(endLine);
}
/*!
 * \brief insert new_text before or after anchor_text, which needs to be unique
 * \param ed
 * \param arg anchor_text, new_text, position ("before" or "after")
 * \return
 */
QString AIChatAssistant::tfInsert(QEditor *ed, const QString &arg)
{
    const QMap<QString, QString> args=retrieveToolArgumentsString(arg);
    for(const QString &name:{QString("anchor_text"),QString("new_text"),QString("position")}){
        if(args.value(name).isEmpty()) return "operation:failed, missing argument "+name;
    }
    const QString position=args["position"];
    if(position!="before" && position!="after") return "operation:failed, position must be \"before\" or \"after\"";
    if(!ed) return "operation:failed, no editor";
    const QDocument *doc=ed->document();
    const QString content=plainText(doc);
    const QString anchorText=normalizeNewlines(args["anchor_text"]);
    const QList<int> positions=findAll(content,anchorText);
    if(positions.size()!=1){
        return QString("operation:failed, expected 1 occurrence of anchor_text but found %1. Nothing was changed.").arg(positions.size());
    }
    const int pos=positions.first()+(position=="after" ? anchorText.length() : 0);
    QDocumentCursor cursor=cursorAtPosition(doc,content,pos);
    const int line=cursor.lineNumber();
    cursor.insertText(normalizeNewlines(args["new_text"]));
    return QString("operation:success. Inserted text at line %1.").arg(line);
}
/*!
 * \brief undo the last editing steps of the current document
 * \param ed
 * \param arg optional steps (default 1)
 * \return
 */
QString AIChatAssistant::tfUndo(QEditor *ed, const QString &arg)
{
    const int steps=retrieveToolArguments(arg).value("steps",1);
    if(steps<1) return "operation:failed, steps must be 1 or more";
    if(!ed) return "operation:failed, no editor";
    int done=0;
    while(done<steps && ed->document()->canUndo()){
        ed->undo();
        ++done;
    }
    if(done==0) return "operation:failed, nothing to undo";
    return QString("operation:success. Undid %1 of %2 step(s).").arg(done).arg(steps);
}

QString AIChatAssistant::tfSetCursor(const QString arg) const
{
    qDebug()<<"set cursor to line:"<<arg;
    // split argument from { "line":"10" } to get line number
    QMap<QString, int> args=retrieveToolArguments(arg);
    if(!args.contains("line")) return "operation:failed, missing argument line";
    QEditor *ed = txsInstance->currentEditor();
    if(ed){
        QDocumentCursor cursor = ed->cursor();
        int ln=args["line"]; // line numbers start with 1 for user, but with 0 in cursor
        int col=args.value("column",0);
        cursor.moveTo(ln,col);
        ed->setCursor(cursor);
    }
    return "operation:success";
}
/*!
 * \brief perform selection from start to end position. If column is not given assume start of line of starting position, end of line for ending position
 * \param arg
 * \return
 */
QString AIChatAssistant::tfSetSelection(const QString arg) const
{
    qDebug()<<"set selection:"<<arg;
    QMap<QString, int> args=retrieveToolArguments(arg);
    if(!args.contains("startLine")) return "operation:failed, missing argument startLine";
    QEditor *ed = txsInstance->currentEditor();
    if(ed){
        QDocumentCursor cursor = ed->cursor();
        const int lineCount=ed->document()->lineCount();
        int ln=args["startLine"]; // line numbers start with 1 for user, but with 0 in cursor
        if(ln<0 || ln>=lineCount) return "operation:failed, invalid start line number";
        int col=args.value("startColumn",0);
        if(col<0 || col>ed->document()->line(ln).length()) return "operation:failed, invalid start column number";
        int endLine=args.value("endLine",ln);
        if(endLine<0 || endLine>=lineCount) return "operation:failed, invalid end line number";
        int endCol=args.value("endColumn",-1);
        if(endCol==-1){
            // assume end of line
            endCol=ed->document()->line(endLine).length();
        }
        if(endCol<0 || endCol>ed->document()->line(endLine).length()) return "operation:failed, invalid end column number";
        cursor.moveTo(ln,col);
        cursor.moveTo(endLine,endCol, QDocumentCursor::KeepAnchor);
        ed->setCursor(cursor);
    }
    return "operation:success";
}
/*!
 * \brief return position of current cursor, e.g. for tool function to set cursor position relative to it
 * \param arg
 * \return
 */
QString AIChatAssistant::tfGetCursorPosition(const QString arg) const
{
    QEditor *ed = txsInstance->currentEditor();
    if(ed){
        QDocumentCursor cursor = ed->cursor();
        int line=cursor.lineNumber(); // line numbers start with 1 for user, but with 0 in cursor
        int column=cursor.columnNumber();
        int lineAnchor=cursor.anchorLineNumber();
        int columnAnchor=cursor.anchorColumnNumber();
        return QString("line:%1,column:%2,anchorLine:%3,anchorColumn:%4").arg(line).arg(column).arg(lineAnchor).arg(columnAnchor);
    }
    return "";
}
/*!
 * \brief return length of given line number, e.g. for tool function to set cursor position relative to end of line
 * \param arg
 * \return
 */
QString AIChatAssistant::tfGetLineLength(const QString arg) const
{
    QMap<QString, int> args=retrieveToolArguments(arg);
    if(!args.contains("line")) return "";
    int ln=args["line"]; // line numbers start with 1 for user, but with 0 in cursor
    LatexDocument *doc=txsInstance->currentEditorView()->document;
    if(doc){
        if(ln<0 || ln>=doc->lineCount()) return "operation:failed, invalid line number";
        return QString::number(doc->line(ln).length());
    }
    return "";
}
/*!
 * \brief return number of lines of current document
 * \param arg
 * \return
 */
QString AIChatAssistant::tfGetNumberLines(const QString arg) const
{
    LatexDocument *doc=txsInstance->currentEditorView()->document;
    if(doc){
        return QString::number(doc->lineCount());
    }
    return "";
}
/*!
 * \brief return first line containing given text, e.g. for tool function to set cursor position relative to it
 * \param arg
 * \return
 */
QString AIChatAssistant::tfFindText(const QString arg, bool regExp) const
{
    QMap<QString, QString> args=retrieveToolArgumentsString(arg);
    if(!args.contains("text")) return "";
    QString text=args["text"]; // text to find
    // replace \\ with \ in text, as this is how it is given by LLMs in many cases
    text.replace("\\\\","\\");
    bool withinCurrentSelection=args.contains("withinCurrentSelection");
    QEditor *ed=txsInstance->currentEditor();
    if(ed){
        ed->find(text,false,regExp,false,false,true,withinCurrentSelection);
        QDocumentCursor cursor=ed->cursor();
        if(cursor.hasSelection()){
            int i=cursor.lineNumber();
            int start=cursor.startColumnNumber();
            if(regExp){
                QString selectedText=cursor.selectedText();
                QString result=QString("foundText:%1,line:%2,column:%3,length:%4").arg(selectedText).arg(i).arg(start).arg(selectedText.length());
                QRegularExpression re(text);
                QRegularExpressionMatch match=re.match(selectedText);
                if(match.hasMatch()){
                    QStringList submatches;
                    for(int i=1;i<match.lastCapturedIndex();++i){
                        submatches.append(match.captured(i));
                    }
                    if(submatches.size()>0){
                        result+=",submatches:"+submatches.join(",");
                    }
                }
                qDebug()<<result;
                return result;
            }else{
                return QString("foundText:%1,line:%2,column:%3,length:%4").arg(text).arg(i).arg(start).arg(text.length());
            }
        }
    }
    return "";
}
/*!
 * \brief replace selected text with given text
 * \param arg
 * \return
 */
QString AIChatAssistant::tfReplaceSelectedText(const QString arg) const
{
    QMap<QString, QString> args=retrieveToolArgumentsString(arg);
    if(!args.contains("text")) return "operation:failed, missing argument text";
    QString text=args["text"]; // text to replace with
    QEditor *ed=txsInstance->currentEditor();
    if(ed){
        QDocumentCursor cursor=ed->cursor();
        if(cursor.hasSelection()){
            cursor.replaceSelectedText(text);
            return "operation:success. Replaced selected text:"+text;
        }else{
            cursor.insertText(text);
            return "operation:success. Inserted text:"+text;
        }
    }
    return "operation:failed, no editor";
}
/*!
 * \brief compile current file
 * Starts the compilation, the tool result is provided by slotCheckCompile when it has finished.
 * \param arg
 * \return error message, empty if the compilation has been started
 */
QString AIChatAssistant::tfCompileFile(const QString arg)
{
    const QDateTime logTime=QFileInfo(txsInstance->findLogFile()).lastModified();
    if(!txsInstance->runCommand("txs:///compile")){
        return "operation:failed. Could not compile current file";
    }
    m_logTimeBeforeCompile=logTime;
    m_compileTimer->start();
    return QString();
}
/*!
 * \brief report the result of the compilation to the AI provider once it has finished
 * Polling is used as not every aborted build emits a signal.
 */
void AIChatAssistant::slotCheckCompile()
{
    if(txsInstance->buildManager.busyRunningCommands()) return;
    m_compileTimer->stop();

    QString result="operation:failed. No log file available";
    // loadLog shows a message box if there is no file to compile, e.g. all documents have been closed
    const QString compileFileName=txsInstance->documents.getTemporaryCompileFileName();
    if(!compileFileName.isEmpty() && txsInstance->loadLog()){
        LatexLogModel *model=txsInstance->outputView->getLogWidget()->getLogModel();
        QList<LatexLogEntry> entries;
        for(int i=0;i<model->count();++i){
            entries<<model->at(i);
        }
        const bool logUpdated=QFileInfo(txsInstance->findLogFile()).lastModified()!=m_logTimeBeforeCompile;
        result=compileReport(entries,QFileInfo(compileFileName).absolutePath(),logUpdated);
    }
    addToolResultMessage(m_compileToolCall,result);
    updateConversationForChatview();
    processPendingToolCalls();
}
/*!
 * \brief summarize errors and warnings of a compilation for the LLM, bad boxes are left out
 * \param entries log entries
 * \param baseDir file names are given relative to this directory
 * \param logUpdated false if the compilation has not written the log file
 */
QString AIChatAssistant::compileReport(const QList<LatexLogEntry> &entries, const QString &baseDir, bool logUpdated)
{
    const int maxEntries=50;
    QStringList errors,warnings;
    for(const LatexLogEntry &entry:entries){
        if(entry.type!=LT_ERROR && entry.type!=LT_WARNING) continue;
        QString location;
        if(!entry.file.isEmpty()){
            location=QDir(baseDir).relativeFilePath(entry.file);
        }
        if(entry.oldline>0){
            // 0-based like the editing tools
            location+=QString(" line %1").arg(entry.oldline-1);
        }
        const bool isError=entry.type==LT_ERROR;
        (isError ? errors : warnings)<<QString("%1: %2: %3").arg(isError ? "error" : "warning",location.trimmed(),entry.message.simplified());
    }

    QString status;
    if(!logUpdated){
        status="operation:unknown. The log file was not updated by this compilation, the messages may be outdated.";
    }else if(!errors.isEmpty()){
        status="operation:failed. Compilation has errors.";
    }else{
        status="operation:success. Compilation finished.";
    }
    QStringList report{status+QString(" %1 error(s), %2 warning(s)").arg(errors.size()).arg(warnings.size())};
    const QStringList messages=errors+warnings;
    if(!messages.isEmpty()){
        report<<"Line numbers are 0-based."<<messages.mid(0,maxEntries);
    }
    if(messages.size()>maxEntries){
        report<<QString("%1 more message(s) omitted, see get_log.").arg(messages.size()-maxEntries);
    }
    return report.join('\n');
}

/*!
 * \brief return arguments for tool function, e.g. line number for set_cursor
 * Assumes integer arguments only
 * \param parameter
 * \return
 */
QMap<QString, int> AIChatAssistant::retrieveToolArguments(const QString &parameter)
{
    QJsonDocument doc=QJsonDocument::fromJson(parameter.toUtf8());
    QJsonObject obj=doc.object();
    QMap<QString, int> args;
    for(auto it=obj.begin();it!=obj.end();++it){
        if(it.value().isString()){
            QString val=it.value().toString();
            bool ok;
            int ival=val.toInt(&ok);
            if(ok){
                args[it.key()]=ival;
            }else{
                args[it.key()]=-1;
            }
        } else {
            args[it.key()]=it.value().toInt(-1);
        }
    }
    return args;
}
/*!
 * \brief return arguments for tool function, e.g. text
 * Assumes string arguments only
 * \param parameter
 * \return
 */
QMap<QString, QString> AIChatAssistant::retrieveToolArgumentsString(const QString &parameter)
{
    QJsonDocument doc=QJsonDocument::fromJson(parameter.toUtf8());
    QJsonObject obj=doc.object();
    QMap<QString, QString> args;
    for(auto it=obj.begin();it!=obj.end();++it){
        args[it.key()]=it.value().toString();
    }
    return args;
}
/*!
 * \brief register functions as tools for AI provider
 */
void AIChatAssistant::registerToolFunctions()
{
    m_toolFunctions<<ToolFunction{"get_filename","Get the name of the current file","",[this](QString input) { return this->tfGetFilename(); }};
    m_toolFunctions<<ToolFunction{"get_list_of_docs","Get the names of all files which are included in the current project","",[this](QString input) { return this->tfGetListFiles(); }};
    m_toolFunctions<<ToolFunction{"get_selection","Get selected text","",[this](QString input) { return this->tfGetSelection(); }};
    m_toolFunctions<<ToolFunction{"get_text","Get text of current document, either complete or from startLine to endLine (both included). First line has number 0.",
                                    "startLine:first line to return, default is the first line of the document\nendLine:last line to return, default is the last line of the document",[](QString input) { return tfGetText(txsInstance->currentEditor(),input); }};
    m_toolFunctions<<ToolFunction{"replace_text","Replace old_text with new_text in current document. old_text is matched exactly (including whitespace and line breaks). Nothing is changed if the number of occurrences differs from expected_count.",
                                    "*old_text:text to be replaced\n*new_text:replacement text, empty to delete old_text\nexpected_count:number of occurrences to be replaced, 1 or more, default 1",[](QString input) { return tfReplaceText(txsInstance->currentEditor(),input); }};
    m_toolFunctions<<ToolFunction{"replace_range","Replace complete lines from start_line through end_line in the current document with new_text. Line numbers are 0-based and inclusive. Line breaks in new_text are preserved.",
                                    "*start_line:first line to replace\n*end_line:last line to replace\n*new_text:replacement text, empty to delete the selected lines",[](QString input) { return tfReplaceRange(txsInstance->currentEditor(),input); }};
    m_toolFunctions<<ToolFunction{"insert","Insert new_text directly before or after anchor_text in current document. anchor_text is matched exactly and must occur exactly once. Line breaks are not added automatically.",
                                    "*anchor_text:existing text which marks the insert position\n*new_text:text to insert\n*position:either before or after",[](QString input) { return tfInsert(txsInstance->currentEditor(),input); }};
    m_toolFunctions<<ToolFunction{"undo","Undo the last editing steps of the current document. Each replace_text or insert call is one step. Edits made by the user are undone as well.",
                                    "steps:number of steps to undo, default 1",[](QString input) { return tfUndo(txsInstance->currentEditor(),input); }};
    // example for function with arguments, e.g. to set cursor position
    // arguments are given as single string "arg:descript\narg2:desc2". "*arg:desc" means required argument, "arg:desc" means optional argument
    m_toolFunctions<<ToolFunction{"set_cursor","Set cursor to given line","*line:line number to put cursor\ncolumn:column number to put cursor",[this](QString input) { return this->tfSetCursor(input); }};
    m_toolFunctions<<ToolFunction{"get_cursor_position","Get the line number and column number of current cursor. Anchor line and anchor column as well","",[this](QString input) { return this->tfGetCursorPosition(); }};
    m_toolFunctions<<ToolFunction{"set_selection","Select text from start to end position. If column is not given assume start of line of starting position, end of line for ending position. First line has number 0, first column has number 0.",
                                    "*startLine:line number to start selection\nstartColumn:start column number for selection\nendLine:line number to end selection\nendColumn:end column number for selection",[this](QString input) { return this->tfSetSelection(input); }};
    m_toolFunctions<<ToolFunction{"get_line_length","Get length of a given line","*line:line number for which line length is wanted",[this](QString input) { return this->tfGetLineLength(input); }};
    m_toolFunctions<<ToolFunction{"get_number_lines","Get number of lines of current document","",[this](QString input) { return this->tfGetNumberLines(input); }};
    m_toolFunctions<<ToolFunction{"find_text","Find text in current document and return first position (line,column,length) after the current cursor position. The result is also selected with the current cursor.","*text:search text\nwithinCurrentSelection:true is search is limited to current selected text",[this](QString input) { return this->tfFindText(input); }};
    m_toolFunctions<<ToolFunction{"find_regexp","Find regular expression in current document and return first position (line,column,length) after the current cursor position. The result is also selected with the current cursor. Submatches are also returned","*text:search text that contains a regular expression\nwithinCurrentSelection:true is search is limited to current selected text",[this](QString input) { return this->tfFindText(input,true); }};
    m_toolFunctions<<ToolFunction{"replace_selected_text","Replace selected text with given text. If no text is selected, insert given text at current cursor position","*text:text to replace with",[this](QString input) { return this->tfReplaceSelectedText(input); }};
    // compile and log read
    m_toolFunctions<<ToolFunction{"compile","Compile the current LaTeX file, wait until it has finished and return errors and warnings. Line numbers are 0-based.","",[this](QString input) { return this->tfCompileFile(); }};
    m_toolFunctions<<ToolFunction{"get_log","Get the log of the last LaTeX compilation of the current file.","",[this](QString input) { return this->tfGetLog(); }};
}
/*!
 * \brief load query favourites from file
 */
void AIChatAssistant::loadFavourites()
{
    QString fn=config->configBaseDir+"/ai_conversation/favourites.json";
    QFile file(fn);
    if(file.open(QIODevice::ReadOnly)){
        QByteArray data=file.readAll();
        QJsonDocument doc=QJsonDocument::fromJson(data);
        QJsonObject obj=doc.object();
        QJsonArray ja_favourites=obj["favourites"].toArray();
        foreach(const QJsonValue &val,ja_favourites){
            QJsonObject jo=val.toObject();
            FavouriteQuery fq;
            fq.title=jo["title"].toString();
            fq.query=jo["query"].toString();
            m_favouriteQueries.append(fq);
        }
    }
    updateFavouriteMenu();
}

/*!
 * \brief save all favourites to a file for later reuse
 * Use simple json format
 */
void AIChatAssistant::storeFavourites()
{
    QString fn=config->configBaseDir+"/ai_conversation/favourites.json";
    QJsonObject dd;
    QJsonArray ja_favourites;
    foreach(FavouriteQuery fq,m_favouriteQueries){
        QJsonObject jo_favourite;
        jo_favourite["title"]=fq.title;
        jo_favourite["query"]=fq.query;
        ja_favourites.append(jo_favourite);
    }
    dd["favourites"]=ja_favourites;

    QJsonDocument jsonDoc(dd);
    QString data=jsonDoc.toJson();
    writeToFile(fn,data);
}

/*!
 * \brief update Favourite Menu in new chat button
 */
void AIChatAssistant::updateFavouriteMenu()
{
    m_newChatMenu->clear();
    m_newChatMenu->addAction(m_actShow);
    m_newChatMenu->addAction(m_actManageFavourites);
    m_newChatMenu->addSeparator();
    // fill with favourites
    foreach(FavouriteQuery fq,m_favouriteQueries){
        QAction *act=new QAction(fq.title,m_newChatMenu);
        act->setData(fq.query);
        connect(act,&QAction::triggered,[this,act](){
            QString query=act->data().toString();
            clearConversation();
            leEntry->setText(query);
            slotSend();
        });
        m_newChatMenu->addAction(act);
    }
}

/*! TODO
 *  - insert packages
 *  - detect new document/insert all
 *  - add to macros
 *  - modeltree for conversations
 *   + show summary of conversation in titles ?
 */
