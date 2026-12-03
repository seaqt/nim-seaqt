#include <QFont>
#include <QFontInfo>
#include <QFontVariableAxis>
#include <QList>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qfontinfo.h>
#include "gen_qfontinfo.h"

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

QFontInfo* QFontInfo_new_QFont(QFont* param1) {
	return new (std::nothrow) QFontInfo(*param1);
}

QFontInfo* QFontInfo_new_QFontInfo(QFontInfo* from) {
	return new (std::nothrow) QFontInfo(*from);
}

void QFontInfo_operatorAssign(QFontInfo* self, QFontInfo* from) {
	self->operator=(*from);
}

void QFontInfo_swap(QFontInfo* self, QFontInfo* other) {
	self->swap(*other);
}

struct seaqt_string QFontInfo_family(const QFontInfo* self) {
	QString _ret = self->family();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFontInfo_styleName(const QFontInfo* self) {
	QString _ret = self->styleName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QFontInfo_pixelSize(const QFontInfo* self) {
	return self->pixelSize();
}

int QFontInfo_pointSize(const QFontInfo* self) {
	return self->pointSize();
}

double QFontInfo_pointSizeF(const QFontInfo* self) {
	qreal _ret = self->pointSizeF();
	return static_cast<double>(_ret);
}

bool QFontInfo_italic(const QFontInfo* self) {
	return self->italic();
}

int QFontInfo_style(const QFontInfo* self) {
	QFont::Style _ret = self->style();
	return static_cast<int>(_ret);
}

int QFontInfo_weight(const QFontInfo* self) {
	return self->weight();
}

bool QFontInfo_bold(const QFontInfo* self) {
	return self->bold();
}

bool QFontInfo_underline(const QFontInfo* self) {
	return self->underline();
}

bool QFontInfo_overline(const QFontInfo* self) {
	return self->overline();
}

bool QFontInfo_strikeOut(const QFontInfo* self) {
	return self->strikeOut();
}

bool QFontInfo_fixedPitch(const QFontInfo* self) {
	return self->fixedPitch();
}

int QFontInfo_styleHint(const QFontInfo* self) {
	QFont::StyleHint _ret = self->styleHint();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of QFontVariableAxis* */  QFontInfo_variableAxes(const QFontInfo* self) {
	QList<QFontVariableAxis> _ret = self->variableAxes();
	// Convert QList<> from C++ memory to manually-managed C memory
	QFontVariableAxis** _arr = static_cast<QFontVariableAxis**>(malloc(sizeof(QFontVariableAxis*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QFontVariableAxis(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

int QFontInfo_legacyWeight(const QFontInfo* self) {
	return self->legacyWeight();
}

bool QFontInfo_exactMatch(const QFontInfo* self) {
	return self->exactMatch();
}

void QFontInfo_delete(QFontInfo* self) {
	delete self;
}

