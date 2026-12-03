#include <QAnyStringView>
#include <QString>
#include <QByteArray>
#include <QAnyStringView>
#include <QCalendar>
#define WORKAROUND_INNER_CLASS_DEFINITION_QCalendar__SystemId
#define WORKAROUND_INNER_CLASS_DEFINITION_QCalendar__YearMonthDay
#include <QDate>
#include <QList>
#include <QLocale>
#include <QMetaObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qcalendar.h>
#include "gen_qcalendar.h"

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

QCalendar* QCalendar_new() {
	return new (std::nothrow) QCalendar();
}

QCalendar* QCalendar_new_system(int system) {
	return new (std::nothrow) QCalendar(static_cast<QCalendar::System>(system));
}

QCalendar* QCalendar_new_name(struct seaqt_string name) {
	QAnyStringView name_QString = QAnyStringView(name.data, name.len);
	return new (std::nothrow) QCalendar(name_QString);
}

QCalendar* QCalendar_new_id(QCalendar__SystemId* id) {
	return new (std::nothrow) QCalendar(*id);
}

bool QCalendar_isValid(const QCalendar* self) {
	return self->isValid();
}

int QCalendar_daysInMonth_month(const QCalendar* self, int month) {
	return self->daysInMonth(static_cast<int>(month));
}

int QCalendar_daysInYear(const QCalendar* self, int year) {
	return self->daysInYear(static_cast<int>(year));
}

int QCalendar_monthsInYear(const QCalendar* self, int year) {
	return self->monthsInYear(static_cast<int>(year));
}

bool QCalendar_isDateValid(const QCalendar* self, int year, int month, int day) {
	return self->isDateValid(static_cast<int>(year), static_cast<int>(month), static_cast<int>(day));
}

bool QCalendar_isLeapYear(const QCalendar* self, int year) {
	return self->isLeapYear(static_cast<int>(year));
}

bool QCalendar_isGregorian(const QCalendar* self) {
	return self->isGregorian();
}

bool QCalendar_isLunar(const QCalendar* self) {
	return self->isLunar();
}

bool QCalendar_isLuniSolar(const QCalendar* self) {
	return self->isLuniSolar();
}

bool QCalendar_isSolar(const QCalendar* self) {
	return self->isSolar();
}

bool QCalendar_isProleptic(const QCalendar* self) {
	return self->isProleptic();
}

bool QCalendar_hasYearZero(const QCalendar* self) {
	return self->hasYearZero();
}

int QCalendar_maximumDaysInMonth(const QCalendar* self) {
	return self->maximumDaysInMonth();
}

int QCalendar_minimumDaysInMonth(const QCalendar* self) {
	return self->minimumDaysInMonth();
}

int QCalendar_maximumMonthsInYear(const QCalendar* self) {
	return self->maximumMonthsInYear();
}

struct seaqt_string QCalendar_name(const QCalendar* self) {
	QString _ret = self->name();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QDate* QCalendar_dateFromParts_year_month_day(const QCalendar* self, int year, int month, int day) {
	return new QDate(self->dateFromParts(static_cast<int>(year), static_cast<int>(month), static_cast<int>(day)));
}

QDate* QCalendar_dateFromParts_parts(const QCalendar* self, QCalendar__YearMonthDay* parts) {
	return new QDate(self->dateFromParts(*parts));
}

QDate* QCalendar_matchCenturyToWeekday(const QCalendar* self, QCalendar__YearMonthDay* parts, int dow) {
	return new QDate(self->matchCenturyToWeekday(*parts, static_cast<int>(dow)));
}

QCalendar__YearMonthDay* QCalendar_partsFromDate(const QCalendar* self, QDate* date) {
	return new QCalendar::YearMonthDay(self->partsFromDate(*date));
}

int QCalendar_dayOfWeek(const QCalendar* self, QDate* date) {
	return self->dayOfWeek(*date);
}

struct seaqt_string QCalendar_monthName_locale_month(const QCalendar* self, QLocale* locale, int month) {
	QString _ret = self->monthName(*locale, static_cast<int>(month));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_standaloneMonthName_locale_month(const QCalendar* self, QLocale* locale, int month) {
	QString _ret = self->standaloneMonthName(*locale, static_cast<int>(month));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_weekDayName_locale_day(const QCalendar* self, QLocale* locale, int day) {
	QString _ret = self->weekDayName(*locale, static_cast<int>(day));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_standaloneWeekDayName_locale_day(const QCalendar* self, QLocale* locale, int day) {
	QString _ret = self->standaloneWeekDayName(*locale, static_cast<int>(day));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_array /* of struct seaqt_string */  QCalendar_availableCalendars() {
	QStringList _ret = QCalendar::availableCalendars();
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

int QCalendar_daysInMonth_month_year(const QCalendar* self, int month, int year) {
	return self->daysInMonth(static_cast<int>(month), static_cast<int>(year));
}

struct seaqt_string QCalendar_monthName_locale_month_year(const QCalendar* self, QLocale* locale, int month, int year) {
	QString _ret = self->monthName(*locale, static_cast<int>(month), static_cast<int>(year));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_monthName_locale_month_year_format(const QCalendar* self, QLocale* locale, int month, int year, int format) {
	QString _ret = self->monthName(*locale, static_cast<int>(month), static_cast<int>(year), static_cast<QLocale::FormatType>(format));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_standaloneMonthName_locale_month_year(const QCalendar* self, QLocale* locale, int month, int year) {
	QString _ret = self->standaloneMonthName(*locale, static_cast<int>(month), static_cast<int>(year));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_standaloneMonthName_locale_month_year_format(const QCalendar* self, QLocale* locale, int month, int year, int format) {
	QString _ret = self->standaloneMonthName(*locale, static_cast<int>(month), static_cast<int>(year), static_cast<QLocale::FormatType>(format));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_weekDayName_locale_day_format(const QCalendar* self, QLocale* locale, int day, int format) {
	QString _ret = self->weekDayName(*locale, static_cast<int>(day), static_cast<QLocale::FormatType>(format));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QCalendar_standaloneWeekDayName_locale_day_format(const QCalendar* self, QLocale* locale, int day, int format) {
	QString _ret = self->standaloneWeekDayName(*locale, static_cast<int>(day), static_cast<QLocale::FormatType>(format));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QCalendar_staticMetaObject() { return &QCalendar::staticMetaObject; }
void QCalendar_delete(QCalendar* self) {
	delete self;
}

QCalendar__YearMonthDay* QCalendar__YearMonthDay_new() {
	return new (std::nothrow) QCalendar__YearMonthDay();
}

QCalendar__YearMonthDay* QCalendar__YearMonthDay_new_y(int y) {
	return new (std::nothrow) QCalendar__YearMonthDay(static_cast<int>(y));
}

QCalendar__YearMonthDay* QCalendar__YearMonthDay_new_y_m(int y, int m) {
	return new (std::nothrow) QCalendar__YearMonthDay(static_cast<int>(y), static_cast<int>(m));
}

QCalendar__YearMonthDay* QCalendar__YearMonthDay_new_y_m_d(int y, int m, int d) {
	return new (std::nothrow) QCalendar__YearMonthDay(static_cast<int>(y), static_cast<int>(m), static_cast<int>(d));
}

bool QCalendar__YearMonthDay_isValid(const QCalendar__YearMonthDay* self) {
	return self->isValid();
}

int QCalendar__YearMonthDay_year(const QCalendar__YearMonthDay* self) {
	return self->year;
}

void QCalendar__YearMonthDay_setYear(QCalendar__YearMonthDay* self, int year) {
	self->year = static_cast<int>(year);
}

int QCalendar__YearMonthDay_month(const QCalendar__YearMonthDay* self) {
	return self->month;
}

void QCalendar__YearMonthDay_setMonth(QCalendar__YearMonthDay* self, int month) {
	self->month = static_cast<int>(month);
}

int QCalendar__YearMonthDay_day(const QCalendar__YearMonthDay* self) {
	return self->day;
}

void QCalendar__YearMonthDay_setDay(QCalendar__YearMonthDay* self, int day) {
	self->day = static_cast<int>(day);
}

void QCalendar__YearMonthDay_delete(QCalendar__YearMonthDay* self) {
	delete self;
}

QCalendar__SystemId* QCalendar__SystemId_new() {
	return new (std::nothrow) QCalendar__SystemId();
}

size_t QCalendar__SystemId_index(const QCalendar__SystemId* self) {
	return self->index();
}

bool QCalendar__SystemId_isValid(const QCalendar__SystemId* self) {
	return self->isValid();
}

void QCalendar__SystemId_delete(QCalendar__SystemId* self) {
	delete self;
}

