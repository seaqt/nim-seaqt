#include <QChildEvent>
#include <QEvent>
#include <QImage>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QPixmap>
#include <QQmlImageProviderBase>
#include <QQuickAsyncImageProvider>
#include <QQuickImageProvider>
#include <QQuickImageResponse>
#include <QQuickTextureFactory>
#include <QQuickWindow>
#include <QSGTexture>
#include <QSize>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <qquickimageprovider.h>
#include "gen_qquickimageprovider.h"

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

class VirtualQQuickTextureFactory final : public QQuickTextureFactory {
	const QQuickTextureFactory_VTable* vtbl;
public:
	friend void* QQuickTextureFactory_vdata(VirtualQQuickTextureFactory* self);
	friend VirtualQQuickTextureFactory* vdata_QQuickTextureFactory(void* vdata);

	VirtualQQuickTextureFactory(const QQuickTextureFactory_VTable* vtbl): QQuickTextureFactory(), vtbl(vtbl) {}

	virtual ~VirtualQQuickTextureFactory() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQuickTextureFactory::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQuickTextureFactory_virtualbase_metaObject(const VirtualQQuickTextureFactory* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQuickTextureFactory::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQuickTextureFactory_virtualbase_metacast(VirtualQQuickTextureFactory* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQuickTextureFactory::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQuickTextureFactory_virtualbase_metacall(VirtualQQuickTextureFactory* self, int param1, int param2, void** param3);

	virtual QSGTexture* createTexture(QQuickWindow* window) const override {
		if (vtbl->createTexture == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		QQuickWindow* sigval1 = window;
		QSGTexture* callback_return_value = vtbl->createTexture(this, sigval1);
		return callback_return_value;
	}

	virtual QSize textureSize() const override {
		if (vtbl->textureSize == 0) {
			return QSize(); // Pure virtual, there is no base we can call
		}

		QSize* callback_return_value = vtbl->textureSize(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual int textureByteCount() const override {
		if (vtbl->textureByteCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->textureByteCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QImage image() const override {
		if (vtbl->image == 0) {
			return QQuickTextureFactory::image();
		}

		QImage* callback_return_value = vtbl->image(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QImage* QQuickTextureFactory_virtualbase_image(const VirtualQQuickTextureFactory* self);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQuickTextureFactory::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQuickTextureFactory_virtualbase_event(VirtualQQuickTextureFactory* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQuickTextureFactory::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQuickTextureFactory_virtualbase_eventFilter(VirtualQQuickTextureFactory* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQuickTextureFactory::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQuickTextureFactory_virtualbase_timerEvent(VirtualQQuickTextureFactory* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQuickTextureFactory::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQuickTextureFactory_virtualbase_childEvent(VirtualQQuickTextureFactory* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQuickTextureFactory::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQuickTextureFactory_virtualbase_customEvent(VirtualQQuickTextureFactory* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQuickTextureFactory::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQuickTextureFactory_virtualbase_connectNotify(VirtualQQuickTextureFactory* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQuickTextureFactory::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQuickTextureFactory_virtualbase_disconnectNotify(VirtualQQuickTextureFactory* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQuickTextureFactory_protectedbase_sender(const VirtualQQuickTextureFactory* self);
	friend int QQuickTextureFactory_protectedbase_senderSignalIndex(const VirtualQQuickTextureFactory* self);
	friend int QQuickTextureFactory_protectedbase_receivers(const VirtualQQuickTextureFactory* self, const char* signal);
	friend bool QQuickTextureFactory_protectedbase_isSignalConnected(const VirtualQQuickTextureFactory* self, QMetaMethod* signal);
};

VirtualQQuickTextureFactory* QQuickTextureFactory_new(const QQuickTextureFactory_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQuickTextureFactory>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQuickTextureFactory(vtbl) : nullptr;
}

void QQuickTextureFactory_virtbase(QQuickTextureFactory* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QQuickTextureFactory_metaObject(const QQuickTextureFactory* self) {
	return (QMetaObject*) self->metaObject();
}

void* QQuickTextureFactory_metacast(QQuickTextureFactory* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QQuickTextureFactory_metacall(QQuickTextureFactory* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQuickTextureFactory_tr_s(const char* s) {
	QString _ret = QQuickTextureFactory::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QSGTexture* QQuickTextureFactory_createTexture(const QQuickTextureFactory* self, QQuickWindow* window) {
	return self->createTexture(window);
}

QSize* QQuickTextureFactory_textureSize(const QQuickTextureFactory* self) {
	return new QSize(self->textureSize());
}

int QQuickTextureFactory_textureByteCount(const QQuickTextureFactory* self) {
	return self->textureByteCount();
}

QImage* QQuickTextureFactory_image(const QQuickTextureFactory* self) {
	return new QImage(self->image());
}

QQuickTextureFactory* QQuickTextureFactory_textureFactoryForImage(QImage* image) {
	return QQuickTextureFactory::textureFactoryForImage(*image);
}

struct seaqt_string QQuickTextureFactory_tr_s_c(const char* s, const char* c) {
	QString _ret = QQuickTextureFactory::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQuickTextureFactory_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QQuickTextureFactory::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QQuickTextureFactory_staticMetaObject() { return &QQuickTextureFactory::staticMetaObject; }
void* QQuickTextureFactory_vdata(VirtualQQuickTextureFactory* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQuickTextureFactory>()); }
VirtualQQuickTextureFactory* vdata_QQuickTextureFactory(void* vdata) { return reinterpret_cast<VirtualQQuickTextureFactory*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQuickTextureFactory>()); }

QMetaObject* QQuickTextureFactory_virtualbase_metaObject(const VirtualQQuickTextureFactory* self) {

	return (QMetaObject*) self->QQuickTextureFactory::metaObject();
}

void* QQuickTextureFactory_virtualbase_metacast(VirtualQQuickTextureFactory* self, const char* param1) {

	return self->QQuickTextureFactory::qt_metacast(param1);
}

int QQuickTextureFactory_virtualbase_metacall(VirtualQQuickTextureFactory* self, int param1, int param2, void** param3) {

	return self->QQuickTextureFactory::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

QImage* QQuickTextureFactory_virtualbase_image(const VirtualQQuickTextureFactory* self) {

	return new QImage(self->QQuickTextureFactory::image());
}

bool QQuickTextureFactory_virtualbase_event(VirtualQQuickTextureFactory* self, QEvent* event) {

	return self->QQuickTextureFactory::event(event);
}

bool QQuickTextureFactory_virtualbase_eventFilter(VirtualQQuickTextureFactory* self, QObject* watched, QEvent* event) {

	return self->QQuickTextureFactory::eventFilter(watched, event);
}

void QQuickTextureFactory_virtualbase_timerEvent(VirtualQQuickTextureFactory* self, QTimerEvent* event) {

	self->QQuickTextureFactory::timerEvent(event);
}

void QQuickTextureFactory_virtualbase_childEvent(VirtualQQuickTextureFactory* self, QChildEvent* event) {

	self->QQuickTextureFactory::childEvent(event);
}

void QQuickTextureFactory_virtualbase_customEvent(VirtualQQuickTextureFactory* self, QEvent* event) {

	self->QQuickTextureFactory::customEvent(event);
}

void QQuickTextureFactory_virtualbase_connectNotify(VirtualQQuickTextureFactory* self, QMetaMethod* signal) {

	self->QQuickTextureFactory::connectNotify(*signal);
}

void QQuickTextureFactory_virtualbase_disconnectNotify(VirtualQQuickTextureFactory* self, QMetaMethod* signal) {

	self->QQuickTextureFactory::disconnectNotify(*signal);
}

QObject* QQuickTextureFactory_protectedbase_sender(const VirtualQQuickTextureFactory* self) {
	return self->QQuickTextureFactory::sender();
}

int QQuickTextureFactory_protectedbase_senderSignalIndex(const VirtualQQuickTextureFactory* self) {
	return self->QQuickTextureFactory::senderSignalIndex();
}

int QQuickTextureFactory_protectedbase_receivers(const VirtualQQuickTextureFactory* self, const char* signal) {
	return self->QQuickTextureFactory::receivers(signal);
}

bool QQuickTextureFactory_protectedbase_isSignalConnected(const VirtualQQuickTextureFactory* self, QMetaMethod* signal) {
	return self->QQuickTextureFactory::isSignalConnected(*signal);
}

void QQuickTextureFactory_delete(QQuickTextureFactory* self) {
	delete self;
}

class VirtualQQuickImageResponse final : public QQuickImageResponse {
	const QQuickImageResponse_VTable* vtbl;
public:
	friend void* QQuickImageResponse_vdata(VirtualQQuickImageResponse* self);
	friend VirtualQQuickImageResponse* vdata_QQuickImageResponse(void* vdata);

	VirtualQQuickImageResponse(const QQuickImageResponse_VTable* vtbl): QQuickImageResponse(), vtbl(vtbl) {}

	virtual ~VirtualQQuickImageResponse() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQuickImageResponse::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQuickImageResponse_virtualbase_metaObject(const VirtualQQuickImageResponse* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQuickImageResponse::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQuickImageResponse_virtualbase_metacast(VirtualQQuickImageResponse* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQuickImageResponse::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQuickImageResponse_virtualbase_metacall(VirtualQQuickImageResponse* self, int param1, int param2, void** param3);

	virtual QQuickTextureFactory* textureFactory() const override {
		if (vtbl->textureFactory == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		QQuickTextureFactory* callback_return_value = vtbl->textureFactory(this);
		return callback_return_value;
	}

	virtual QString errorString() const override {
		if (vtbl->errorString == 0) {
			return QQuickImageResponse::errorString();
		}

		struct seaqt_string callback_return_value = vtbl->errorString(this);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QQuickImageResponse_virtualbase_errorString(const VirtualQQuickImageResponse* self);

	virtual void cancel() override {
		if (vtbl->cancel == 0) {
			QQuickImageResponse::cancel();
			return;
		}

		vtbl->cancel(this);
	}

	friend void QQuickImageResponse_virtualbase_cancel(VirtualQQuickImageResponse* self);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQuickImageResponse::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQuickImageResponse_virtualbase_event(VirtualQQuickImageResponse* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQuickImageResponse::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQuickImageResponse_virtualbase_eventFilter(VirtualQQuickImageResponse* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQuickImageResponse::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQuickImageResponse_virtualbase_timerEvent(VirtualQQuickImageResponse* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQuickImageResponse::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQuickImageResponse_virtualbase_childEvent(VirtualQQuickImageResponse* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQuickImageResponse::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQuickImageResponse_virtualbase_customEvent(VirtualQQuickImageResponse* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQuickImageResponse::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQuickImageResponse_virtualbase_connectNotify(VirtualQQuickImageResponse* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQuickImageResponse::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQuickImageResponse_virtualbase_disconnectNotify(VirtualQQuickImageResponse* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQuickImageResponse_protectedbase_sender(const VirtualQQuickImageResponse* self);
	friend int QQuickImageResponse_protectedbase_senderSignalIndex(const VirtualQQuickImageResponse* self);
	friend int QQuickImageResponse_protectedbase_receivers(const VirtualQQuickImageResponse* self, const char* signal);
	friend bool QQuickImageResponse_protectedbase_isSignalConnected(const VirtualQQuickImageResponse* self, QMetaMethod* signal);
};

VirtualQQuickImageResponse* QQuickImageResponse_new(const QQuickImageResponse_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQuickImageResponse>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQuickImageResponse(vtbl) : nullptr;
}

void QQuickImageResponse_virtbase(QQuickImageResponse* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QQuickImageResponse_metaObject(const QQuickImageResponse* self) {
	return (QMetaObject*) self->metaObject();
}

void* QQuickImageResponse_metacast(QQuickImageResponse* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QQuickImageResponse_metacall(QQuickImageResponse* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQuickImageResponse_tr_s(const char* s) {
	QString _ret = QQuickImageResponse::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QQuickTextureFactory* QQuickImageResponse_textureFactory(const QQuickImageResponse* self) {
	return self->textureFactory();
}

struct seaqt_string QQuickImageResponse_errorString(const QQuickImageResponse* self) {
	QString _ret = self->errorString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QQuickImageResponse_cancel(QQuickImageResponse* self) {
	self->cancel();
}

void QQuickImageResponse_finished(QQuickImageResponse* self) {
	self->finished();
}

void QQuickImageResponse_connect_finished(QQuickImageResponse* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t)) {
	QQuickImageResponse::connect(self, static_cast<void (QQuickImageResponse::*)()>(&QQuickImageResponse::finished), self, [callback, release = seaqt::release_callback{slot,release}]() {
			callback(release.slot);
	});
}

struct seaqt_string QQuickImageResponse_tr_s_c(const char* s, const char* c) {
	QString _ret = QQuickImageResponse::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQuickImageResponse_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QQuickImageResponse::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QQuickImageResponse_staticMetaObject() { return &QQuickImageResponse::staticMetaObject; }
void* QQuickImageResponse_vdata(VirtualQQuickImageResponse* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQuickImageResponse>()); }
VirtualQQuickImageResponse* vdata_QQuickImageResponse(void* vdata) { return reinterpret_cast<VirtualQQuickImageResponse*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQuickImageResponse>()); }

QMetaObject* QQuickImageResponse_virtualbase_metaObject(const VirtualQQuickImageResponse* self) {

	return (QMetaObject*) self->QQuickImageResponse::metaObject();
}

void* QQuickImageResponse_virtualbase_metacast(VirtualQQuickImageResponse* self, const char* param1) {

	return self->QQuickImageResponse::qt_metacast(param1);
}

int QQuickImageResponse_virtualbase_metacall(VirtualQQuickImageResponse* self, int param1, int param2, void** param3) {

	return self->QQuickImageResponse::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQuickImageResponse_virtualbase_errorString(const VirtualQQuickImageResponse* self) {

	QString _ret = self->QQuickImageResponse::errorString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QQuickImageResponse_virtualbase_cancel(VirtualQQuickImageResponse* self) {

	self->QQuickImageResponse::cancel();
}

bool QQuickImageResponse_virtualbase_event(VirtualQQuickImageResponse* self, QEvent* event) {

	return self->QQuickImageResponse::event(event);
}

bool QQuickImageResponse_virtualbase_eventFilter(VirtualQQuickImageResponse* self, QObject* watched, QEvent* event) {

	return self->QQuickImageResponse::eventFilter(watched, event);
}

void QQuickImageResponse_virtualbase_timerEvent(VirtualQQuickImageResponse* self, QTimerEvent* event) {

	self->QQuickImageResponse::timerEvent(event);
}

void QQuickImageResponse_virtualbase_childEvent(VirtualQQuickImageResponse* self, QChildEvent* event) {

	self->QQuickImageResponse::childEvent(event);
}

void QQuickImageResponse_virtualbase_customEvent(VirtualQQuickImageResponse* self, QEvent* event) {

	self->QQuickImageResponse::customEvent(event);
}

void QQuickImageResponse_virtualbase_connectNotify(VirtualQQuickImageResponse* self, QMetaMethod* signal) {

	self->QQuickImageResponse::connectNotify(*signal);
}

void QQuickImageResponse_virtualbase_disconnectNotify(VirtualQQuickImageResponse* self, QMetaMethod* signal) {

	self->QQuickImageResponse::disconnectNotify(*signal);
}

QObject* QQuickImageResponse_protectedbase_sender(const VirtualQQuickImageResponse* self) {
	return self->QQuickImageResponse::sender();
}

int QQuickImageResponse_protectedbase_senderSignalIndex(const VirtualQQuickImageResponse* self) {
	return self->QQuickImageResponse::senderSignalIndex();
}

int QQuickImageResponse_protectedbase_receivers(const VirtualQQuickImageResponse* self, const char* signal) {
	return self->QQuickImageResponse::receivers(signal);
}

bool QQuickImageResponse_protectedbase_isSignalConnected(const VirtualQQuickImageResponse* self, QMetaMethod* signal) {
	return self->QQuickImageResponse::isSignalConnected(*signal);
}

void QQuickImageResponse_delete(QQuickImageResponse* self) {
	delete self;
}

class VirtualQQuickImageProvider final : public QQuickImageProvider {
	const QQuickImageProvider_VTable* vtbl;
public:
	friend void* QQuickImageProvider_vdata(VirtualQQuickImageProvider* self);
	friend VirtualQQuickImageProvider* vdata_QQuickImageProvider(void* vdata);

	VirtualQQuickImageProvider(const QQuickImageProvider_VTable* vtbl, QQmlImageProviderBase::ImageType type): QQuickImageProvider(type), vtbl(vtbl) {}
	VirtualQQuickImageProvider(const QQuickImageProvider_VTable* vtbl, QQmlImageProviderBase::ImageType type, QQmlImageProviderBase::Flags flags): QQuickImageProvider(type, flags), vtbl(vtbl) {}

	virtual ~VirtualQQuickImageProvider() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQuickImageProvider::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQuickImageProvider_virtualbase_metaObject(const VirtualQQuickImageProvider* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQuickImageProvider::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQuickImageProvider_virtualbase_metacast(VirtualQQuickImageProvider* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQuickImageProvider::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQuickImageProvider_virtualbase_metacall(VirtualQQuickImageProvider* self, int param1, int param2, void** param3);

	virtual QQmlImageProviderBase::ImageType imageType() const override {
		if (vtbl->imageType == 0) {
			return QQuickImageProvider::imageType();
		}

		int callback_return_value = vtbl->imageType(this);
		return static_cast<QQmlImageProviderBase::ImageType>(callback_return_value);
	}

	friend int QQuickImageProvider_virtualbase_imageType(const VirtualQQuickImageProvider* self);

	virtual QQmlImageProviderBase::Flags flags() const override {
		if (vtbl->flags == 0) {
			return QQuickImageProvider::flags();
		}

		int callback_return_value = vtbl->flags(this);
		return static_cast<QQmlImageProviderBase::Flags>(callback_return_value);
	}

	friend int QQuickImageProvider_virtualbase_flags(const VirtualQQuickImageProvider* self);

	virtual QImage requestImage(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestImage == 0) {
			return QQuickImageProvider::requestImage(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QImage* callback_return_value = vtbl->requestImage(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QImage* QQuickImageProvider_virtualbase_requestImage(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual QPixmap requestPixmap(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestPixmap == 0) {
			return QQuickImageProvider::requestPixmap(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QPixmap* callback_return_value = vtbl->requestPixmap(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QPixmap* QQuickImageProvider_virtualbase_requestPixmap(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual QQuickTextureFactory* requestTexture(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestTexture == 0) {
			return QQuickImageProvider::requestTexture(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QQuickTextureFactory* callback_return_value = vtbl->requestTexture(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend QQuickTextureFactory* QQuickImageProvider_virtualbase_requestTexture(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQuickImageProvider::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQuickImageProvider_virtualbase_event(VirtualQQuickImageProvider* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQuickImageProvider::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQuickImageProvider_virtualbase_eventFilter(VirtualQQuickImageProvider* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQuickImageProvider::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQuickImageProvider_virtualbase_timerEvent(VirtualQQuickImageProvider* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQuickImageProvider::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQuickImageProvider_virtualbase_childEvent(VirtualQQuickImageProvider* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQuickImageProvider::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQuickImageProvider_virtualbase_customEvent(VirtualQQuickImageProvider* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQuickImageProvider::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQuickImageProvider_virtualbase_connectNotify(VirtualQQuickImageProvider* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQuickImageProvider::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQuickImageProvider_virtualbase_disconnectNotify(VirtualQQuickImageProvider* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQuickImageProvider_protectedbase_sender(const VirtualQQuickImageProvider* self);
	friend int QQuickImageProvider_protectedbase_senderSignalIndex(const VirtualQQuickImageProvider* self);
	friend int QQuickImageProvider_protectedbase_receivers(const VirtualQQuickImageProvider* self, const char* signal);
	friend bool QQuickImageProvider_protectedbase_isSignalConnected(const VirtualQQuickImageProvider* self, QMetaMethod* signal);
};

VirtualQQuickImageProvider* QQuickImageProvider_new_type(const QQuickImageProvider_VTable* vtbl, size_t vdata, int type) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQuickImageProvider>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQuickImageProvider(vtbl, static_cast<QQmlImageProviderBase::ImageType>(type)) : nullptr;
}

VirtualQQuickImageProvider* QQuickImageProvider_new_type_flags(const QQuickImageProvider_VTable* vtbl, size_t vdata, int type, int flags) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQuickImageProvider>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQuickImageProvider(vtbl, static_cast<QQmlImageProviderBase::ImageType>(type), static_cast<QQmlImageProviderBase::Flags>(flags)) : nullptr;
}

void QQuickImageProvider_virtbase(QQuickImageProvider* src, QQmlImageProviderBase** outptr_QQmlImageProviderBase) {
	*outptr_QQmlImageProviderBase = static_cast<QQmlImageProviderBase*>(src);
}

QMetaObject* QQuickImageProvider_metaObject(const QQuickImageProvider* self) {
	return (QMetaObject*) self->metaObject();
}

void* QQuickImageProvider_metacast(QQuickImageProvider* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QQuickImageProvider_metacall(QQuickImageProvider* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQuickImageProvider_tr_s(const char* s) {
	QString _ret = QQuickImageProvider::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QQuickImageProvider_imageType(const QQuickImageProvider* self) {
	QQmlImageProviderBase::ImageType _ret = self->imageType();
	return static_cast<int>(_ret);
}

int QQuickImageProvider_flags(const QQuickImageProvider* self) {
	QQmlImageProviderBase::Flags _ret = self->flags();
	return static_cast<int>(_ret);
}

QImage* QQuickImageProvider_requestImage(QQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	return new QImage(self->requestImage(id_QString, size, *requestedSize));
}

QPixmap* QQuickImageProvider_requestPixmap(QQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	return new QPixmap(self->requestPixmap(id_QString, size, *requestedSize));
}

QQuickTextureFactory* QQuickImageProvider_requestTexture(QQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	return self->requestTexture(id_QString, size, *requestedSize);
}

struct seaqt_string QQuickImageProvider_tr_s_c(const char* s, const char* c) {
	QString _ret = QQuickImageProvider::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQuickImageProvider_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QQuickImageProvider::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QQuickImageProvider_staticMetaObject() { return &QQuickImageProvider::staticMetaObject; }
void* QQuickImageProvider_vdata(VirtualQQuickImageProvider* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQuickImageProvider>()); }
VirtualQQuickImageProvider* vdata_QQuickImageProvider(void* vdata) { return reinterpret_cast<VirtualQQuickImageProvider*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQuickImageProvider>()); }

QMetaObject* QQuickImageProvider_virtualbase_metaObject(const VirtualQQuickImageProvider* self) {

	return (QMetaObject*) self->QQuickImageProvider::metaObject();
}

void* QQuickImageProvider_virtualbase_metacast(VirtualQQuickImageProvider* self, const char* param1) {

	return self->QQuickImageProvider::qt_metacast(param1);
}

int QQuickImageProvider_virtualbase_metacall(VirtualQQuickImageProvider* self, int param1, int param2, void** param3) {

	return self->QQuickImageProvider::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

int QQuickImageProvider_virtualbase_imageType(const VirtualQQuickImageProvider* self) {

	VirtualQQuickImageProvider::ImageType _ret = self->QQuickImageProvider::imageType();
	return static_cast<int>(_ret);
}

int QQuickImageProvider_virtualbase_flags(const VirtualQQuickImageProvider* self) {

	VirtualQQuickImageProvider::Flags _ret = self->QQuickImageProvider::flags();
	return static_cast<int>(_ret);
}

QImage* QQuickImageProvider_virtualbase_requestImage(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return new QImage(self->QQuickImageProvider::requestImage(id_QString, size, *requestedSize));
}

QPixmap* QQuickImageProvider_virtualbase_requestPixmap(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return new QPixmap(self->QQuickImageProvider::requestPixmap(id_QString, size, *requestedSize));
}

QQuickTextureFactory* QQuickImageProvider_virtualbase_requestTexture(VirtualQQuickImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return self->QQuickImageProvider::requestTexture(id_QString, size, *requestedSize);
}

bool QQuickImageProvider_virtualbase_event(VirtualQQuickImageProvider* self, QEvent* event) {

	return self->QQuickImageProvider::event(event);
}

bool QQuickImageProvider_virtualbase_eventFilter(VirtualQQuickImageProvider* self, QObject* watched, QEvent* event) {

	return self->QQuickImageProvider::eventFilter(watched, event);
}

void QQuickImageProvider_virtualbase_timerEvent(VirtualQQuickImageProvider* self, QTimerEvent* event) {

	self->QQuickImageProvider::timerEvent(event);
}

void QQuickImageProvider_virtualbase_childEvent(VirtualQQuickImageProvider* self, QChildEvent* event) {

	self->QQuickImageProvider::childEvent(event);
}

void QQuickImageProvider_virtualbase_customEvent(VirtualQQuickImageProvider* self, QEvent* event) {

	self->QQuickImageProvider::customEvent(event);
}

void QQuickImageProvider_virtualbase_connectNotify(VirtualQQuickImageProvider* self, QMetaMethod* signal) {

	self->QQuickImageProvider::connectNotify(*signal);
}

void QQuickImageProvider_virtualbase_disconnectNotify(VirtualQQuickImageProvider* self, QMetaMethod* signal) {

	self->QQuickImageProvider::disconnectNotify(*signal);
}

QObject* QQuickImageProvider_protectedbase_sender(const VirtualQQuickImageProvider* self) {
	return self->QQuickImageProvider::sender();
}

int QQuickImageProvider_protectedbase_senderSignalIndex(const VirtualQQuickImageProvider* self) {
	return self->QQuickImageProvider::senderSignalIndex();
}

int QQuickImageProvider_protectedbase_receivers(const VirtualQQuickImageProvider* self, const char* signal) {
	return self->QQuickImageProvider::receivers(signal);
}

bool QQuickImageProvider_protectedbase_isSignalConnected(const VirtualQQuickImageProvider* self, QMetaMethod* signal) {
	return self->QQuickImageProvider::isSignalConnected(*signal);
}

void QQuickImageProvider_delete(QQuickImageProvider* self) {
	delete self;
}

class VirtualQQuickAsyncImageProvider final : public QQuickAsyncImageProvider {
	const QQuickAsyncImageProvider_VTable* vtbl;
public:
	friend void* QQuickAsyncImageProvider_vdata(VirtualQQuickAsyncImageProvider* self);
	friend VirtualQQuickAsyncImageProvider* vdata_QQuickAsyncImageProvider(void* vdata);

	VirtualQQuickAsyncImageProvider(const QQuickAsyncImageProvider_VTable* vtbl): QQuickAsyncImageProvider(), vtbl(vtbl) {}

	virtual ~VirtualQQuickAsyncImageProvider() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QQuickImageResponse* requestImageResponse(const QString& id, const QSize& requestedSize) override {
		if (vtbl->requestImageResponse == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval2 = const_cast<QSize*>(&requestedSize_ret);
		QQuickImageResponse* callback_return_value = vtbl->requestImageResponse(this, sigval1, sigval2);
		return callback_return_value;
	}

	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQuickAsyncImageProvider::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQuickAsyncImageProvider_virtualbase_metaObject(const VirtualQQuickAsyncImageProvider* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQuickAsyncImageProvider::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQuickAsyncImageProvider_virtualbase_metacast(VirtualQQuickAsyncImageProvider* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQuickAsyncImageProvider::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQuickAsyncImageProvider_virtualbase_metacall(VirtualQQuickAsyncImageProvider* self, int param1, int param2, void** param3);

	virtual QQmlImageProviderBase::ImageType imageType() const override {
		if (vtbl->imageType == 0) {
			return QQuickAsyncImageProvider::imageType();
		}

		int callback_return_value = vtbl->imageType(this);
		return static_cast<QQmlImageProviderBase::ImageType>(callback_return_value);
	}

	friend int QQuickAsyncImageProvider_virtualbase_imageType(const VirtualQQuickAsyncImageProvider* self);

	virtual QQmlImageProviderBase::Flags flags() const override {
		if (vtbl->flags == 0) {
			return QQuickAsyncImageProvider::flags();
		}

		int callback_return_value = vtbl->flags(this);
		return static_cast<QQmlImageProviderBase::Flags>(callback_return_value);
	}

	friend int QQuickAsyncImageProvider_virtualbase_flags(const VirtualQQuickAsyncImageProvider* self);

	virtual QImage requestImage(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestImage == 0) {
			return QQuickAsyncImageProvider::requestImage(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QImage* callback_return_value = vtbl->requestImage(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QImage* QQuickAsyncImageProvider_virtualbase_requestImage(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual QPixmap requestPixmap(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestPixmap == 0) {
			return QQuickAsyncImageProvider::requestPixmap(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QPixmap* callback_return_value = vtbl->requestPixmap(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QPixmap* QQuickAsyncImageProvider_virtualbase_requestPixmap(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual QQuickTextureFactory* requestTexture(const QString& id, QSize* size, const QSize& requestedSize) override {
		if (vtbl->requestTexture == 0) {
			return QQuickAsyncImageProvider::requestTexture(id, size, requestedSize);
		}

		const QString id_ret = id;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray id_b = id_ret.toUtf8();
		struct seaqt_string id_ms;
		id_ms.len = id_b.length();
		id_ms.data = static_cast<char*>(malloc(id_ms.len));
		memcpy(id_ms.data, id_b.data(), id_ms.len);
		struct seaqt_string sigval1 = id_ms;
		QSize* sigval2 = size;
		const QSize& requestedSize_ret = requestedSize;
		// Cast returned reference into pointer
		QSize* sigval3 = const_cast<QSize*>(&requestedSize_ret);
		QQuickTextureFactory* callback_return_value = vtbl->requestTexture(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend QQuickTextureFactory* QQuickAsyncImageProvider_virtualbase_requestTexture(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQuickAsyncImageProvider::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQuickAsyncImageProvider_virtualbase_event(VirtualQQuickAsyncImageProvider* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQuickAsyncImageProvider::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQuickAsyncImageProvider_virtualbase_eventFilter(VirtualQQuickAsyncImageProvider* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQuickAsyncImageProvider::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQuickAsyncImageProvider_virtualbase_timerEvent(VirtualQQuickAsyncImageProvider* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQuickAsyncImageProvider::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQuickAsyncImageProvider_virtualbase_childEvent(VirtualQQuickAsyncImageProvider* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQuickAsyncImageProvider::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQuickAsyncImageProvider_virtualbase_customEvent(VirtualQQuickAsyncImageProvider* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQuickAsyncImageProvider::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQuickAsyncImageProvider_virtualbase_connectNotify(VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQuickAsyncImageProvider::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQuickAsyncImageProvider_virtualbase_disconnectNotify(VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQuickAsyncImageProvider_protectedbase_sender(const VirtualQQuickAsyncImageProvider* self);
	friend int QQuickAsyncImageProvider_protectedbase_senderSignalIndex(const VirtualQQuickAsyncImageProvider* self);
	friend int QQuickAsyncImageProvider_protectedbase_receivers(const VirtualQQuickAsyncImageProvider* self, const char* signal);
	friend bool QQuickAsyncImageProvider_protectedbase_isSignalConnected(const VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal);
};

VirtualQQuickAsyncImageProvider* QQuickAsyncImageProvider_new(const QQuickAsyncImageProvider_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQuickAsyncImageProvider>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQuickAsyncImageProvider(vtbl) : nullptr;
}

void QQuickAsyncImageProvider_virtbase(QQuickAsyncImageProvider* src, QQuickImageProvider** outptr_QQuickImageProvider) {
	*outptr_QQuickImageProvider = static_cast<QQuickImageProvider*>(src);
}

QQuickImageResponse* QQuickAsyncImageProvider_requestImageResponse(QQuickAsyncImageProvider* self, struct seaqt_string id, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	return self->requestImageResponse(id_QString, *requestedSize);
}

void* QQuickAsyncImageProvider_vdata(VirtualQQuickAsyncImageProvider* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQuickAsyncImageProvider>()); }
VirtualQQuickAsyncImageProvider* vdata_QQuickAsyncImageProvider(void* vdata) { return reinterpret_cast<VirtualQQuickAsyncImageProvider*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQuickAsyncImageProvider>()); }

QMetaObject* QQuickAsyncImageProvider_virtualbase_metaObject(const VirtualQQuickAsyncImageProvider* self) {

	return (QMetaObject*) self->QQuickAsyncImageProvider::metaObject();
}

void* QQuickAsyncImageProvider_virtualbase_metacast(VirtualQQuickAsyncImageProvider* self, const char* param1) {

	return self->QQuickAsyncImageProvider::qt_metacast(param1);
}

int QQuickAsyncImageProvider_virtualbase_metacall(VirtualQQuickAsyncImageProvider* self, int param1, int param2, void** param3) {

	return self->QQuickAsyncImageProvider::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

int QQuickAsyncImageProvider_virtualbase_imageType(const VirtualQQuickAsyncImageProvider* self) {

	VirtualQQuickAsyncImageProvider::ImageType _ret = self->QQuickAsyncImageProvider::imageType();
	return static_cast<int>(_ret);
}

int QQuickAsyncImageProvider_virtualbase_flags(const VirtualQQuickAsyncImageProvider* self) {

	VirtualQQuickAsyncImageProvider::Flags _ret = self->QQuickAsyncImageProvider::flags();
	return static_cast<int>(_ret);
}

QImage* QQuickAsyncImageProvider_virtualbase_requestImage(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return new QImage(self->QQuickAsyncImageProvider::requestImage(id_QString, size, *requestedSize));
}

QPixmap* QQuickAsyncImageProvider_virtualbase_requestPixmap(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return new QPixmap(self->QQuickAsyncImageProvider::requestPixmap(id_QString, size, *requestedSize));
}

QQuickTextureFactory* QQuickAsyncImageProvider_virtualbase_requestTexture(VirtualQQuickAsyncImageProvider* self, struct seaqt_string id, QSize* size, QSize* requestedSize) {
	QString id_QString = QString::fromUtf8(id.data, id.len);

	return self->QQuickAsyncImageProvider::requestTexture(id_QString, size, *requestedSize);
}

bool QQuickAsyncImageProvider_virtualbase_event(VirtualQQuickAsyncImageProvider* self, QEvent* event) {

	return self->QQuickAsyncImageProvider::event(event);
}

bool QQuickAsyncImageProvider_virtualbase_eventFilter(VirtualQQuickAsyncImageProvider* self, QObject* watched, QEvent* event) {

	return self->QQuickAsyncImageProvider::eventFilter(watched, event);
}

void QQuickAsyncImageProvider_virtualbase_timerEvent(VirtualQQuickAsyncImageProvider* self, QTimerEvent* event) {

	self->QQuickAsyncImageProvider::timerEvent(event);
}

void QQuickAsyncImageProvider_virtualbase_childEvent(VirtualQQuickAsyncImageProvider* self, QChildEvent* event) {

	self->QQuickAsyncImageProvider::childEvent(event);
}

void QQuickAsyncImageProvider_virtualbase_customEvent(VirtualQQuickAsyncImageProvider* self, QEvent* event) {

	self->QQuickAsyncImageProvider::customEvent(event);
}

void QQuickAsyncImageProvider_virtualbase_connectNotify(VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal) {

	self->QQuickAsyncImageProvider::connectNotify(*signal);
}

void QQuickAsyncImageProvider_virtualbase_disconnectNotify(VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal) {

	self->QQuickAsyncImageProvider::disconnectNotify(*signal);
}

QObject* QQuickAsyncImageProvider_protectedbase_sender(const VirtualQQuickAsyncImageProvider* self) {
	return self->QQuickAsyncImageProvider::sender();
}

int QQuickAsyncImageProvider_protectedbase_senderSignalIndex(const VirtualQQuickAsyncImageProvider* self) {
	return self->QQuickAsyncImageProvider::senderSignalIndex();
}

int QQuickAsyncImageProvider_protectedbase_receivers(const VirtualQQuickAsyncImageProvider* self, const char* signal) {
	return self->QQuickAsyncImageProvider::receivers(signal);
}

bool QQuickAsyncImageProvider_protectedbase_isSignalConnected(const VirtualQQuickAsyncImageProvider* self, QMetaMethod* signal) {
	return self->QQuickAsyncImageProvider::isSignalConnected(*signal);
}

void QQuickAsyncImageProvider_delete(QQuickAsyncImageProvider* self) {
	delete self;
}

