#include <QMetaObject>
#include <QSslCertificate>
#include <QSslError>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qsslerror.h>
#include "gen_qsslerror.h"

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

QSslError* QSslError_new() {
	return new (std::nothrow) QSslError();
}

QSslError* QSslError_new_error(int error) {
	return new (std::nothrow) QSslError(static_cast<QSslError::SslError>(error));
}

QSslError* QSslError_new_error_certificate(int error, QSslCertificate* certificate) {
	return new (std::nothrow) QSslError(static_cast<QSslError::SslError>(error), *certificate);
}

QSslError* QSslError_new_from(QSslError* from) {
	return new (std::nothrow) QSslError(*from);
}

void QSslError_swap(QSslError* self, QSslError* other) {
	self->swap(*other);
}

void QSslError_operatorAssign(QSslError* self, QSslError* from) {
	self->operator=(*from);
}

bool QSslError_operatorEqual(const QSslError* self, QSslError* other) {
	return (*self == *other);
}

bool QSslError_operatorNotEqual(const QSslError* self, QSslError* other) {
	return (*self != *other);
}

int QSslError_error(const QSslError* self) {
	QSslError::SslError _ret = self->error();
	return static_cast<int>(_ret);
}

struct seaqt_string QSslError_errorString(const QSslError* self) {
	QString _ret = self->errorString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QSslCertificate* QSslError_certificate(const QSslError* self) {
	return new QSslCertificate(self->certificate());
}

const QMetaObject* QSslError_staticMetaObject() { return &QSslError::staticMetaObject; }
void QSslError_delete(QSslError* self) {
	delete self;
}

