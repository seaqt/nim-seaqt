#include <QList>
#include <QPageSize>
#include <QPair>
#include <QPrinter>
#include <QPrinterInfo>
#include <QSizeF>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qprinterinfo.h>
#include "gen_qprinterinfo.h"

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

QPrinterInfo* QPrinterInfo_new() {
	return new (std::nothrow) QPrinterInfo();
}

QPrinterInfo* QPrinterInfo_new_from(QPrinterInfo* from) {
	return new (std::nothrow) QPrinterInfo(*from);
}

QPrinterInfo* QPrinterInfo_new_printer(QPrinter* printer) {
	return new (std::nothrow) QPrinterInfo(*printer);
}

void QPrinterInfo_operatorAssign(QPrinterInfo* self, QPrinterInfo* from) {
	self->operator=(*from);
}

struct seaqt_string QPrinterInfo_printerName(const QPrinterInfo* self) {
	QString _ret = self->printerName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPrinterInfo_description(const QPrinterInfo* self) {
	QString _ret = self->description();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPrinterInfo_location(const QPrinterInfo* self) {
	QString _ret = self->location();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QPrinterInfo_makeAndModel(const QPrinterInfo* self) {
	QString _ret = self->makeAndModel();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QPrinterInfo_isNull(const QPrinterInfo* self) {
	return self->isNull();
}

bool QPrinterInfo_isDefault(const QPrinterInfo* self) {
	return self->isDefault();
}

bool QPrinterInfo_isRemote(const QPrinterInfo* self) {
	return self->isRemote();
}

int QPrinterInfo_state(const QPrinterInfo* self) {
	QPrinter::PrinterState _ret = self->state();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of QPageSize* */  QPrinterInfo_supportedPageSizes(const QPrinterInfo* self) {
	QList<QPageSize> _ret = self->supportedPageSizes();
	// Convert QList<> from C++ memory to manually-managed C memory
	QPageSize** _arr = static_cast<QPageSize**>(malloc(sizeof(QPageSize*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QPageSize(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QPageSize* QPrinterInfo_defaultPageSize(const QPrinterInfo* self) {
	return new QPageSize(self->defaultPageSize());
}

bool QPrinterInfo_supportsCustomPageSizes(const QPrinterInfo* self) {
	return self->supportsCustomPageSizes();
}

QPageSize* QPrinterInfo_minimumPhysicalPageSize(const QPrinterInfo* self) {
	return new QPageSize(self->minimumPhysicalPageSize());
}

QPageSize* QPrinterInfo_maximumPhysicalPageSize(const QPrinterInfo* self) {
	return new QPageSize(self->maximumPhysicalPageSize());
}

struct seaqt_array /* of int */  QPrinterInfo_supportedPaperSizes(const QPrinterInfo* self) {
	QList<QPrinter::PaperSize> _ret = self->supportedPaperSizes();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QPagedPaintDevice::PageSize _lv_ret = _ret[i];
		_arr[i] = static_cast<int>(_lv_ret);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of struct seaqt_map  tuple of struct seaqt_string and QSizeF*   */  QPrinterInfo_supportedSizesWithNames(const QPrinterInfo* self) {
	QList<QPair<QString, QSizeF>> _ret = self->supportedSizesWithNames();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_map /* tuple of struct seaqt_string and QSizeF* */ * _arr = static_cast<struct seaqt_map /* tuple of struct seaqt_string and QSizeF* */ *>(malloc(sizeof(struct seaqt_map /* tuple of struct seaqt_string and QSizeF* */ ) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QPair<QString, QSizeF> _lv_ret = _ret[i];
		// Convert QPair<> from C++ memory to manually-managed C memory
		struct seaqt_string* _lv_first_arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string)));
		QSizeF** _lv_second_arr = static_cast<QSizeF**>(malloc(sizeof(QSizeF*)));
		QString _lv_first_ret = _lv_ret.first;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray _lv_first_b = _lv_first_ret.toUtf8();
		struct seaqt_string _lv_first_ms;
		_lv_first_ms.len = _lv_first_b.length();
		_lv_first_ms.data = static_cast<char*>(malloc(_lv_first_ms.len));
		memcpy(_lv_first_ms.data, _lv_first_b.data(), _lv_first_ms.len);
		_lv_first_arr[0] = _lv_first_ms;
		_lv_second_arr[0] = new QSizeF(_lv_ret.second);
		struct seaqt_map _lv_out;
		_lv_out.len = 1;
		_lv_out.keys = static_cast<void*>(_lv_first_arr);
		_lv_out.values = static_cast<void*>(_lv_second_arr);
		_arr[i] = _lv_out;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of int */  QPrinterInfo_supportedResolutions(const QPrinterInfo* self) {
	QList<int> _ret = self->supportedResolutions();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

int QPrinterInfo_defaultDuplexMode(const QPrinterInfo* self) {
	QPrinter::DuplexMode _ret = self->defaultDuplexMode();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of int */  QPrinterInfo_supportedDuplexModes(const QPrinterInfo* self) {
	QList<QPrinter::DuplexMode> _ret = self->supportedDuplexModes();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QPrinter::DuplexMode _lv_ret = _ret[i];
		_arr[i] = static_cast<int>(_lv_ret);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

int QPrinterInfo_defaultColorMode(const QPrinterInfo* self) {
	QPrinter::ColorMode _ret = self->defaultColorMode();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of int */  QPrinterInfo_supportedColorModes(const QPrinterInfo* self) {
	QList<QPrinter::ColorMode> _ret = self->supportedColorModes();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QPrinter::ColorMode _lv_ret = _ret[i];
		_arr[i] = static_cast<int>(_lv_ret);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of struct seaqt_string */  QPrinterInfo_availablePrinterNames() {
	QStringList _ret = QPrinterInfo::availablePrinterNames();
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

struct seaqt_array /* of QPrinterInfo* */  QPrinterInfo_availablePrinters() {
	QList<QPrinterInfo> _ret = QPrinterInfo::availablePrinters();
	// Convert QList<> from C++ memory to manually-managed C memory
	QPrinterInfo** _arr = static_cast<QPrinterInfo**>(malloc(sizeof(QPrinterInfo*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QPrinterInfo(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QPrinterInfo_defaultPrinterName() {
	QString _ret = QPrinterInfo::defaultPrinterName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QPrinterInfo* QPrinterInfo_defaultPrinter() {
	return new QPrinterInfo(QPrinterInfo::defaultPrinter());
}

QPrinterInfo* QPrinterInfo_printerInfo(struct seaqt_string printerName) {
	QString printerName_QString = QString::fromUtf8(printerName.data, printerName.len);
	return new QPrinterInfo(QPrinterInfo::printerInfo(printerName_QString));
}

void QPrinterInfo_delete(QPrinterInfo* self) {
	delete self;
}

