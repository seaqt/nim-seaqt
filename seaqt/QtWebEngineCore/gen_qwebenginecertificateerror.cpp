#include <QList>
#include <QMetaObject>
#include <QSslCertificate>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QUrl>
#include <QWebEngineCertificateError>
#include <qwebenginecertificateerror.h>
#include "gen_qwebenginecertificateerror.h"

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

QWebEngineCertificateError* QWebEngineCertificateError_new() {
	return new (std::nothrow) QWebEngineCertificateError();
}

QWebEngineCertificateError* QWebEngineCertificateError_new_from(QWebEngineCertificateError* from) {
	return new (std::nothrow) QWebEngineCertificateError(*from);
}

void QWebEngineCertificateError_operatorAssign(QWebEngineCertificateError* self, QWebEngineCertificateError* from) {
	self->operator=(*from);
}

int QWebEngineCertificateError_type(const QWebEngineCertificateError* self) {
	QWebEngineCertificateError::Type _ret = self->type();
	return static_cast<int>(_ret);
}

QUrl* QWebEngineCertificateError_url(const QWebEngineCertificateError* self) {
	return new QUrl(self->url());
}

bool QWebEngineCertificateError_isOverridable(const QWebEngineCertificateError* self) {
	return self->isOverridable();
}

struct seaqt_string QWebEngineCertificateError_description(const QWebEngineCertificateError* self) {
	QString _ret = self->description();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QWebEngineCertificateError_isMainFrame(const QWebEngineCertificateError* self) {
	return self->isMainFrame();
}

void QWebEngineCertificateError_defer(QWebEngineCertificateError* self) {
	self->defer();
}

void QWebEngineCertificateError_rejectCertificate(QWebEngineCertificateError* self) {
	self->rejectCertificate();
}

void QWebEngineCertificateError_acceptCertificate(QWebEngineCertificateError* self) {
	self->acceptCertificate();
}

struct seaqt_array /* of QSslCertificate* */  QWebEngineCertificateError_certificateChain(const QWebEngineCertificateError* self) {
	QList<QSslCertificate> _ret = self->certificateChain();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCertificate** _arr = static_cast<QSslCertificate**>(malloc(sizeof(QSslCertificate*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCertificate(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

const QMetaObject* QWebEngineCertificateError_staticMetaObject() { return &QWebEngineCertificateError::staticMetaObject; }
void QWebEngineCertificateError_delete(QWebEngineCertificateError* self) {
	delete self;
}

