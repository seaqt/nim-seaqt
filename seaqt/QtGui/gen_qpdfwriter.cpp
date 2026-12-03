#include <QByteArray>
#include <QChildEvent>
#include <QEvent>
#include <QIODevice>
#include <QMarginsF>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QPageLayout>
#include <QPageRanges>
#include <QPageSize>
#include <QPagedPaintDevice>
#include <QPaintDevice>
#include <QPaintEngine>
#include <QPainter>
#include <QPdfOutputIntent>
#include <QPdfWriter>
#include <QPoint>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <QUuid>
#include <qpdfwriter.h>
#include "gen_qpdfwriter.h"

#ifndef SEAQT_ALIGNED_SIZEOF
#define SEAQT_ALIGNED_SIZEOF 1
#include <cstddef>
#include <new>
template<typename T>
static constexpr std::size_t seaqt_aligned_sizeof() {
	constexpr auto alignment = sizeof(std::max_align_t);
	return (sizeof(T) + alignment - 1) & ~(alignment - 1);
}
#endif

class VirtualQPdfWriter final : public QPdfWriter {
	const QPdfWriter_VTable* vtbl;
public:
	friend void* QPdfWriter_vdata(VirtualQPdfWriter* self);
	friend VirtualQPdfWriter* vdata_QPdfWriter(void* vdata);

	VirtualQPdfWriter(const QPdfWriter_VTable* vtbl, const QString& filename): QPdfWriter(filename), vtbl(vtbl) {}
	VirtualQPdfWriter(const QPdfWriter_VTable* vtbl, QIODevice* device): QPdfWriter(device), vtbl(vtbl) {}

	virtual ~VirtualQPdfWriter() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QPdfWriter::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QPdfWriter_virtualbase_metaObject(const VirtualQPdfWriter* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QPdfWriter::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QPdfWriter_virtualbase_metacast(VirtualQPdfWriter* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QPdfWriter::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QPdfWriter_virtualbase_metacall(VirtualQPdfWriter* self, int param1, int param2, void** param3);

	virtual bool newPage() override {
		if (vtbl->newPage == 0) {
			return QPdfWriter::newPage();
		}

		bool callback_return_value = vtbl->newPage(this);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_newPage(VirtualQPdfWriter* self);

	virtual QPaintEngine* paintEngine() const override {
		if (vtbl->paintEngine == 0) {
			return QPdfWriter::paintEngine();
		}

		QPaintEngine* callback_return_value = vtbl->paintEngine(this);
		return callback_return_value;
	}

	friend QPaintEngine* QPdfWriter_virtualbase_paintEngine(const VirtualQPdfWriter* self);

	virtual int metric(QPaintDevice::PaintDeviceMetric id) const override {
		if (vtbl->metric == 0) {
			return QPdfWriter::metric(id);
		}

		QPaintDevice::PaintDeviceMetric id_ret = id;
		int sigval1 = static_cast<int>(id_ret);
		int callback_return_value = vtbl->metric(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	friend int QPdfWriter_virtualbase_metric(const VirtualQPdfWriter* self, int id);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QPdfWriter::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_event(VirtualQPdfWriter* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QPdfWriter::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_eventFilter(VirtualQPdfWriter* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QPdfWriter::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_timerEvent(VirtualQPdfWriter* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QPdfWriter::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_childEvent(VirtualQPdfWriter* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QPdfWriter::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_customEvent(VirtualQPdfWriter* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QPdfWriter::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_connectNotify(VirtualQPdfWriter* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QPdfWriter::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_disconnectNotify(VirtualQPdfWriter* self, QMetaMethod* signal);

	virtual bool setPageLayout(const QPageLayout& pageLayout) override {
		if (vtbl->setPageLayout == 0) {
			return QPdfWriter::setPageLayout(pageLayout);
		}

		const QPageLayout& pageLayout_ret = pageLayout;
		// Cast returned reference into pointer
		QPageLayout* sigval1 = const_cast<QPageLayout*>(&pageLayout_ret);
		bool callback_return_value = vtbl->setPageLayout(this, sigval1);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_setPageLayout(VirtualQPdfWriter* self, QPageLayout* pageLayout);

	virtual bool setPageSize(const QPageSize& pageSize) override {
		if (vtbl->setPageSize == 0) {
			return QPdfWriter::setPageSize(pageSize);
		}

		const QPageSize& pageSize_ret = pageSize;
		// Cast returned reference into pointer
		QPageSize* sigval1 = const_cast<QPageSize*>(&pageSize_ret);
		bool callback_return_value = vtbl->setPageSize(this, sigval1);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_setPageSize(VirtualQPdfWriter* self, QPageSize* pageSize);

	virtual bool setPageOrientation(QPageLayout::Orientation orientation) override {
		if (vtbl->setPageOrientation == 0) {
			return QPdfWriter::setPageOrientation(orientation);
		}

		QPageLayout::Orientation orientation_ret = orientation;
		int sigval1 = static_cast<int>(orientation_ret);
		bool callback_return_value = vtbl->setPageOrientation(this, sigval1);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_setPageOrientation(VirtualQPdfWriter* self, int orientation);

	virtual bool setPageMargins(const QMarginsF& margins, QPageLayout::Unit units) override {
		if (vtbl->setPageMargins == 0) {
			return QPdfWriter::setPageMargins(margins, units);
		}

		const QMarginsF& margins_ret = margins;
		// Cast returned reference into pointer
		QMarginsF* sigval1 = const_cast<QMarginsF*>(&margins_ret);
		QPageLayout::Unit units_ret = units;
		int sigval2 = static_cast<int>(units_ret);
		bool callback_return_value = vtbl->setPageMargins(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QPdfWriter_virtualbase_setPageMargins(VirtualQPdfWriter* self, QMarginsF* margins, int units);

	virtual void setPageRanges(const QPageRanges& ranges) override {
		if (vtbl->setPageRanges == 0) {
			QPdfWriter::setPageRanges(ranges);
			return;
		}

		const QPageRanges& ranges_ret = ranges;
		// Cast returned reference into pointer
		QPageRanges* sigval1 = const_cast<QPageRanges*>(&ranges_ret);
		vtbl->setPageRanges(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_setPageRanges(VirtualQPdfWriter* self, QPageRanges* ranges);

	virtual int devType() const override {
		if (vtbl->devType == 0) {
			return QPdfWriter::devType();
		}

		int callback_return_value = vtbl->devType(this);
		return static_cast<int>(callback_return_value);
	}

	friend int QPdfWriter_virtualbase_devType(const VirtualQPdfWriter* self);

	virtual void initPainter(QPainter* painter) const override {
		if (vtbl->initPainter == 0) {
			QPdfWriter::initPainter(painter);
			return;
		}

		QPainter* sigval1 = painter;
		vtbl->initPainter(this, sigval1);
	}

	friend void QPdfWriter_virtualbase_initPainter(const VirtualQPdfWriter* self, QPainter* painter);

	virtual QPaintDevice* redirected(QPoint* offset) const override {
		if (vtbl->redirected == 0) {
			return QPdfWriter::redirected(offset);
		}

		QPoint* sigval1 = offset;
		QPaintDevice* callback_return_value = vtbl->redirected(this, sigval1);
		return callback_return_value;
	}

	friend QPaintDevice* QPdfWriter_virtualbase_redirected(const VirtualQPdfWriter* self, QPoint* offset);

	virtual QPainter* sharedPainter() const override {
		if (vtbl->sharedPainter == 0) {
			return QPdfWriter::sharedPainter();
		}

		QPainter* callback_return_value = vtbl->sharedPainter(this);
		return callback_return_value;
	}

	friend QPainter* QPdfWriter_virtualbase_sharedPainter(const VirtualQPdfWriter* self);

	// Wrappers to allow calling protected methods:
	friend QObject* QPdfWriter_protectedbase_sender(const VirtualQPdfWriter* self);
	friend int QPdfWriter_protectedbase_senderSignalIndex(const VirtualQPdfWriter* self);
	friend int QPdfWriter_protectedbase_receivers(const VirtualQPdfWriter* self, const char* signal);
	friend bool QPdfWriter_protectedbase_isSignalConnected(const VirtualQPdfWriter* self, QMetaMethod* signal);
	friend double QPdfWriter_protectedbase_getDecodedMetricF(const VirtualQPdfWriter* self, int metricA, int metricB);
};

VirtualQPdfWriter* QPdfWriter_new_filename(const QPdfWriter_VTable* vtbl, size_t vdata, struct seaqt_string filename) {
	QString filename_QString = QString::fromUtf8(filename.data, filename.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQPdfWriter>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQPdfWriter(vtbl, filename_QString) : nullptr;
}

VirtualQPdfWriter* QPdfWriter_new_device(const QPdfWriter_VTable* vtbl, size_t vdata, QIODevice* device) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQPdfWriter>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQPdfWriter(vtbl, device) : nullptr;
}

void QPdfWriter_virtbase(QPdfWriter* src, QObject** outptr_QObject, QPagedPaintDevice** outptr_QPagedPaintDevice) {
	*outptr_QObject = static_cast<QObject*>(src);
	*outptr_QPagedPaintDevice = static_cast<QPagedPaintDevice*>(src);
}

QMetaObject* QPdfWriter_metaObject(const QPdfWriter* self) {
	return (QMetaObject*) self->metaObject();
}

void* QPdfWriter_metacast(QPdfWriter* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QPdfWriter_metacall(QPdfWriter* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QPdfWriter_tr_s(const char* s) {
	QString _ret = QPdfWriter::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QPdfWriter_setPdfVersion(QPdfWriter* self, int version) {
	self->setPdfVersion(static_cast<QPagedPaintDevice::PdfVersion>(version));
}

int QPdfWriter_pdfVersion(const QPdfWriter* self) {
	QPagedPaintDevice::PdfVersion _ret = self->pdfVersion();
	return static_cast<int>(_ret);
}

struct seaqt_string QPdfWriter_title(const QPdfWriter* self) {
	QString _ret = self->title();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QPdfWriter_setTitle(QPdfWriter* self, struct seaqt_string title) {
	QString title_QString = QString::fromUtf8(title.data, title.len);
	self->setTitle(title_QString);
}

struct seaqt_string QPdfWriter_creator(const QPdfWriter* self) {
	QString _ret = self->creator();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QPdfWriter_setCreator(QPdfWriter* self, struct seaqt_string creator) {
	QString creator_QString = QString::fromUtf8(creator.data, creator.len);
	self->setCreator(creator_QString);
}

QUuid* QPdfWriter_documentId(const QPdfWriter* self) {
	return new QUuid(self->documentId());
}

void QPdfWriter_setDocumentId(QPdfWriter* self, QUuid* documentId) {
	self->setDocumentId(*documentId);
}

struct seaqt_string QPdfWriter_author(const QPdfWriter* self) {
	QString _ret = self->author();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QPdfWriter_setAuthor(QPdfWriter* self, struct seaqt_string author) {
	QString author_QString = QString::fromUtf8(author.data, author.len);
	self->setAuthor(author_QString);
}

bool QPdfWriter_newPage(QPdfWriter* self) {
	return self->newPage();
}

void QPdfWriter_setResolution(QPdfWriter* self, int resolution) {
	self->setResolution(static_cast<int>(resolution));
}

int QPdfWriter_resolution(const QPdfWriter* self) {
	return self->resolution();
}

void QPdfWriter_setDocumentXmpMetadata(QPdfWriter* self, struct seaqt_string xmpMetadata) {
	QByteArray xmpMetadata_QByteArray(xmpMetadata.data, xmpMetadata.len);
	self->setDocumentXmpMetadata(xmpMetadata_QByteArray);
}

struct seaqt_string QPdfWriter_documentXmpMetadata(const QPdfWriter* self) {
	QByteArray _qb = self->documentXmpMetadata();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QPdfWriter_addFileAttachment_fileName_data(QPdfWriter* self, struct seaqt_string fileName, struct seaqt_string data) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QByteArray data_QByteArray(data.data, data.len);
	self->addFileAttachment(fileName_QString, data_QByteArray);
}

int QPdfWriter_colorModel(const QPdfWriter* self) {
	QPdfWriter::ColorModel _ret = self->colorModel();
	return static_cast<int>(_ret);
}

void QPdfWriter_setColorModel(QPdfWriter* self, int model) {
	self->setColorModel(static_cast<QPdfWriter::ColorModel>(model));
}

QPdfOutputIntent* QPdfWriter_outputIntent(const QPdfWriter* self) {
	return new QPdfOutputIntent(self->outputIntent());
}

void QPdfWriter_setOutputIntent(QPdfWriter* self, QPdfOutputIntent* intent) {
	self->setOutputIntent(*intent);
}

struct seaqt_string QPdfWriter_tr_s_c(const char* s, const char* c) {
	QString _ret = QPdfWriter::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPdfWriter_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QPdfWriter::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QPdfWriter_addFileAttachment_fileName_data_mimeType(QPdfWriter* self, struct seaqt_string fileName, struct seaqt_string data, struct seaqt_string mimeType) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QByteArray data_QByteArray(data.data, data.len);
	QString mimeType_QString = QString::fromUtf8(mimeType.data, mimeType.len);
	self->addFileAttachment(fileName_QString, data_QByteArray, mimeType_QString);
}

const QMetaObject* QPdfWriter_staticMetaObject() { return &QPdfWriter::staticMetaObject; }
void* QPdfWriter_vdata(VirtualQPdfWriter* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQPdfWriter>()); }
VirtualQPdfWriter* vdata_QPdfWriter(void* vdata) { return reinterpret_cast<VirtualQPdfWriter*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQPdfWriter>()); }

QMetaObject* QPdfWriter_virtualbase_metaObject(const VirtualQPdfWriter* self) {

	return (QMetaObject*) self->QPdfWriter::metaObject();
}

void* QPdfWriter_virtualbase_metacast(VirtualQPdfWriter* self, const char* param1) {

	return self->QPdfWriter::qt_metacast(param1);
}

int QPdfWriter_virtualbase_metacall(VirtualQPdfWriter* self, int param1, int param2, void** param3) {

	return self->QPdfWriter::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

bool QPdfWriter_virtualbase_newPage(VirtualQPdfWriter* self) {

	return self->QPdfWriter::newPage();
}

QPaintEngine* QPdfWriter_virtualbase_paintEngine(const VirtualQPdfWriter* self) {

	return self->QPdfWriter::paintEngine();
}

int QPdfWriter_virtualbase_metric(const VirtualQPdfWriter* self, int id) {

	return self->QPdfWriter::metric(static_cast<VirtualQPdfWriter::PaintDeviceMetric>(id));
}

bool QPdfWriter_virtualbase_event(VirtualQPdfWriter* self, QEvent* event) {

	return self->QPdfWriter::event(event);
}

bool QPdfWriter_virtualbase_eventFilter(VirtualQPdfWriter* self, QObject* watched, QEvent* event) {

	return self->QPdfWriter::eventFilter(watched, event);
}

void QPdfWriter_virtualbase_timerEvent(VirtualQPdfWriter* self, QTimerEvent* event) {

	self->QPdfWriter::timerEvent(event);
}

void QPdfWriter_virtualbase_childEvent(VirtualQPdfWriter* self, QChildEvent* event) {

	self->QPdfWriter::childEvent(event);
}

void QPdfWriter_virtualbase_customEvent(VirtualQPdfWriter* self, QEvent* event) {

	self->QPdfWriter::customEvent(event);
}

void QPdfWriter_virtualbase_connectNotify(VirtualQPdfWriter* self, QMetaMethod* signal) {

	self->QPdfWriter::connectNotify(*signal);
}

void QPdfWriter_virtualbase_disconnectNotify(VirtualQPdfWriter* self, QMetaMethod* signal) {

	self->QPdfWriter::disconnectNotify(*signal);
}

bool QPdfWriter_virtualbase_setPageLayout(VirtualQPdfWriter* self, QPageLayout* pageLayout) {

	return self->QPdfWriter::setPageLayout(*pageLayout);
}

bool QPdfWriter_virtualbase_setPageSize(VirtualQPdfWriter* self, QPageSize* pageSize) {

	return self->QPdfWriter::setPageSize(*pageSize);
}

bool QPdfWriter_virtualbase_setPageOrientation(VirtualQPdfWriter* self, int orientation) {

	return self->QPdfWriter::setPageOrientation(static_cast<QPageLayout::Orientation>(orientation));
}

bool QPdfWriter_virtualbase_setPageMargins(VirtualQPdfWriter* self, QMarginsF* margins, int units) {

	return self->QPdfWriter::setPageMargins(*margins, static_cast<QPageLayout::Unit>(units));
}

void QPdfWriter_virtualbase_setPageRanges(VirtualQPdfWriter* self, QPageRanges* ranges) {

	self->QPdfWriter::setPageRanges(*ranges);
}

int QPdfWriter_virtualbase_devType(const VirtualQPdfWriter* self) {

	return self->QPdfWriter::devType();
}

void QPdfWriter_virtualbase_initPainter(const VirtualQPdfWriter* self, QPainter* painter) {

	self->QPdfWriter::initPainter(painter);
}

QPaintDevice* QPdfWriter_virtualbase_redirected(const VirtualQPdfWriter* self, QPoint* offset) {

	return self->QPdfWriter::redirected(offset);
}

QPainter* QPdfWriter_virtualbase_sharedPainter(const VirtualQPdfWriter* self) {

	return self->QPdfWriter::sharedPainter();
}

QObject* QPdfWriter_protectedbase_sender(const VirtualQPdfWriter* self) {
	return self->QPdfWriter::sender();
}

int QPdfWriter_protectedbase_senderSignalIndex(const VirtualQPdfWriter* self) {
	return self->QPdfWriter::senderSignalIndex();
}

int QPdfWriter_protectedbase_receivers(const VirtualQPdfWriter* self, const char* signal) {
	return self->QPdfWriter::receivers(signal);
}

bool QPdfWriter_protectedbase_isSignalConnected(const VirtualQPdfWriter* self, QMetaMethod* signal) {
	return self->QPdfWriter::isSignalConnected(*signal);
}

double QPdfWriter_protectedbase_getDecodedMetricF(const VirtualQPdfWriter* self, int metricA, int metricB) {
	return self->QPdfWriter::getDecodedMetricF(static_cast<VirtualQPdfWriter::PaintDeviceMetric>(metricA), static_cast<VirtualQPdfWriter::PaintDeviceMetric>(metricB));
}

void QPdfWriter_delete(QPdfWriter* self) {
	delete self;
}

