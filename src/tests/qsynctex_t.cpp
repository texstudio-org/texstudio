#if !defined(QT_NO_DEBUG) && !defined(NO_POPPLER_PREVIEW)

#include "qsynctex_t.h"
#include "qsynctex.h"
#include "testutil.h"
#include <QtTest/QtTest>

void QSynctexTest::fileNames_data()
{
	QTest::addColumn<QString>("name");

	QTest::newRow("ascii") << "paper";
	QTest::newRow("spaces and dots") << "my paper v1.2";
	QTest::newRow("latin") << QString::fromUtf8("caf\u00e9");
	QTest::newRow("esperanto") << QString::fromUtf8("For\u011dejo");
	QTest::newRow("greek") << QString::fromUtf8("\u03c0\u03c4\u03c5\u03c7\u03b9\u03b1\u03ba\u03ae");
	QTest::newRow("japanese") << QString::fromUtf8("\u8ad6\u6587\u3042");
}

void QSynctexTest::fileNames()
{
	QFETCH(QString, name);

	QTemporaryDir tempDir;
	QVERIFY(tempDir.isValid());
	QDir dir(tempDir.path());
	QVERIFY(dir.mkdir(name));
	QVERIFY(dir.cd(name));

	const QString texName = dir.filePath(name + ".tex");
	QFile tex(texName);
	QVERIFY(tex.open(QFile::WriteOnly));
	tex.close();

	const QString synctexName = dir.filePath(name + ".synctex");
	QFile synctex(synctexName);
	QVERIFY(synctex.open(QFile::WriteOnly));
	synctex.write("SyncTeX Version:1\nInput:1:" + texName.toUtf8() + "\n"
	              "Output:pdf\nMagnification:1000\nUnit:1\nX Offset:0\nY Offset:0\nContent:\n"
	              "{1\n[1,3:4736286,47671295:30000000,42942249,0\n"
	              "(1,3:8799518,9000000:22609920,455111,127431\nx1,3:12000000,9000000\n)\n]\n}1\n"
	              "Postamble:\nCount:4\nPost scriptum:\n");
	synctex.close();

	const QString pdfName = dir.filePath(name + ".pdf");
	QSynctex::Scanner scanner;
	QVERIFY(scanner.load(pdfName));
	QEQUAL(scanner.synctexFilename(), synctexName);

	QSynctex::NodeIterator iter = scanner.editQuery(1, 180, 135);
	QVERIFY(iter.hasNext());
	QEQUAL(scanner.getNameFileInfo(dir, iter.next()).canonicalFilePath(), QFileInfo(texName).canonicalFilePath());

	QSynctex::TeXSyncPoint source(texName, 3, 0);
	QEQUAL(scanner.syncFromTeX(source, pdfName).page, 1);
}

#endif
