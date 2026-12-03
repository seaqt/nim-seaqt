#include <QPageSize>
#include <QRect>
#include <QRectF>
#include <QSize>
#include <QSizeF>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qpagesize.h>
#include "gen_qpagesize.h"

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

QPageSize* QPageSize_new() {
	return new (std::nothrow) QPageSize();
}

QPageSize* QPageSize_new_pageSizeId(int pageSizeId) {
	return new (std::nothrow) QPageSize(static_cast<QPageSize::PageSizeId>(pageSizeId));
}

QPageSize* QPageSize_new_pointSize(QSize* pointSize) {
	return new (std::nothrow) QPageSize(*pointSize);
}

QPageSize* QPageSize_new_size_units(QSizeF* size, int units) {
	return new (std::nothrow) QPageSize(*size, static_cast<QPageSize::Unit>(units));
}

QPageSize* QPageSize_new_from(QPageSize* from) {
	return new (std::nothrow) QPageSize(*from);
}

QPageSize* QPageSize_new_pointSize_name(QSize* pointSize, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	return new (std::nothrow) QPageSize(*pointSize, name_QString);
}

QPageSize* QPageSize_new_pointSize_name_matchPolicy(QSize* pointSize, struct seaqt_string name, int matchPolicy) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	return new (std::nothrow) QPageSize(*pointSize, name_QString, static_cast<QPageSize::SizeMatchPolicy>(matchPolicy));
}

QPageSize* QPageSize_new_size_units_name(QSizeF* size, int units, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	return new (std::nothrow) QPageSize(*size, static_cast<QPageSize::Unit>(units), name_QString);
}

QPageSize* QPageSize_new_size_units_name_matchPolicy(QSizeF* size, int units, struct seaqt_string name, int matchPolicy) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	return new (std::nothrow) QPageSize(*size, static_cast<QPageSize::Unit>(units), name_QString, static_cast<QPageSize::SizeMatchPolicy>(matchPolicy));
}

void QPageSize_operatorAssign(QPageSize* self, QPageSize* from) {
	self->operator=(*from);
}

void QPageSize_swap(QPageSize* self, QPageSize* other) {
	self->swap(*other);
}

bool QPageSize_isEquivalentTo(const QPageSize* self, QPageSize* other) {
	return self->isEquivalentTo(*other);
}

bool QPageSize_isValid(const QPageSize* self) {
	return self->isValid();
}

struct seaqt_string QPageSize_key(const QPageSize* self) {
	QString _ret = self->key();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPageSize_name(const QPageSize* self) {
	QString _ret = self->name();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QPageSize_id(const QPageSize* self) {
	QPageSize::PageSizeId _ret = self->id();
	return static_cast<int>(_ret);
}

int QPageSize_windowsId(const QPageSize* self) {
	return self->windowsId();
}

QSizeF* QPageSize_definitionSize(const QPageSize* self) {
	return new QSizeF(self->definitionSize());
}

int QPageSize_definitionUnits(const QPageSize* self) {
	QPageSize::Unit _ret = self->definitionUnits();
	return static_cast<int>(_ret);
}

QSizeF* QPageSize_size_units(const QPageSize* self, int units) {
	return new QSizeF(self->size(static_cast<QPageSize::Unit>(units)));
}

QSize* QPageSize_sizePoints(const QPageSize* self) {
	return new QSize(self->sizePoints());
}

QSize* QPageSize_sizePixels_resolution(const QPageSize* self, int resolution) {
	return new QSize(self->sizePixels(static_cast<int>(resolution)));
}

QRectF* QPageSize_rect(const QPageSize* self, int units) {
	return new QRectF(self->rect(static_cast<QPageSize::Unit>(units)));
}

QRect* QPageSize_rectPoints(const QPageSize* self) {
	return new QRect(self->rectPoints());
}

QRect* QPageSize_rectPixels(const QPageSize* self, int resolution) {
	return new QRect(self->rectPixels(static_cast<int>(resolution)));
}

struct seaqt_string QPageSize_key_pageSizeId(int pageSizeId) {
	QString _ret = QPageSize::key(static_cast<QPageSize::PageSizeId>(pageSizeId));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPageSize_name_pageSizeId(int pageSizeId) {
	QString _ret = QPageSize::name(static_cast<QPageSize::PageSizeId>(pageSizeId));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QPageSize_id_pointSize(QSize* pointSize) {
	QPageSize::PageSizeId _ret = QPageSize::id(*pointSize);
	return static_cast<int>(_ret);
}

int QPageSize_id_size_units(QSizeF* size, int units) {
	QPageSize::PageSizeId _ret = QPageSize::id(*size, static_cast<QPageSize::Unit>(units));
	return static_cast<int>(_ret);
}

int QPageSize_id_windowsId(int windowsId) {
	QPageSize::PageSizeId _ret = QPageSize::id(static_cast<int>(windowsId));
	return static_cast<int>(_ret);
}

int QPageSize_windowsId_pageSizeId(int pageSizeId) {
	return QPageSize::windowsId(static_cast<QPageSize::PageSizeId>(pageSizeId));
}

QSizeF* QPageSize_definitionSize_pageSizeId(int pageSizeId) {
	return new QSizeF(QPageSize::definitionSize(static_cast<QPageSize::PageSizeId>(pageSizeId)));
}

int QPageSize_definitionUnits_pageSizeId(int pageSizeId) {
	QPageSize::Unit _ret = QPageSize::definitionUnits(static_cast<QPageSize::PageSizeId>(pageSizeId));
	return static_cast<int>(_ret);
}

QSizeF* QPageSize_size_pageSizeId_units(int pageSizeId, int units) {
	return new QSizeF(QPageSize::size(static_cast<QPageSize::PageSizeId>(pageSizeId), static_cast<QPageSize::Unit>(units)));
}

QSize* QPageSize_sizePoints_pageSizeId(int pageSizeId) {
	return new QSize(QPageSize::sizePoints(static_cast<QPageSize::PageSizeId>(pageSizeId)));
}

QSize* QPageSize_sizePixels_pageSizeId_resolution(int pageSizeId, int resolution) {
	return new QSize(QPageSize::sizePixels(static_cast<QPageSize::PageSizeId>(pageSizeId), static_cast<int>(resolution)));
}

int QPageSize_id_pointSize_matchPolicy(QSize* pointSize, int matchPolicy) {
	QPageSize::PageSizeId _ret = QPageSize::id(*pointSize, static_cast<QPageSize::SizeMatchPolicy>(matchPolicy));
	return static_cast<int>(_ret);
}

int QPageSize_id_size_units_matchPolicy(QSizeF* size, int units, int matchPolicy) {
	QPageSize::PageSizeId _ret = QPageSize::id(*size, static_cast<QPageSize::Unit>(units), static_cast<QPageSize::SizeMatchPolicy>(matchPolicy));
	return static_cast<int>(_ret);
}

void QPageSize_delete(QPageSize* self) {
	delete self;
}

