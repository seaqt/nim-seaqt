#include <QList>
#include <QMediaMetaData>
#include <QMetaObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QVariant>
#include <qmediametadata.h>
#include "gen_qmediametadata.h"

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

QMediaMetaData* QMediaMetaData_new_from(QMediaMetaData* from) {
	return new (std::nothrow) QMediaMetaData(*from);
}

QMediaMetaData* QMediaMetaData_new() {
	return new (std::nothrow) QMediaMetaData();
}

QVariant* QMediaMetaData_value(const QMediaMetaData* self, int k) {
	return new QVariant(self->value(static_cast<QMediaMetaData::Key>(k)));
}

void QMediaMetaData_insert(QMediaMetaData* self, int k, QVariant* value) {
	self->insert(static_cast<QMediaMetaData::Key>(k), *value);
}

void QMediaMetaData_remove(QMediaMetaData* self, int k) {
	self->remove(static_cast<QMediaMetaData::Key>(k));
}

struct seaqt_array /* of int */  QMediaMetaData_keys(const QMediaMetaData* self) {
	QList<QMediaMetaData::Key> _ret = self->keys();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QMediaMetaData::Key _lv_ret = _ret[i];
		_arr[i] = static_cast<int>(_lv_ret);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QVariant* QMediaMetaData_operatorSubscript(QMediaMetaData* self, int k) {
	QVariant& _ret = self->operator[](static_cast<QMediaMetaData::Key>(k));
	// Cast returned reference into pointer
	return &_ret;
}

void QMediaMetaData_clear(QMediaMetaData* self) {
	self->clear();
}

bool QMediaMetaData_isEmpty(const QMediaMetaData* self) {
	return self->isEmpty();
}

struct seaqt_string QMediaMetaData_stringValue(const QMediaMetaData* self, int k) {
	QString _ret = self->stringValue(static_cast<QMediaMetaData::Key>(k));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QMediaMetaData_metaDataKeyToString(int k) {
	QString _ret = QMediaMetaData::metaDataKeyToString(static_cast<QMediaMetaData::Key>(k));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QMediaMetaData_operatorAssign(QMediaMetaData* self, QMediaMetaData* from) {
	self->operator=(*from);
}

const QMetaObject* QMediaMetaData_staticMetaObject() { return &QMediaMetaData::staticMetaObject; }
void QMediaMetaData_delete(QMediaMetaData* self) {
	delete self;
}

