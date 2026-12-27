#ifndef Header_QSynctex_T
#define Header_QSynctex_T
#if !defined(QT_NO_DEBUG) && !defined(NO_POPPLER_PREVIEW)

#include "mostQtHeaders.h"

class QSynctexTest: public QObject
{
	Q_OBJECT

private slots:
	void fileNames_data();
	void fileNames();
};

#endif
#endif
