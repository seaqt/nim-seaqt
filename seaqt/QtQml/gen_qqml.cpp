#include <QChildEvent>
#include <QEvent>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QQmlTypeNotAvailable>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <qqml.h>
#include "gen_qqml.h"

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

class VirtualQQmlTypeNotAvailable final : public QQmlTypeNotAvailable {
	const QQmlTypeNotAvailable_VTable* vtbl;
public:
	friend void* QQmlTypeNotAvailable_vdata(VirtualQQmlTypeNotAvailable* self);
	friend VirtualQQmlTypeNotAvailable* vdata_QQmlTypeNotAvailable(void* vdata);

	VirtualQQmlTypeNotAvailable(const QQmlTypeNotAvailable_VTable* vtbl): QQmlTypeNotAvailable(), vtbl(vtbl) {}

	virtual ~VirtualQQmlTypeNotAvailable() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQmlTypeNotAvailable::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQmlTypeNotAvailable_virtualbase_metaObject(const VirtualQQmlTypeNotAvailable* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQmlTypeNotAvailable::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQmlTypeNotAvailable_virtualbase_metacast(VirtualQQmlTypeNotAvailable* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQmlTypeNotAvailable::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQmlTypeNotAvailable_virtualbase_metacall(VirtualQQmlTypeNotAvailable* self, int param1, int param2, void** param3);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQmlTypeNotAvailable::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQmlTypeNotAvailable_virtualbase_event(VirtualQQmlTypeNotAvailable* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQmlTypeNotAvailable::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQmlTypeNotAvailable_virtualbase_eventFilter(VirtualQQmlTypeNotAvailable* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQmlTypeNotAvailable::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQmlTypeNotAvailable_virtualbase_timerEvent(VirtualQQmlTypeNotAvailable* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQmlTypeNotAvailable::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQmlTypeNotAvailable_virtualbase_childEvent(VirtualQQmlTypeNotAvailable* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQmlTypeNotAvailable::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQmlTypeNotAvailable_virtualbase_customEvent(VirtualQQmlTypeNotAvailable* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQmlTypeNotAvailable::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQmlTypeNotAvailable_virtualbase_connectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQmlTypeNotAvailable::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQmlTypeNotAvailable_virtualbase_disconnectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQmlTypeNotAvailable_protectedbase_sender(const VirtualQQmlTypeNotAvailable* self);
	friend int QQmlTypeNotAvailable_protectedbase_senderSignalIndex(const VirtualQQmlTypeNotAvailable* self);
	friend int QQmlTypeNotAvailable_protectedbase_receivers(const VirtualQQmlTypeNotAvailable* self, const char* signal);
	friend bool QQmlTypeNotAvailable_protectedbase_isSignalConnected(const VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);
};

VirtualQQmlTypeNotAvailable* QQmlTypeNotAvailable_new(const QQmlTypeNotAvailable_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQmlTypeNotAvailable>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQmlTypeNotAvailable(vtbl) : nullptr;
}

void QQmlTypeNotAvailable_virtbase(QQmlTypeNotAvailable* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QQmlTypeNotAvailable_metaObject(const QQmlTypeNotAvailable* self) {
	return (QMetaObject*) self->metaObject();
}

void* QQmlTypeNotAvailable_metacast(QQmlTypeNotAvailable* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QQmlTypeNotAvailable_metacall(QQmlTypeNotAvailable* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQmlTypeNotAvailable_tr_s(const char* s) {
	QString _ret = QQmlTypeNotAvailable::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQmlTypeNotAvailable_tr_s_c(const char* s, const char* c) {
	QString _ret = QQmlTypeNotAvailable::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQmlTypeNotAvailable_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QQmlTypeNotAvailable::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QQmlTypeNotAvailable_staticMetaObject() { return &QQmlTypeNotAvailable::staticMetaObject; }
void* QQmlTypeNotAvailable_vdata(VirtualQQmlTypeNotAvailable* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQmlTypeNotAvailable>()); }
VirtualQQmlTypeNotAvailable* vdata_QQmlTypeNotAvailable(void* vdata) { return reinterpret_cast<VirtualQQmlTypeNotAvailable*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQmlTypeNotAvailable>()); }

QMetaObject* QQmlTypeNotAvailable_virtualbase_metaObject(const VirtualQQmlTypeNotAvailable* self) {

	return (QMetaObject*) self->QQmlTypeNotAvailable::metaObject();
}

void* QQmlTypeNotAvailable_virtualbase_metacast(VirtualQQmlTypeNotAvailable* self, const char* param1) {

	return self->QQmlTypeNotAvailable::qt_metacast(param1);
}

int QQmlTypeNotAvailable_virtualbase_metacall(VirtualQQmlTypeNotAvailable* self, int param1, int param2, void** param3) {

	return self->QQmlTypeNotAvailable::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

bool QQmlTypeNotAvailable_virtualbase_event(VirtualQQmlTypeNotAvailable* self, QEvent* event) {

	return self->QQmlTypeNotAvailable::event(event);
}

bool QQmlTypeNotAvailable_virtualbase_eventFilter(VirtualQQmlTypeNotAvailable* self, QObject* watched, QEvent* event) {

	return self->QQmlTypeNotAvailable::eventFilter(watched, event);
}

void QQmlTypeNotAvailable_virtualbase_timerEvent(VirtualQQmlTypeNotAvailable* self, QTimerEvent* event) {

	self->QQmlTypeNotAvailable::timerEvent(event);
}

void QQmlTypeNotAvailable_virtualbase_childEvent(VirtualQQmlTypeNotAvailable* self, QChildEvent* event) {

	self->QQmlTypeNotAvailable::childEvent(event);
}

void QQmlTypeNotAvailable_virtualbase_customEvent(VirtualQQmlTypeNotAvailable* self, QEvent* event) {

	self->QQmlTypeNotAvailable::customEvent(event);
}

void QQmlTypeNotAvailable_virtualbase_connectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal) {

	self->QQmlTypeNotAvailable::connectNotify(*signal);
}

void QQmlTypeNotAvailable_virtualbase_disconnectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal) {

	self->QQmlTypeNotAvailable::disconnectNotify(*signal);
}

QObject* QQmlTypeNotAvailable_protectedbase_sender(const VirtualQQmlTypeNotAvailable* self) {
	return self->QQmlTypeNotAvailable::sender();
}

int QQmlTypeNotAvailable_protectedbase_senderSignalIndex(const VirtualQQmlTypeNotAvailable* self) {
	return self->QQmlTypeNotAvailable::senderSignalIndex();
}

int QQmlTypeNotAvailable_protectedbase_receivers(const VirtualQQmlTypeNotAvailable* self, const char* signal) {
	return self->QQmlTypeNotAvailable::receivers(signal);
}

bool QQmlTypeNotAvailable_protectedbase_isSignalConnected(const VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal) {
	return self->QQmlTypeNotAvailable::isSignalConnected(*signal);
}

void QQmlTypeNotAvailable_delete(QQmlTypeNotAvailable* self) {
	delete self;
}

