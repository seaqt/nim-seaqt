#include <QByteArray>
#include <QSslKeyingMaterial>
#include <qsslkeyingmaterial.h>
#include "gen_qsslkeyingmaterial.h"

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

QSslKeyingMaterial* QSslKeyingMaterial_new() {
	return new (std::nothrow) QSslKeyingMaterial();
}

QSslKeyingMaterial* QSslKeyingMaterial_new_label_size(struct seaqt_string label, ptrdiff_t size) {
	QByteArray label_QByteArray(label.data, label.len);
	return new (std::nothrow) QSslKeyingMaterial(label_QByteArray, (qsizetype)(size));
}

QSslKeyingMaterial* QSslKeyingMaterial_new_label_size_context(struct seaqt_string label, ptrdiff_t size, struct seaqt_string context) {
	QByteArray label_QByteArray(label.data, label.len);
	QByteArray context_QByteArray(context.data, context.len);
	return new (std::nothrow) QSslKeyingMaterial(label_QByteArray, (qsizetype)(size), context_QByteArray);
}

QSslKeyingMaterial* QSslKeyingMaterial_new_from(QSslKeyingMaterial* from) {
	return new (std::nothrow) QSslKeyingMaterial(*from);
}

void QSslKeyingMaterial_operatorAssign(QSslKeyingMaterial* self, QSslKeyingMaterial* from) {
	self->operator=(*from);
}

bool QSslKeyingMaterial_isValid(const QSslKeyingMaterial* self) {
	return self->isValid();
}

struct seaqt_string QSslKeyingMaterial_label(const QSslKeyingMaterial* self) {
	QByteArray _qb = self->label();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSslKeyingMaterial_context(const QSslKeyingMaterial* self) {
	QByteArray _qb = self->context();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSslKeyingMaterial_value(const QSslKeyingMaterial* self) {
	QByteArray _qb = self->value();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

ptrdiff_t QSslKeyingMaterial_requestedSize(const QSslKeyingMaterial* self) {
	qsizetype _ret = self->requestedSize();
	return static_cast<ptrdiff_t>(_ret);
}

QSslKeyingMaterial* QSslKeyingMaterial_clone(const QSslKeyingMaterial* self) {
	return new QSslKeyingMaterial(self->clone());
}

void QSslKeyingMaterial_swap(QSslKeyingMaterial* self, QSslKeyingMaterial* other) {
	self->swap(*other);
}

void QSslKeyingMaterial_delete(QSslKeyingMaterial* self) {
	delete self;
}

