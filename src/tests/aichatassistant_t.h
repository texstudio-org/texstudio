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
};

#endif // QT_NO_DEBUG
#endif // Header_AIChatAssistant_T
