#ifndef Header_AIChatAssistant_T
#define Header_AIChatAssistant_T
#ifndef QT_NO_DEBUG

#include "mostQtHeaders.h"
#include "aichatassistant.h"
#include "qeditor.h"
#include "qdocument.h"
#include "testutil.h"
#include "texstudio.h"
#include <QtTest/QtTest>
#include <QTcpServer>
#include <QTcpSocket>
#include <memory>

class AIChatAssistantTest: public QObject{
	Q_OBJECT
private slots:
	void streamDeltaText_data() {
		QTest::addColumn<QStringList>("reads");
		QTest::addColumn<QString>("text");

		QTest::newRow("openai") << QStringList({
				"data: {\"choices\":[{\"delta\":{\"content\":\"Hel\"}}]}\n\n"
				"data: {\"choices\":[{\"delta\":{\"content\":\"lo\"}}]}\n\ndata: [DONE]\n\n"})
			<< "Hello";
		QTest::newRow("openai event split across reads") << QStringList({
				"data: {\"choices\":[{\"delta\":{\"content\":\"Hel\"}}]}\n\ndata: {\"choi",
				"ces\":[{\"delta\":{\"content\":\"lo\"}}]}\r\n\r",
				"\ndata: [DONE]\n\n"})
			<< "Hello";
		QTest::newRow("anthropic") << QStringList({
				"event: message_start\ndata: {\"type\":\"message_start\",\"message\":{}}\n\n"
				"event: content_block_delta\ndata: {\"type\":\"content_block_delta\",\"index\":0,\"delta\":{\"type\":\"text_delta\",\"text\":\"Hel\"}}\n\n",
				"event: content_block_delta\ndata: {\"type\":\"content_block_delta\",\"index\":0,\"delta\":{\"type\":\"text_delta\",\"text\":\"lo\"}}\n\n"
				"event: message_stop\ndata: {\"type\":\"message_stop\"}\n\n"})
			<< "Hello";
	}

	void streamDeltaText() {
		QFETCH(QStringList, reads);
		QFETCH(QString, text);
		QString result;
		llm::SseParser parser;
		const llm::SseCallback onEvent=[&result](const llm::SseEvent &ev){
			result+=AIChatAssistant::streamDeltaText(ev.data);
		};
		for(const QString &read:reads){
			const QByteArray bytes=read.toUtf8();
			parser.feed(std::string_view(bytes.constData(),static_cast<size_t>(bytes.size())),onEvent);
		}
		parser.finish(onEvent);
		QEQUAL(result,text);
	}

	void toolCallText() {
		QEQUAL(AIChatAssistant::toolCallText("get_filename", "{}", ""), "🔧 get_filename()");
		QEQUAL(AIChatAssistant::toolCallText("get_text", "{\"startLine\":1}", "a\nb"), "🔧 get_text({\"startLine\":1}) → a b");
		const QString longText(200, 'x');
		QEQUAL(AIChatAssistant::toolCallText("insert", longText, longText),
		       "🔧 insert(" + longText.left(60) + "…) → " + longText.left(80) + "…");
	}

	void streamedAnswerAndStop() {
		const QJsonObject user{{"role","user"},{"content","q"}};
		const QJsonObject call{{"role","assistant"},{"content",""},{"tool_calls",QJsonArray{QJsonObject{{"id","1"}}}}};
		const QJsonObject result{{"role","tool"},{"tool_call_id","1"},{"content","r"}};

		QJsonArray messages{user,call,result};
		AIChatAssistant::setStreamedAnswer(messages,"");
		QVERIFY(messages.size()==3);
		AIChatAssistant::setStreamedAnswer(messages,"Hel");
		AIChatAssistant::setStreamedAnswer(messages,"Hello");
		QVERIFY(messages.size()==4);
		QCOMPARE(messages[2].toObject(),result);
		QEQUAL(messages[3].toObject()["content"].toString(),"Hello");

		// stop after a tool call: keep the call, close the turn
		AIChatAssistant::removeStoppedTurn(messages,"stopped");
		QVERIFY(messages.size()==4);
		QEQUAL(messages[3].toObject()["content"].toString(),"stopped");

		// stop before any tool call: drop partial answer and question
		messages=QJsonArray{user};
		AIChatAssistant::setStreamedAnswer(messages,"Hel");
		AIChatAssistant::removeStoppedTurn(messages,"stopped");
		QVERIFY(messages.isEmpty());
	}

    void editTools() {
		QEditor editor(nullptr);
		editor.setText("one\ntwo two\nthree", false);
		QDocument *doc=editor.document();
		auto content=[doc](){ return QStringList(doc->textLines()).join('\n'); };

		QEQUAL(AIChatAssistant::tfGetText(&editor, "{\"startLine\":1,\"endLine\":\"2\"}"), "two two\nthree");
		QVERIFY(AIChatAssistant::tfGetText(&editor, "{\"startLine\":2,\"endLine\":1}").startsWith("operation:failed"));

		QVERIFY(AIChatAssistant::tfReplaceText(&editor, "{\"old_text\":\"two\",\"new_text\":\"2\"}").contains("found 2"));
		QVERIFY(AIChatAssistant::tfReplaceText(&editor, "{\"old_text\":\"four\",\"new_text\":\"4\"}").contains("found 0"));
		QEQUAL(content(), "one\ntwo two\nthree");

		AIChatAssistant::tfReplaceText(&editor, "{\"old_text\":\"two\",\"new_text\":\"2\",\"expected_count\":2}");
		QEQUAL(content(), "one\n2 2\nthree");
		AIChatAssistant::tfReplaceText(&editor, "{\"old_text\":\"2\\nthr\",\"new_text\":\"\"}");
		QEQUAL(content(), "one\n2 ee");
		{
			QEditor rangeEditor(nullptr);
			rangeEditor.setText("one\n2 ee\nthree", false);
            QString result=AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":1,\"end_line\":1,\"new_text\":\"replaced\\nblock\"}");
            QEQUAL(result, "operation:success. Replaced lines 1-1.");
            QEQUAL(rangeEditor.text(), "one\nreplaced\nblock\nthree");
			QVERIFY(AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":4,\"end_line\":4,\"new_text\":\"x\"}").startsWith("operation:failed"));
			AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":1,\"end_line\":2,\"new_text\":\"\"}");
            QEQUAL(rangeEditor.text(), "one\nthree");
		}
		AIChatAssistant::tfInsert(&editor, "{\"anchor_text\":\"one\\n\",\"new_text\":\"a\\n\",\"position\":\"after\"}");
		QEQUAL(content(), "one\na\n2 ee");
		AIChatAssistant::tfInsert(&editor, "{\"anchor_text\":\"one\",\"new_text\":\"zero \",\"position\":\"before\"}");
		QEQUAL(content(), "zero one\na\n2 ee");

		AIChatAssistant::tfUndo(&editor, "{}");
		QEQUAL(content(), "one\na\n2 ee");
		AIChatAssistant::tfUndo(&editor, "{\"steps\":3}");
		QEQUAL(content(), "one\ntwo two\nthree");
		QVERIFY(AIChatAssistant::tfUndo(&editor, "").startsWith("operation:failed"));
	}

	void invalidSplitterRatio() {
		ConfigManager *config=dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());
		QVERIFY(config);
		const qreal oldSplitter=config->ai_splitter;
		config->ai_splitter=qQNaN(); // as stored by older versions
		{
			AIChatAssistant assistant;
		}
		// never shown, so the splitter has no sizes to store
		QVERIFY(qIsNaN(config->ai_splitter));
		config->ai_splitter=0.4;
		{
			AIChatAssistant assistant;
		}
		QVERIFY(!qIsNaN(config->ai_splitter));
		config->ai_splitter=oldSplitter;
	}

	void compileReport() {
		QList<LatexLogEntry> entries;
		entries << LatexLogEntry("/doc/main.tex", LT_WARNING, 3, 1, "Reference undefined")
		        << LatexLogEntry("/doc/main.tex", LT_BADBOX, 4, 2, "Overfull")
		        << LatexLogEntry("/doc/sub/a.tex", LT_ERROR, 1, 3, "Undefined control sequence");
		QEQUAL(AIChatAssistant::compileReport(entries, "/doc", true),
		       "operation:failed. Compilation has errors. 1 error(s), 1 warning(s)\nLine numbers are 0-based.\n"
		       "error: sub/a.tex line 0: Undefined control sequence\nwarning: main.tex line 2: Reference undefined");
		QEQUAL(AIChatAssistant::compileReport({}, "/doc", true), "operation:success. Compilation finished. 0 error(s), 0 warning(s)");
		QVERIFY(AIChatAssistant::compileReport(entries, "/doc", false).startsWith("operation:unknown"));

		entries.clear();
		for (int i = 0; i < 52; i++) entries << LatexLogEntry("/doc/main.tex", LT_WARNING, 1, i, "w");
		const QString report = AIChatAssistant::compileReport(entries, "/doc", true);
		QCOMPARE(report.count("warning: "), 50);
		QVERIFY(report.endsWith("2 more message(s) omitted, see get_log."));
	}

	void toolCalls_data() {
		QTest::addColumn<QString>("path");
		QTest::addColumn<bool>("stream");

		QTest::newRow("anthropic") << "/v1/messages" << false;
		QTest::newRow("anthropic, streamed") << "/v1/messages" << true;
		QTest::newRow("openai") << "/v1/chat/completions" << false;
		QTest::newRow("openai, streamed") << "/v1/chat/completions" << true;
	}

	// the AI answers with a text and two tool calls, then with a text only. Afterwards a second question is asked.
	void toolCalls() {
		QFETCH(QString, path);
		QFETCH(bool, stream);
		const bool anthropic=path.endsWith("/messages");

		QList<QByteArray> answers;
		if(anthropic && stream){
			answers << event("{'type':'content_block_start','index':0,'content_block':{'type':'thinking','thinking':'','signature':''}}")
			         + event("{'type':'content_block_delta','index':0,'delta':{'type':'thinking_delta','thinking':'Hm'}}")
			         + event("{'type':'content_block_delta','index':0,'delta':{'type':'signature_delta','signature':'abc'}}")
			         + event("{'type':'content_block_start','index':1,'content_block':{'type':'text','text':''}}")
			         + event("{'type':'content_block_delta','index':1,'delta':{'type':'text_delta','text':'I check.'}}")
			         + event("{'type':'content_block_start','index':2,'content_block':{'type':'tool_use','id':'t1','name':'get_filename','input':{}}}")
			         + event("{'type':'content_block_start','index':3,'content_block':{'type':'tool_use','id':'t2','name':'unknown','input':{}}}")
			         + event("{'type':'content_block_delta','index':3,'delta':{'type':'input_json_delta','partial_json':'{\\\"line\\\":'}}")
			         + event("{'type':'content_block_delta','index':3,'delta':{'type':'input_json_delta','partial_json':'\\\"5\\\"}'}}")
			         + event("{'type':'message_stop'}")
			        << event("{'type':'content_block_start','index':0,'content_block':{'type':'text','text':''}}")
			         + event("{'type':'content_block_delta','index':0,'delta':{'type':'text_delta','text':'Done.'}}")
			         + event("{'type':'message_stop'}");
		}else if(anthropic){
			answers << json("{'type':'message','role':'assistant','stop_reason':'tool_use','content':["
			                "{'type':'thinking','thinking':'Hm','signature':'abc'},{'type':'text','text':'I check.'},"
			                "{'type':'tool_use','id':'t1','name':'get_filename','input':{}},"
			                "{'type':'tool_use','id':'t2','name':'unknown','input':{'line':'5'}}]}")
			        << json("{'type':'message','role':'assistant','stop_reason':'end_turn','content':[{'type':'text','text':'Done.'}]}");
		}else if(stream){
			answers << event("{'choices':[{'delta':{'content':'I check.'}}]}")
			         + event("{'choices':[{'delta':{'tool_calls':[{'index':0,'id':'t1','function':{'name':'get_filename','arguments':'{}'}}]}}]}")
			         + event("{'choices':[{'delta':{'tool_calls':[{'index':1,'id':'t2','function':{'name':'unknown','arguments':'{\\\"line\\\":'}}]}}]}")
			         + event("{'choices':[{'delta':{'tool_calls':[{'index':1,'function':{'arguments':'\\\"5\\\"}'}}]}}]}")
			         + "data: [DONE]\n\n"
			        << event("{'choices':[{'delta':{'content':'Done.'}}]}") + "data: [DONE]\n\n";
		}else{
			answers << json("{'choices':[{'finish_reason':'tool_calls','message':{'role':'assistant','content':'I check.','tool_calls':["
			                "{'id':'t1','type':'function','function':{'name':'get_filename','arguments':'{}'}},"
			                "{'id':'t2','type':'function','function':{'name':'unknown','arguments':'{\\\"line\\\":\\\"5\\\"}'}}]}}]}")
			        << json("{'choices':[{'finish_reason':'stop','message':{'role':'assistant','content':'Done.'}}]}");
		}
		answers << answers[1];

		// minimal http server, stores the requests
		QList<QJsonObject> requests;
		QTcpServer server;
		QVERIFY(server.listen(QHostAddress::LocalHost));
		connect(&server,&QTcpServer::newConnection,&server,[&](){
			QTcpSocket *socket=server.nextPendingConnection();
			auto received=std::make_shared<QByteArray>();
			connect(socket,&QTcpSocket::readyRead,socket,[&,socket,received](){
				received->append(socket->readAll());
				const int headerEnd=received->indexOf("\r\n\r\n");
				if(headerEnd<0) return;
				const QRegularExpression re("content-length: *(\\d+)",QRegularExpression::CaseInsensitiveOption);
				const int length=re.match(QString::fromLatin1(received->left(headerEnd))).captured(1).toInt();
				if(received->size()<headerEnd+4+length) return;
				requests << QJsonDocument::fromJson(received->mid(headerEnd+4)).object();
				const QByteArray answer=answers.value(requests.size()-1);
				socket->write("HTTP/1.1 200 OK\r\nConnection: close\r\nContent-Type: "+QByteArray(stream?"text/event-stream":"application/json")
				              +"\r\nContent-Length: "+QByteArray::number(answer.size())+"\r\n\r\n"+answer);
				socket->disconnectFromHost();
			});
		});

		ConfigManager *config=dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());
		QVERIFY(config);
		const ConfigBackup backup(config);
		config->ai_provider=3;
		config->ai_apiurl=QString("http://127.0.0.1:%1%2").arg(server.serverPort()).arg(path);
		config->ai_apikey="key";
		config->ai_preferredModel="model";
		config->ai_systemPrompt="Be brief.";
		config->ai_recordConversation=false;
		config->ai_streamResults=stream;
		config->ai_useFunctions=true;

		AIChatAssistant assistant;
		assistant.setQueryText("Question 1");
		assistant.executeQuery();
		QTRY_COMPARE(requests.size(),2);
		QTest::qWait(300); // no further request
		QCOMPARE(requests.size(),2);
		assistant.setQueryText("Question 2");
		assistant.executeQuery();
		QTRY_COMPARE(requests.size(),3);
		QTest::qWait(300);
		QCOMPARE(requests.size(),3);

		for(const QJsonObject &request:requests){
			QVERIFY(!request["tools"].toArray().isEmpty());
		}
		const QJsonArray second=requests[1]["messages"].toArray();
		const QJsonArray third=requests[2]["messages"].toArray();
		if(anthropic){
			for(const QJsonObject &request:requests){
				QCOMPARE(request["system"].toString(),QString("Be brief."));
				QVERIFY(request["tools"].toArray()[0].toObject().contains("input_schema"));
			}
			QCOMPARE(roles(second),QString("user,assistant,user"));
			QCOMPARE(second[1].toObject()["content"].toArray(),
			         QJsonDocument::fromJson(json("[{'type':'thinking','thinking':'Hm','signature':'abc'},{'type':'text','text':'I check.'},"
			                                      "{'type':'tool_use','id':'t1','name':'get_filename','input':{}},"
			                                      "{'type':'tool_use','id':'t2','name':'unknown','input':{'line':'5'}}]")).array());
			const QJsonArray results=second[2].toObject()["content"].toArray();
			QCOMPARE(results.size(),2);
			QCOMPARE(results[0].toObject()["type"].toString(),QString("tool_result"));
			QCOMPARE(results[0].toObject()["tool_use_id"].toString(),QString("t1"));
			QCOMPARE(results[1].toObject()["tool_use_id"].toString(),QString("t2"));
			QCOMPARE(roles(third),QString("user,assistant,user,assistant,user"));
			// the thinking of the first answer is not needed any more
			QCOMPARE(third[1].toObject()["content"].toArray().size(),3);
			QCOMPARE(third[3].toObject()["content"].toArray()[0].toObject()["text"].toString(),QString("Done."));
			QCOMPARE(third[4].toObject()["content"].toString(),QString("Question 2"));
		}else{
			QCOMPARE(roles(second),QString("system,user,assistant,tool,tool"));
			const QJsonObject answer=second[2].toObject();
			QCOMPARE(answer["content"].toString(),QString("I check."));
			QCOMPARE(answer["tool_calls"].toArray().size(),2);
			QCOMPARE(answer["tool_calls"].toArray()[1].toObject()["function"].toObject()["arguments"].toString(),QString("{\"line\":\"5\"}"));
			QCOMPARE(second[3].toObject()["tool_call_id"].toString(),QString("t1"));
			QCOMPARE(second[4].toObject()["tool_call_id"].toString(),QString("t2"));
			QCOMPARE(roles(third),QString("system,user,assistant,tool,tool,assistant,user"));
			QCOMPARE(third[5].toObject()["content"].toString(),QString("Done."));
		}
	}

private:
	// restore the settings at the end of a test, also when it fails
	class ConfigBackup{
	public:
		explicit ConfigBackup(ConfigManager *config):c(config),provider(c->ai_provider),url(c->ai_apiurl),key(c->ai_apikey),
			model(c->ai_preferredModel),prompt(c->ai_systemPrompt),record(c->ai_recordConversation),
			stream(c->ai_streamResults),functions(c->ai_useFunctions){}
		~ConfigBackup(){
			c->ai_provider=provider;
			c->ai_apiurl=url;
			c->ai_apikey=key;
			c->ai_preferredModel=model;
			c->ai_systemPrompt=prompt;
			c->ai_recordConversation=record;
			c->ai_streamResults=stream;
			c->ai_useFunctions=functions;
		}
	private:
		ConfigManager *c;
		int provider;
		QString url,key,model,prompt;
		bool record,stream,functions;
	};
	static QByteArray json(QByteArray text) {
		return text.replace('\'','"');
	}
	static QByteArray event(const QByteArray &text) {
		return "data: "+json(text)+"\n\n";
	}
	static QString roles(const QJsonArray &messages) {
		QStringList result;
		for(const QJsonValue &message:messages){
			result << message.toObject()["role"].toString();
		}
		return result.join(",");
	}
};

#endif // QT_NO_DEBUG
#endif // Header_AIChatAssistant_T
