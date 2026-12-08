#include <QByteArray>
#include <QFont>
#define WORKAROUND_INNER_CLASS_DEFINITION_QFont__Tag
#include <QList>
#include <QMetaObject>
#include <QPaintDevice>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QVariant>
#include <qfont.h>
#include "gen_qfont.h"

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

QFont* QFont_new() {
	return new (std::nothrow) QFont();
}

QFont* QFont_new_family(struct seaqt_string family) {
	QString family_QString = QString::fromUtf8(family.data, family.len);
	return new (std::nothrow) QFont(family_QString);
}

QFont* QFont_new_families(struct seaqt_array /* of struct seaqt_string */  families) {
	QStringList families_QList;
	families_QList.reserve(families.len);
	struct seaqt_string* families_arr = static_cast<struct seaqt_string*>(families.data);
	for(size_t i = 0; i < families.len; ++i) {
		QString families_arr_i_QString = QString::fromUtf8(families_arr[i].data, families_arr[i].len);
		families_QList.push_back(families_arr_i_QString);
	}
	return new (std::nothrow) QFont(families_QList);
}

QFont* QFont_new_font_pd(QFont* font, QPaintDevice* pd) {
	return new (std::nothrow) QFont(*font, pd);
}

QFont* QFont_new_from(QFont* from) {
	return new (std::nothrow) QFont(*from);
}

QFont* QFont_new_family_pointSize(struct seaqt_string family, int pointSize) {
	QString family_QString = QString::fromUtf8(family.data, family.len);
	return new (std::nothrow) QFont(family_QString, static_cast<int>(pointSize));
}

QFont* QFont_new_family_pointSize_weight(struct seaqt_string family, int pointSize, int weight) {
	QString family_QString = QString::fromUtf8(family.data, family.len);
	return new (std::nothrow) QFont(family_QString, static_cast<int>(pointSize), static_cast<int>(weight));
}

QFont* QFont_new_family_pointSize_weight_italic(struct seaqt_string family, int pointSize, int weight, bool italic) {
	QString family_QString = QString::fromUtf8(family.data, family.len);
	return new (std::nothrow) QFont(family_QString, static_cast<int>(pointSize), static_cast<int>(weight), italic);
}

QFont* QFont_new_families_pointSize(struct seaqt_array /* of struct seaqt_string */  families, int pointSize) {
	QStringList families_QList;
	families_QList.reserve(families.len);
	struct seaqt_string* families_arr = static_cast<struct seaqt_string*>(families.data);
	for(size_t i = 0; i < families.len; ++i) {
		QString families_arr_i_QString = QString::fromUtf8(families_arr[i].data, families_arr[i].len);
		families_QList.push_back(families_arr_i_QString);
	}
	return new (std::nothrow) QFont(families_QList, static_cast<int>(pointSize));
}

QFont* QFont_new_families_pointSize_weight(struct seaqt_array /* of struct seaqt_string */  families, int pointSize, int weight) {
	QStringList families_QList;
	families_QList.reserve(families.len);
	struct seaqt_string* families_arr = static_cast<struct seaqt_string*>(families.data);
	for(size_t i = 0; i < families.len; ++i) {
		QString families_arr_i_QString = QString::fromUtf8(families_arr[i].data, families_arr[i].len);
		families_QList.push_back(families_arr_i_QString);
	}
	return new (std::nothrow) QFont(families_QList, static_cast<int>(pointSize), static_cast<int>(weight));
}

QFont* QFont_new_families_pointSize_weight_italic(struct seaqt_array /* of struct seaqt_string */  families, int pointSize, int weight, bool italic) {
	QStringList families_QList;
	families_QList.reserve(families.len);
	struct seaqt_string* families_arr = static_cast<struct seaqt_string*>(families.data);
	for(size_t i = 0; i < families.len; ++i) {
		QString families_arr_i_QString = QString::fromUtf8(families_arr[i].data, families_arr[i].len);
		families_QList.push_back(families_arr_i_QString);
	}
	return new (std::nothrow) QFont(families_QList, static_cast<int>(pointSize), static_cast<int>(weight), italic);
}

void QFont_swap(QFont* self, QFont* other) {
	self->swap(*other);
}

struct seaqt_string QFont_family(const QFont* self) {
	QString _ret = self->family();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QFont_setFamily(QFont* self, struct seaqt_string family) {
	QString family_QString = QString::fromUtf8(family.data, family.len);
	self->setFamily(family_QString);
}

struct seaqt_array /* of struct seaqt_string */  QFont_families(const QFont* self) {
	QStringList _ret = self->families();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QString _lv_ret = _ret[i];
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray _lv_b = _lv_ret.toUtf8();
		struct seaqt_string _lv_ms;
		_lv_ms.len = _lv_b.length();
		_lv_ms.data = static_cast<char*>(malloc(_lv_ms.len));
		memcpy(_lv_ms.data, _lv_b.data(), _lv_ms.len);
		_arr[i] = _lv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QFont_setFamilies(QFont* self, struct seaqt_array /* of struct seaqt_string */  families) {
	QStringList families_QList;
	families_QList.reserve(families.len);
	struct seaqt_string* families_arr = static_cast<struct seaqt_string*>(families.data);
	for(size_t i = 0; i < families.len; ++i) {
		QString families_arr_i_QString = QString::fromUtf8(families_arr[i].data, families_arr[i].len);
		families_QList.push_back(families_arr_i_QString);
	}
	self->setFamilies(families_QList);
}

struct seaqt_string QFont_styleName(const QFont* self) {
	QString _ret = self->styleName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QFont_setStyleName(QFont* self, struct seaqt_string styleName) {
	QString styleName_QString = QString::fromUtf8(styleName.data, styleName.len);
	self->setStyleName(styleName_QString);
}

int QFont_pointSize(const QFont* self) {
	return self->pointSize();
}

void QFont_setPointSize(QFont* self, int pointSize) {
	self->setPointSize(static_cast<int>(pointSize));
}

double QFont_pointSizeF(const QFont* self) {
	qreal _ret = self->pointSizeF();
	return static_cast<double>(_ret);
}

void QFont_setPointSizeF(QFont* self, double pointSizeF) {
	self->setPointSizeF(static_cast<qreal>(pointSizeF));
}

int QFont_pixelSize(const QFont* self) {
	return self->pixelSize();
}

void QFont_setPixelSize(QFont* self, int pixelSize) {
	self->setPixelSize(static_cast<int>(pixelSize));
}

int QFont_weight(const QFont* self) {
	QFont::Weight _ret = self->weight();
	return static_cast<int>(_ret);
}

void QFont_setWeight(QFont* self, int weight) {
	self->setWeight(static_cast<QFont::Weight>(weight));
}

bool QFont_bold(const QFont* self) {
	return self->bold();
}

void QFont_setBold(QFont* self, bool bold) {
	self->setBold(bold);
}

void QFont_setStyle(QFont* self, int style) {
	self->setStyle(static_cast<QFont::Style>(style));
}

int QFont_style(const QFont* self) {
	QFont::Style _ret = self->style();
	return static_cast<int>(_ret);
}

bool QFont_italic(const QFont* self) {
	return self->italic();
}

void QFont_setItalic(QFont* self, bool b) {
	self->setItalic(b);
}

bool QFont_underline(const QFont* self) {
	return self->underline();
}

void QFont_setUnderline(QFont* self, bool underline) {
	self->setUnderline(underline);
}

bool QFont_overline(const QFont* self) {
	return self->overline();
}

void QFont_setOverline(QFont* self, bool overline) {
	self->setOverline(overline);
}

bool QFont_strikeOut(const QFont* self) {
	return self->strikeOut();
}

void QFont_setStrikeOut(QFont* self, bool strikeOut) {
	self->setStrikeOut(strikeOut);
}

bool QFont_fixedPitch(const QFont* self) {
	return self->fixedPitch();
}

void QFont_setFixedPitch(QFont* self, bool fixedPitch) {
	self->setFixedPitch(fixedPitch);
}

bool QFont_kerning(const QFont* self) {
	return self->kerning();
}

void QFont_setKerning(QFont* self, bool kerning) {
	self->setKerning(kerning);
}

int QFont_styleHint(const QFont* self) {
	QFont::StyleHint _ret = self->styleHint();
	return static_cast<int>(_ret);
}

int QFont_styleStrategy(const QFont* self) {
	QFont::StyleStrategy _ret = self->styleStrategy();
	return static_cast<int>(_ret);
}

void QFont_setStyleHint_QFont_StyleHint(QFont* self, int param1) {
	self->setStyleHint(static_cast<QFont::StyleHint>(param1));
}

void QFont_setStyleStrategy(QFont* self, int s) {
	self->setStyleStrategy(static_cast<QFont::StyleStrategy>(s));
}

int QFont_stretch(const QFont* self) {
	return self->stretch();
}

void QFont_setStretch(QFont* self, int stretch) {
	self->setStretch(static_cast<int>(stretch));
}

double QFont_letterSpacing(const QFont* self) {
	qreal _ret = self->letterSpacing();
	return static_cast<double>(_ret);
}

int QFont_letterSpacingType(const QFont* self) {
	QFont::SpacingType _ret = self->letterSpacingType();
	return static_cast<int>(_ret);
}

void QFont_setLetterSpacing(QFont* self, int type, double spacing) {
	self->setLetterSpacing(static_cast<QFont::SpacingType>(type), static_cast<qreal>(spacing));
}

double QFont_wordSpacing(const QFont* self) {
	qreal _ret = self->wordSpacing();
	return static_cast<double>(_ret);
}

void QFont_setWordSpacing(QFont* self, double spacing) {
	self->setWordSpacing(static_cast<qreal>(spacing));
}

void QFont_setCapitalization(QFont* self, int capitalization) {
	self->setCapitalization(static_cast<QFont::Capitalization>(capitalization));
}

int QFont_capitalization(const QFont* self) {
	QFont::Capitalization _ret = self->capitalization();
	return static_cast<int>(_ret);
}

void QFont_setHintingPreference(QFont* self, int hintingPreference) {
	self->setHintingPreference(static_cast<QFont::HintingPreference>(hintingPreference));
}

int QFont_hintingPreference(const QFont* self) {
	QFont::HintingPreference _ret = self->hintingPreference();
	return static_cast<int>(_ret);
}

void QFont_setFeature(QFont* self, QFont__Tag* tag, unsigned int value) {
	self->setFeature(*tag, static_cast<quint32>(value));
}

void QFont_unsetFeature(QFont* self, QFont__Tag* tag) {
	self->unsetFeature(*tag);
}

unsigned int QFont_featureValue(const QFont* self, QFont__Tag* tag) {
	quint32 _ret = self->featureValue(*tag);
	return static_cast<unsigned int>(_ret);
}

bool QFont_isFeatureSet(const QFont* self, QFont__Tag* tag) {
	return self->isFeatureSet(*tag);
}

struct seaqt_array /* of QFont__Tag* */  QFont_featureTags(const QFont* self) {
	QList<QFont::Tag> _ret = self->featureTags();
	// Convert QList<> from C++ memory to manually-managed C memory
	QFont__Tag** _arr = static_cast<QFont__Tag**>(malloc(sizeof(QFont__Tag*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QFont::Tag(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QFont_clearFeatures(QFont* self) {
	self->clearFeatures();
}

void QFont_setVariableAxis(QFont* self, QFont__Tag* tag, float value) {
	self->setVariableAxis(*tag, static_cast<float>(value));
}

void QFont_unsetVariableAxis(QFont* self, QFont__Tag* tag) {
	self->unsetVariableAxis(*tag);
}

bool QFont_isVariableAxisSet(const QFont* self, QFont__Tag* tag) {
	return self->isVariableAxisSet(*tag);
}

float QFont_variableAxisValue(const QFont* self, QFont__Tag* tag) {
	return self->variableAxisValue(*tag);
}

void QFont_clearVariableAxes(QFont* self) {
	self->clearVariableAxes();
}

struct seaqt_array /* of QFont__Tag* */  QFont_variableAxisTags(const QFont* self) {
	QList<QFont::Tag> _ret = self->variableAxisTags();
	// Convert QList<> from C++ memory to manually-managed C memory
	QFont__Tag** _arr = static_cast<QFont__Tag**>(malloc(sizeof(QFont__Tag*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QFont::Tag(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

bool QFont_exactMatch(const QFont* self) {
	return self->exactMatch();
}

void QFont_operatorAssign(QFont* self, QFont* from) {
	self->operator=(*from);
}

bool QFont_operatorEqual(const QFont* self, QFont* param1) {
	return (*self == *param1);
}

bool QFont_operatorNotEqual(const QFont* self, QFont* param1) {
	return (*self != *param1);
}

bool QFont_operatorLesser(const QFont* self, QFont* param1) {
	return (*self < *param1);
}

QVariant* QFont_ToQVariant(const QFont* self) {
	return new QVariant(self->operator QVariant());
}

bool QFont_isCopyOf(const QFont* self, QFont* param1) {
	return self->isCopyOf(*param1);
}

struct seaqt_string QFont_key(const QFont* self) {
	QString _ret = self->key();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFont_toString(const QFont* self) {
	QString _ret = self->toString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QFont_fromString(QFont* self, struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	return self->fromString(param1_QString);
}

struct seaqt_string QFont_substitute(struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	QString _ret = QFont::substitute(param1_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_array /* of struct seaqt_string */  QFont_substitutes(struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	QStringList _ret = QFont::substitutes(param1_QString);
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QString _lv_ret = _ret[i];
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray _lv_b = _lv_ret.toUtf8();
		struct seaqt_string _lv_ms;
		_lv_ms.len = _lv_b.length();
		_lv_ms.data = static_cast<char*>(malloc(_lv_ms.len));
		memcpy(_lv_ms.data, _lv_b.data(), _lv_ms.len);
		_arr[i] = _lv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of struct seaqt_string */  QFont_substitutions() {
	QStringList _ret = QFont::substitutions();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QString _lv_ret = _ret[i];
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray _lv_b = _lv_ret.toUtf8();
		struct seaqt_string _lv_ms;
		_lv_ms.len = _lv_b.length();
		_lv_ms.data = static_cast<char*>(malloc(_lv_ms.len));
		memcpy(_lv_ms.data, _lv_b.data(), _lv_ms.len);
		_arr[i] = _lv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QFont_insertSubstitution(struct seaqt_string param1, struct seaqt_string param2) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	QString param2_QString = QString::fromUtf8(param2.data, param2.len);
	QFont::insertSubstitution(param1_QString, param2_QString);
}

void QFont_insertSubstitutions(struct seaqt_string param1, struct seaqt_array /* of struct seaqt_string */  param2) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	QStringList param2_QList;
	param2_QList.reserve(param2.len);
	struct seaqt_string* param2_arr = static_cast<struct seaqt_string*>(param2.data);
	for(size_t i = 0; i < param2.len; ++i) {
		QString param2_arr_i_QString = QString::fromUtf8(param2_arr[i].data, param2_arr[i].len);
		param2_QList.push_back(param2_arr_i_QString);
	}
	QFont::insertSubstitutions(param1_QString, param2_QList);
}

void QFont_removeSubstitutions(struct seaqt_string param1) {
	QString param1_QString = QString::fromUtf8(param1.data, param1.len);
	QFont::removeSubstitutions(param1_QString);
}

void QFont_initialize() {
	QFont::initialize();
}

void QFont_cleanup() {
	QFont::cleanup();
}

void QFont_cacheStatistics() {
	QFont::cacheStatistics();
}

struct seaqt_string QFont_defaultFamily(const QFont* self) {
	QString _ret = self->defaultFamily();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QFont* QFont_resolve(const QFont* self, QFont* param1) {
	return new QFont(self->resolve(*param1));
}

unsigned int QFont_resolveMask(const QFont* self) {
	uint _ret = self->resolveMask();
	return static_cast<unsigned int>(_ret);
}

void QFont_setResolveMask(QFont* self, unsigned int mask) {
	self->setResolveMask(static_cast<uint>(mask));
}

void QFont_setLegacyWeight(QFont* self, int legacyWeight) {
	self->setLegacyWeight(static_cast<int>(legacyWeight));
}

int QFont_legacyWeight(const QFont* self) {
	return self->legacyWeight();
}

void QFont_setStyleHint_QFont_StyleHint_QFont_StyleStrategy(QFont* self, int param1, int param2) {
	self->setStyleHint(static_cast<QFont::StyleHint>(param1), static_cast<QFont::StyleStrategy>(param2));
}

const QMetaObject* QFont_staticMetaObject() { return &QFont::staticMetaObject; }
void QFont_delete(QFont* self) {
	delete self;
}

QFont__Tag* QFont__Tag_new() {
	return new (std::nothrow) QFont__Tag();
}

QFont__Tag* QFont__Tag_new_from(QFont__Tag* from) {
	return new (std::nothrow) QFont__Tag(*from);
}

bool QFont__Tag_isValid(const QFont__Tag* self) {
	return self->isValid();
}

unsigned int QFont__Tag_value(const QFont__Tag* self) {
	quint32 _ret = self->value();
	return static_cast<unsigned int>(_ret);
}

struct seaqt_string QFont__Tag_toString(const QFont__Tag* self) {
	QByteArray _qb = self->toString();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QFont__Tag_operatorAssign(QFont__Tag* self, QFont__Tag* from) {
	self->operator=(*from);
}

void QFont__Tag_delete(QFont__Tag* self) {
	delete self;
}

