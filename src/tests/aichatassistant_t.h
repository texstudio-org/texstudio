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
			auto rangeContent=[&rangeEditor](){ return QStringList(rangeEditor.document()->textLines()).join('\n'); };
			QEQUAL(AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":1,\"end_line\":1,\"new_text\":\"replaced\\nblock\"}"), "operation:success. Replaced lines 1-1.");
			QEQUAL(rangeContent(), "one\nreplaced\nblock\nthree");
			QVERIFY(AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":4,\"end_line\":4,\"new_text\":\"x\"}").startsWith("operation:failed"));
			AIChatAssistant::tfReplaceRange(&rangeEditor, "{\"start_line\":1,\"end_line\":2,\"new_text\":\"\"}");
			QEQUAL(rangeContent(), "one\nthree");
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
};

#endif // QT_NO_DEBUG
#endif // Header_AIChatAssistant_T
