#include <QChildEvent>
#include <QEvent>
#include <QJSValue>
#include <QList>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QQmlContext>
#define WORKAROUND_INNER_CLASS_DEFINITION_QQmlContext__PropertyPair
#include <QQmlEngine>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <QUrl>
#include <QVariant>
#include <qqmlcontext.h>
#include "gen_qqmlcontext.h"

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

class VirtualQQmlContext final : public QQmlContext {
	const QQmlContext_VTable* vtbl;
public:
	friend void* QQmlContext_vdata(VirtualQQmlContext* self);
	friend VirtualQQmlContext* vdata_QQmlContext(void* vdata);

	VirtualQQmlContext(const QQmlContext_VTable* vtbl, QQmlEngine* parent): QQmlContext(parent), vtbl(vtbl) {}
	VirtualQQmlContext(const QQmlContext_VTable* vtbl, QQmlContext* parent): QQmlContext(parent), vtbl(vtbl) {}
	VirtualQQmlContext(const QQmlContext_VTable* vtbl, QQmlEngine* parent, QObject* objParent): QQmlContext(parent, objParent), vtbl(vtbl) {}
	VirtualQQmlContext(const QQmlContext_VTable* vtbl, QQmlContext* parent, QObject* objParent): QQmlContext(parent, objParent), vtbl(vtbl) {}

	virtual ~VirtualQQmlContext() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QQmlContext::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QQmlContext_virtualbase_metaObject(const VirtualQQmlContext* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QQmlContext::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QQmlContext_virtualbase_metacast(VirtualQQmlContext* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QQmlContext::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QQmlContext_virtualbase_metacall(VirtualQQmlContext* self, int param1, int param2, void** param3);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QQmlContext::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QQmlContext_virtualbase_event(VirtualQQmlContext* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QQmlContext::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QQmlContext_virtualbase_eventFilter(VirtualQQmlContext* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QQmlContext::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QQmlContext_virtualbase_timerEvent(VirtualQQmlContext* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QQmlContext::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QQmlContext_virtualbase_childEvent(VirtualQQmlContext* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QQmlContext::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QQmlContext_virtualbase_customEvent(VirtualQQmlContext* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QQmlContext::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QQmlContext_virtualbase_connectNotify(VirtualQQmlContext* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QQmlContext::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QQmlContext_virtualbase_disconnectNotify(VirtualQQmlContext* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QQmlContext_protectedbase_sender(const VirtualQQmlContext* self);
	friend int QQmlContext_protectedbase_senderSignalIndex(const VirtualQQmlContext* self);
	friend int QQmlContext_protectedbase_receivers(const VirtualQQmlContext* self, const char* signal);
	friend bool QQmlContext_protectedbase_isSignalConnected(const VirtualQQmlContext* self, QMetaMethod* signal);
};

VirtualQQmlContext* QQmlContext_new_QQmlEngine(const QQmlContext_VTable* vtbl, size_t vdata, QQmlEngine* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQmlContext>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQmlContext(vtbl, parent) : nullptr;
}

VirtualQQmlContext* QQmlContext_new_QQmlContext(const QQmlContext_VTable* vtbl, size_t vdata, QQmlContext* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQmlContext>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQmlContext(vtbl, parent) : nullptr;
}

VirtualQQmlContext* QQmlContext_new_QQmlEngine_QObject(const QQmlContext_VTable* vtbl, size_t vdata, QQmlEngine* parent, QObject* objParent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQmlContext>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQmlContext(vtbl, parent, objParent) : nullptr;
}

VirtualQQmlContext* QQmlContext_new_QQmlContext_QObject(const QQmlContext_VTable* vtbl, size_t vdata, QQmlContext* parent, QObject* objParent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQQmlContext>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQQmlContext(vtbl, parent, objParent) : nullptr;
}

void QQmlContext_virtbase(QQmlContext* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QQmlContext_metaObject(const QQmlContext* self) {
	return (QMetaObject*) self->metaObject();
}

void* QQmlContext_metacast(QQmlContext* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QQmlContext_metacall(QQmlContext* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QQmlContext_tr_s(const char* s) {
	QString _ret = QQmlContext::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QQmlContext_isValid(const QQmlContext* self) {
	return self->isValid();
}

QQmlEngine* QQmlContext_engine(const QQmlContext* self) {
	return self->engine();
}

QQmlContext* QQmlContext_parentContext(const QQmlContext* self) {
	return self->parentContext();
}

struct seaqt_array /* of QQmlContext* */  QQmlContext_childContexts(const QQmlContext* self) {
	QList<QQmlContext *> _ret = self->childContexts();
	// Convert QList<> from C++ memory to manually-managed C memory
	QQmlContext** _arr = static_cast<QQmlContext**>(malloc(sizeof(QQmlContext*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QObject* QQmlContext_contextObject(const QQmlContext* self) {
	return self->contextObject();
}

void QQmlContext_setContextObject(QQmlContext* self, QObject* contextObject) {
	self->setContextObject(contextObject);
}

QVariant* QQmlContext_contextProperty(const QQmlContext* self, struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	return new QVariant(self->contextProperty(param1_QString));
}

void QQmlContext_setContextProperty_QString_QObject(QQmlContext* self, struct seaqt_string param1, QObject* param2) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	self->setContextProperty(param1_QString, param2);
}

void QQmlContext_setContextProperty_QString_QVariant(QQmlContext* self, struct seaqt_string param1, QVariant* param2) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	self->setContextProperty(param1_QString, *param2);
}

void QQmlContext_setContextProperties(QQmlContext* self, struct seaqt_array /* of QQmlContext__PropertyPair* */  properties) {
	QList<QQmlContext::PropertyPair> properties_QList;
	properties_QList.reserve(properties.len);
	QQmlContext__PropertyPair** properties_arr = static_cast<QQmlContext__PropertyPair**>(properties.data);
	for(size_t i = 0; i < properties.len; ++i) {
		properties_QList.push_back(*(properties_arr[i]));
	}
	self->setContextProperties(properties_QList);
}

struct seaqt_string QQmlContext_nameForObject(const QQmlContext* self, QObject* param1) {
	QString _ret = self->nameForObject(param1);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QObject* QQmlContext_objectForName(const QQmlContext* self, struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	return self->objectForName(param1_QString);
}

QObject* QQmlContext_findObjectRecursively(const QQmlContext* self, struct seaqt_string id) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	return self->findObjectRecursively(id_QString);
}

struct seaqt_array /* of QObject* */  QQmlContext_findObjectsRecursively(const QQmlContext* self, struct seaqt_string id) {
	QString id_QString = QString::fromUtf8(id.data, id.len);
	QList<QObject *> _ret = self->findObjectsRecursively(id_QString);
	// Convert QList<> from C++ memory to manually-managed C memory
	QObject** _arr = static_cast<QObject**>(malloc(sizeof(QObject*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QUrl* QQmlContext_resolvedUrl(const QQmlContext* self, QUrl* param1) {
	return new QUrl(self->resolvedUrl(*param1));
}

void QQmlContext_setBaseUrl(QQmlContext* self, QUrl* baseUrl) {
	self->setBaseUrl(*baseUrl);
}

QUrl* QQmlContext_baseUrl(const QQmlContext* self) {
	return new QUrl(self->baseUrl());
}

QJSValue* QQmlContext_importedScript(const QQmlContext* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	return new QJSValue(self->importedScript(name_QString));
}

struct seaqt_string QQmlContext_tr_s_c(const char* s, const char* c) {
	QString _ret = QQmlContext::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QQmlContext_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QQmlContext::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QQmlContext_staticMetaObject() { return &QQmlContext::staticMetaObject; }
void* QQmlContext_vdata(VirtualQQmlContext* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQQmlContext>()); }
VirtualQQmlContext* vdata_QQmlContext(void* vdata) { return reinterpret_cast<VirtualQQmlContext*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQQmlContext>()); }

QMetaObject* QQmlContext_virtualbase_metaObject(const VirtualQQmlContext* self) {

	return (QMetaObject*) self->QQmlContext::metaObject();
}

void* QQmlContext_virtualbase_metacast(VirtualQQmlContext* self, const char* param1) {

	return self->QQmlContext::qt_metacast(param1);
}

int QQmlContext_virtualbase_metacall(VirtualQQmlContext* self, int param1, int param2, void** param3) {

	return self->QQmlContext::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

bool QQmlContext_virtualbase_event(VirtualQQmlContext* self, QEvent* event) {

	return self->QQmlContext::event(event);
}

bool QQmlContext_virtualbase_eventFilter(VirtualQQmlContext* self, QObject* watched, QEvent* event) {

	return self->QQmlContext::eventFilter(watched, event);
}

void QQmlContext_virtualbase_timerEvent(VirtualQQmlContext* self, QTimerEvent* event) {

	self->QQmlContext::timerEvent(event);
}

void QQmlContext_virtualbase_childEvent(VirtualQQmlContext* self, QChildEvent* event) {

	self->QQmlContext::childEvent(event);
}

void QQmlContext_virtualbase_customEvent(VirtualQQmlContext* self, QEvent* event) {

	self->QQmlContext::customEvent(event);
}

void QQmlContext_virtualbase_connectNotify(VirtualQQmlContext* self, QMetaMethod* signal) {

	self->QQmlContext::connectNotify(*signal);
}

void QQmlContext_virtualbase_disconnectNotify(VirtualQQmlContext* self, QMetaMethod* signal) {

	self->QQmlContext::disconnectNotify(*signal);
}

QObject* QQmlContext_protectedbase_sender(const VirtualQQmlContext* self) {
	return self->QQmlContext::sender();
}

int QQmlContext_protectedbase_senderSignalIndex(const VirtualQQmlContext* self) {
	return self->QQmlContext::senderSignalIndex();
}

int QQmlContext_protectedbase_receivers(const VirtualQQmlContext* self, const char* signal) {
	return self->QQmlContext::receivers(signal);
}

bool QQmlContext_protectedbase_isSignalConnected(const VirtualQQmlContext* self, QMetaMethod* signal) {
	return self->QQmlContext::isSignalConnected(*signal);
}

void QQmlContext_delete(QQmlContext* self) {
	delete self;
}

QQmlContext__PropertyPair* QQmlContext__PropertyPair_new_from(QQmlContext__PropertyPair* from) {
	return new (std::nothrow) QQmlContext__PropertyPair(*from);
}

QQmlContext__PropertyPair* QQmlContext__PropertyPair_new() {
	return new (std::nothrow) QQmlContext__PropertyPair();
}

struct seaqt_string QQmlContext__PropertyPair_name(const QQmlContext__PropertyPair* self) {
	QString name_ret = self->name;
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray name_b = name_ret.toUtf8();
	struct seaqt_string name_ms;
	name_ms.len = name_b.length();
	name_ms.data = static_cast<char*>(malloc(name_ms.len));
	memcpy(name_ms.data, name_b.data(), name_ms.len);
	return name_ms;
}

void QQmlContext__PropertyPair_setName(QQmlContext__PropertyPair* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	self->name = name_QString;
}

QVariant* QQmlContext__PropertyPair_value(const QQmlContext__PropertyPair* self) {
	return new QVariant(self->value);
}

void QQmlContext__PropertyPair_setValue(QQmlContext__PropertyPair* self, QVariant* value) {
	self->value = *value;
}

void QQmlContext__PropertyPair_operatorAssign(QQmlContext__PropertyPair* self, QQmlContext__PropertyPair* from) {
	self->operator=(*from);
}

void QQmlContext__PropertyPair_delete(QQmlContext__PropertyPair* self) {
	delete self;
}

