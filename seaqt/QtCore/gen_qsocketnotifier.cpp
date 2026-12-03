#include <QChildEvent>
#include <QEvent>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QSocketDescriptor>
#include <QSocketNotifier>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <qsocketnotifier.h>
#include "gen_qsocketnotifier.h"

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

class VirtualQSocketNotifier final : public QSocketNotifier {
	const QSocketNotifier_VTable* vtbl;
public:
	friend void* QSocketNotifier_vdata(VirtualQSocketNotifier* self);
	friend VirtualQSocketNotifier* vdata_QSocketNotifier(void* vdata);

	VirtualQSocketNotifier(const QSocketNotifier_VTable* vtbl, qintptr socket, QSocketNotifier::Type param2): QSocketNotifier(socket, param2), vtbl(vtbl) {}
	VirtualQSocketNotifier(const QSocketNotifier_VTable* vtbl, qintptr socket, QSocketNotifier::Type param2, QObject* parent): QSocketNotifier(socket, param2, parent), vtbl(vtbl) {}

	virtual ~VirtualQSocketNotifier() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QSocketNotifier::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QSocketNotifier_virtualbase_metaObject(const VirtualQSocketNotifier* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QSocketNotifier::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QSocketNotifier_virtualbase_metacast(VirtualQSocketNotifier* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QSocketNotifier::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QSocketNotifier_virtualbase_metacall(VirtualQSocketNotifier* self, int param1, int param2, void** param3);

	virtual bool event(QEvent* param1) override {
		if (vtbl->event == 0) {
			return QSocketNotifier::event(param1);
		}

		QEvent* sigval1 = param1;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QSocketNotifier_virtualbase_event(VirtualQSocketNotifier* self, QEvent* param1);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QSocketNotifier::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QSocketNotifier_virtualbase_eventFilter(VirtualQSocketNotifier* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QSocketNotifier::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QSocketNotifier_virtualbase_timerEvent(VirtualQSocketNotifier* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QSocketNotifier::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QSocketNotifier_virtualbase_childEvent(VirtualQSocketNotifier* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QSocketNotifier::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QSocketNotifier_virtualbase_customEvent(VirtualQSocketNotifier* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QSocketNotifier::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QSocketNotifier_virtualbase_connectNotify(VirtualQSocketNotifier* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QSocketNotifier::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QSocketNotifier_virtualbase_disconnectNotify(VirtualQSocketNotifier* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QSocketNotifier_protectedbase_sender(const VirtualQSocketNotifier* self);
	friend int QSocketNotifier_protectedbase_senderSignalIndex(const VirtualQSocketNotifier* self);
	friend int QSocketNotifier_protectedbase_receivers(const VirtualQSocketNotifier* self, const char* signal);
	friend bool QSocketNotifier_protectedbase_isSignalConnected(const VirtualQSocketNotifier* self, QMetaMethod* signal);
};

VirtualQSocketNotifier* QSocketNotifier_new_qintptr_QSocketNotifier_Type(const QSocketNotifier_VTable* vtbl, size_t vdata, intptr_t socket, int param2) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQSocketNotifier>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQSocketNotifier(vtbl, (qintptr)(socket), static_cast<QSocketNotifier::Type>(param2)) : nullptr;
}

VirtualQSocketNotifier* QSocketNotifier_new_qintptr_QSocketNotifier_Type_QObject(const QSocketNotifier_VTable* vtbl, size_t vdata, intptr_t socket, int param2, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQSocketNotifier>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQSocketNotifier(vtbl, (qintptr)(socket), static_cast<QSocketNotifier::Type>(param2), parent) : nullptr;
}

void QSocketNotifier_virtbase(QSocketNotifier* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QSocketNotifier_metaObject(const QSocketNotifier* self) {
	return (QMetaObject*) self->metaObject();
}

void* QSocketNotifier_metacast(QSocketNotifier* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QSocketNotifier_metacall(QSocketNotifier* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QSocketNotifier_tr_s(const char* s) {
	QString _ret = QSocketNotifier::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSocketNotifier_trUtf8_s(const char* s) {
	QString _ret = QSocketNotifier::trUtf8(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

intptr_t QSocketNotifier_socket(const QSocketNotifier* self) {
	qintptr _ret = self->socket();
	return (intptr_t)(_ret);
}

int QSocketNotifier_type(const QSocketNotifier* self) {
	QSocketNotifier::Type _ret = self->type();
	return static_cast<int>(_ret);
}

bool QSocketNotifier_isEnabled(const QSocketNotifier* self) {
	return self->isEnabled();
}

void QSocketNotifier_setEnabled(QSocketNotifier* self, bool enabled) {
	self->setEnabled(enabled);
}

struct seaqt_string QSocketNotifier_tr_s_c(const char* s, const char* c) {
	QString _ret = QSocketNotifier::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSocketNotifier_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QSocketNotifier::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSocketNotifier_trUtf8_s_c(const char* s, const char* c) {
	QString _ret = QSocketNotifier::trUtf8(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSocketNotifier_trUtf8_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QSocketNotifier::trUtf8(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QSocketNotifier_connect_activated(QSocketNotifier* self, intptr_t slot, void (*callback)(intptr_t, QSocketDescriptor*, int), void (*release)(intptr_t)) {
	QSocketNotifier::connect(self, &QSocketNotifier::activated, self, [callback, release = seaqt::release_callback{slot,release}](QSocketDescriptor socket, QSocketNotifier::Type activationEvent, auto) {
			QSocketDescriptor* sigval1 = new QSocketDescriptor(socket);
			QSocketNotifier::Type activationEvent_ret = activationEvent;
			int sigval2 = static_cast<int>(activationEvent_ret);
			callback(release.slot, sigval1, sigval2);
	});
}

const QMetaObject* QSocketNotifier_staticMetaObject() { return &QSocketNotifier::staticMetaObject; }
void* QSocketNotifier_vdata(VirtualQSocketNotifier* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQSocketNotifier>()); }
VirtualQSocketNotifier* vdata_QSocketNotifier(void* vdata) { return reinterpret_cast<VirtualQSocketNotifier*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQSocketNotifier>()); }

QMetaObject* QSocketNotifier_virtualbase_metaObject(const VirtualQSocketNotifier* self) {

	return (QMetaObject*) self->QSocketNotifier::metaObject();
}

void* QSocketNotifier_virtualbase_metacast(VirtualQSocketNotifier* self, const char* param1) {

	return self->QSocketNotifier::qt_metacast(param1);
}

int QSocketNotifier_virtualbase_metacall(VirtualQSocketNotifier* self, int param1, int param2, void** param3) {

	return self->QSocketNotifier::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

bool QSocketNotifier_virtualbase_event(VirtualQSocketNotifier* self, QEvent* param1) {

	return self->QSocketNotifier::event(param1);
}

bool QSocketNotifier_virtualbase_eventFilter(VirtualQSocketNotifier* self, QObject* watched, QEvent* event) {

	return self->QSocketNotifier::eventFilter(watched, event);
}

void QSocketNotifier_virtualbase_timerEvent(VirtualQSocketNotifier* self, QTimerEvent* event) {

	self->QSocketNotifier::timerEvent(event);
}

void QSocketNotifier_virtualbase_childEvent(VirtualQSocketNotifier* self, QChildEvent* event) {

	self->QSocketNotifier::childEvent(event);
}

void QSocketNotifier_virtualbase_customEvent(VirtualQSocketNotifier* self, QEvent* event) {

	self->QSocketNotifier::customEvent(event);
}

void QSocketNotifier_virtualbase_connectNotify(VirtualQSocketNotifier* self, QMetaMethod* signal) {

	self->QSocketNotifier::connectNotify(*signal);
}

void QSocketNotifier_virtualbase_disconnectNotify(VirtualQSocketNotifier* self, QMetaMethod* signal) {

	self->QSocketNotifier::disconnectNotify(*signal);
}

QObject* QSocketNotifier_protectedbase_sender(const VirtualQSocketNotifier* self) {
	return self->QSocketNotifier::sender();
}

int QSocketNotifier_protectedbase_senderSignalIndex(const VirtualQSocketNotifier* self) {
	return self->QSocketNotifier::senderSignalIndex();
}

int QSocketNotifier_protectedbase_receivers(const VirtualQSocketNotifier* self, const char* signal) {
	return self->QSocketNotifier::receivers(signal);
}

bool QSocketNotifier_protectedbase_isSignalConnected(const VirtualQSocketNotifier* self, QMetaMethod* signal) {
	return self->QSocketNotifier::isSignalConnected(*signal);
}

void QSocketNotifier_delete(QSocketNotifier* self) {
	delete self;
}

QSocketDescriptor* QSocketDescriptor_new() {
#if defined(Q_OS_LINUX)
	return new (std::nothrow) QSocketDescriptor();
#else
	return nullptr;
#endif
}

QSocketDescriptor* QSocketDescriptor_new_from(QSocketDescriptor* from) {
	return new (std::nothrow) QSocketDescriptor(*from);
}

QSocketDescriptor* QSocketDescriptor_new_descriptor(int descriptor) {
#if defined(Q_OS_LINUX)
	return new (std::nothrow) QSocketDescriptor(static_cast<QSocketDescriptor::DescriptorType>(descriptor));
#else
	return nullptr;
#endif
}

int QSocketDescriptor_ToInt(const QSocketDescriptor* self) {
#if defined(Q_OS_LINUX)
	QSocketDescriptor::DescriptorType _ret = self->operator int();
	return static_cast<int>(_ret);
#else
	int _ret_unavailable;
	return _ret_unavailable;
#endif
}

bool QSocketDescriptor_isValid(const QSocketDescriptor* self) {
	return self->isValid();
}

void QSocketDescriptor_delete(QSocketDescriptor* self) {
	delete self;
}

