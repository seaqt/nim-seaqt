#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QUrl>
#include <QWebEngineNavigationRequest>
#include <qwebenginenavigationrequest.h>
#include "gen_qwebenginenavigationrequest.h"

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

void QWebEngineNavigationRequest_virtbase(QWebEngineNavigationRequest* src, QObject** outptr_QObject) {
	*outptr_QObject = static_cast<QObject*>(src);
}

QMetaObject* QWebEngineNavigationRequest_metaObject(const QWebEngineNavigationRequest* self) {
	return (QMetaObject*) self->metaObject();
}

void* QWebEngineNavigationRequest_metacast(QWebEngineNavigationRequest* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QWebEngineNavigationRequest_metacall(QWebEngineNavigationRequest* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QWebEngineNavigationRequest_tr_s(const char* s) {
	QString _ret = QWebEngineNavigationRequest::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QUrl* QWebEngineNavigationRequest_url(const QWebEngineNavigationRequest* self) {
	return new QUrl(self->url());
}

bool QWebEngineNavigationRequest_isMainFrame(const QWebEngineNavigationRequest* self) {
	return self->isMainFrame();
}

bool QWebEngineNavigationRequest_hasFormData(const QWebEngineNavigationRequest* self) {
	return self->hasFormData();
}

int QWebEngineNavigationRequest_navigationType(const QWebEngineNavigationRequest* self) {
	QWebEngineNavigationRequest::NavigationType _ret = self->navigationType();
	return static_cast<int>(_ret);
}

bool QWebEngineNavigationRequest_isUserInitiated(const QWebEngineNavigationRequest* self) {
	return self->isUserInitiated();
}

void QWebEngineNavigationRequest_accept(QWebEngineNavigationRequest* self) {
	self->accept();
}

void QWebEngineNavigationRequest_reject(QWebEngineNavigationRequest* self) {
	self->reject();
}

void QWebEngineNavigationRequest_actionChanged(QWebEngineNavigationRequest* self) {
	self->actionChanged();
}

void QWebEngineNavigationRequest_connect_actionChanged(QWebEngineNavigationRequest* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t)) {
	QWebEngineNavigationRequest::connect(self, static_cast<void (QWebEngineNavigationRequest::*)()>(&QWebEngineNavigationRequest::actionChanged), self, [callback, release = seaqt::release_callback{slot,release}]() {
			callback(release.slot);
	});
}

struct seaqt_string QWebEngineNavigationRequest_tr_s_c(const char* s, const char* c) {
	QString _ret = QWebEngineNavigationRequest::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QWebEngineNavigationRequest_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QWebEngineNavigationRequest::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QWebEngineNavigationRequest_staticMetaObject() { return &QWebEngineNavigationRequest::staticMetaObject; }
void QWebEngineNavigationRequest_delete(QWebEngineNavigationRequest* self) {
	delete self;
}

