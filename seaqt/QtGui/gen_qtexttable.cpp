#include <QChildEvent>
#include <QEvent>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTextCharFormat>
#include <QTextCursor>
#include <QTextDocument>
#include <QTextFrame>
#define WORKAROUND_INNER_CLASS_DEFINITION_QTextFrame__iterator
#include <QTextObject>
#include <QTextTable>
#include <QTextTableCell>
#include <QTextTableFormat>
#include <QTimerEvent>
#include <qtexttable.h>
#include "gen_qtexttable.h"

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

QTextTableCell* QTextTableCell_new() {
	return new (std::nothrow) QTextTableCell();
}

QTextTableCell* QTextTableCell_new_from(QTextTableCell* from) {
	return new (std::nothrow) QTextTableCell(*from);
}

void QTextTableCell_operatorAssign(QTextTableCell* self, QTextTableCell* from) {
	self->operator=(*from);
}

void QTextTableCell_setFormat(QTextTableCell* self, QTextCharFormat* format) {
	self->setFormat(*format);
}

QTextCharFormat* QTextTableCell_format(const QTextTableCell* self) {
	return new QTextCharFormat(self->format());
}

int QTextTableCell_row(const QTextTableCell* self) {
	return self->row();
}

int QTextTableCell_column(const QTextTableCell* self) {
	return self->column();
}

int QTextTableCell_rowSpan(const QTextTableCell* self) {
	return self->rowSpan();
}

int QTextTableCell_columnSpan(const QTextTableCell* self) {
	return self->columnSpan();
}

bool QTextTableCell_isValid(const QTextTableCell* self) {
	return self->isValid();
}

QTextCursor* QTextTableCell_firstCursorPosition(const QTextTableCell* self) {
	return new QTextCursor(self->firstCursorPosition());
}

QTextCursor* QTextTableCell_lastCursorPosition(const QTextTableCell* self) {
	return new QTextCursor(self->lastCursorPosition());
}

int QTextTableCell_firstPosition(const QTextTableCell* self) {
	return self->firstPosition();
}

int QTextTableCell_lastPosition(const QTextTableCell* self) {
	return self->lastPosition();
}

bool QTextTableCell_operatorEqual(const QTextTableCell* self, QTextTableCell* other) {
	return (*self == *other);
}

bool QTextTableCell_operatorNotEqual(const QTextTableCell* self, QTextTableCell* other) {
	return (*self != *other);
}

QTextFrame__iterator* QTextTableCell_begin(const QTextTableCell* self) {
	return new QTextFrame::iterator(self->begin());
}

QTextFrame__iterator* QTextTableCell_end(const QTextTableCell* self) {
	return new QTextFrame::iterator(self->end());
}

int QTextTableCell_tableCellFormatIndex(const QTextTableCell* self) {
	return self->tableCellFormatIndex();
}

void QTextTableCell_delete(QTextTableCell* self) {
	delete self;
}

class VirtualQTextTable final : public QTextTable {
	const QTextTable_VTable* vtbl;
public:
	friend void* QTextTable_vdata(VirtualQTextTable* self);
	friend VirtualQTextTable* vdata_QTextTable(void* vdata);

	VirtualQTextTable(const QTextTable_VTable* vtbl, QTextDocument* doc): QTextTable(doc), vtbl(vtbl) {}

	virtual ~VirtualQTextTable() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QTextTable::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QTextTable_virtualbase_metaObject(const VirtualQTextTable* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QTextTable::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QTextTable_virtualbase_metacast(VirtualQTextTable* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QTextTable::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QTextTable_virtualbase_metacall(VirtualQTextTable* self, int param1, int param2, void** param3);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QTextTable::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QTextTable_virtualbase_event(VirtualQTextTable* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QTextTable::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QTextTable_virtualbase_eventFilter(VirtualQTextTable* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QTextTable::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QTextTable_virtualbase_timerEvent(VirtualQTextTable* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QTextTable::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QTextTable_virtualbase_childEvent(VirtualQTextTable* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QTextTable::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QTextTable_virtualbase_customEvent(VirtualQTextTable* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QTextTable::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QTextTable_virtualbase_connectNotify(VirtualQTextTable* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QTextTable::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QTextTable_virtualbase_disconnectNotify(VirtualQTextTable* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QObject* QTextTable_protectedbase_sender(const VirtualQTextTable* self);
	friend int QTextTable_protectedbase_senderSignalIndex(const VirtualQTextTable* self);
	friend int QTextTable_protectedbase_receivers(const VirtualQTextTable* self, const char* signal);
	friend bool QTextTable_protectedbase_isSignalConnected(const VirtualQTextTable* self, QMetaMethod* signal);
};

VirtualQTextTable* QTextTable_new(const QTextTable_VTable* vtbl, size_t vdata, QTextDocument* doc) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQTextTable>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQTextTable(vtbl, doc) : nullptr;
}

void QTextTable_virtbase(QTextTable* src, QTextFrame** outptr_QTextFrame) {
	*outptr_QTextFrame = static_cast<QTextFrame*>(src);
}

QMetaObject* QTextTable_metaObject(const QTextTable* self) {
	return (QMetaObject*) self->metaObject();
}

void* QTextTable_metacast(QTextTable* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QTextTable_metacall(QTextTable* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QTextTable_tr_s(const char* s) {
	QString _ret = QTextTable::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QTextTable_trUtf8_s(const char* s) {
	QString _ret = QTextTable::trUtf8(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QTextTable_resize(QTextTable* self, int rows, int cols) {
	self->resize(static_cast<int>(rows), static_cast<int>(cols));
}

void QTextTable_insertRows(QTextTable* self, int pos, int num) {
	self->insertRows(static_cast<int>(pos), static_cast<int>(num));
}

void QTextTable_insertColumns(QTextTable* self, int pos, int num) {
	self->insertColumns(static_cast<int>(pos), static_cast<int>(num));
}

void QTextTable_appendRows(QTextTable* self, int count) {
	self->appendRows(static_cast<int>(count));
}

void QTextTable_appendColumns(QTextTable* self, int count) {
	self->appendColumns(static_cast<int>(count));
}

void QTextTable_removeRows(QTextTable* self, int pos, int num) {
	self->removeRows(static_cast<int>(pos), static_cast<int>(num));
}

void QTextTable_removeColumns(QTextTable* self, int pos, int num) {
	self->removeColumns(static_cast<int>(pos), static_cast<int>(num));
}

void QTextTable_mergeCells_row_col_numRows_numCols(QTextTable* self, int row, int col, int numRows, int numCols) {
	self->mergeCells(static_cast<int>(row), static_cast<int>(col), static_cast<int>(numRows), static_cast<int>(numCols));
}

void QTextTable_mergeCells_cursor(QTextTable* self, QTextCursor* cursor) {
	self->mergeCells(*cursor);
}

void QTextTable_splitCell(QTextTable* self, int row, int col, int numRows, int numCols) {
	self->splitCell(static_cast<int>(row), static_cast<int>(col), static_cast<int>(numRows), static_cast<int>(numCols));
}

int QTextTable_rows(const QTextTable* self) {
	return self->rows();
}

int QTextTable_columns(const QTextTable* self) {
	return self->columns();
}

QTextTableCell* QTextTable_cellAt_row_col(const QTextTable* self, int row, int col) {
	return new QTextTableCell(self->cellAt(static_cast<int>(row), static_cast<int>(col)));
}

QTextTableCell* QTextTable_cellAt_position(const QTextTable* self, int position) {
	return new QTextTableCell(self->cellAt(static_cast<int>(position)));
}

QTextTableCell* QTextTable_cellAt_c(const QTextTable* self, QTextCursor* c) {
	return new QTextTableCell(self->cellAt(*c));
}

QTextCursor* QTextTable_rowStart(const QTextTable* self, QTextCursor* c) {
	return new QTextCursor(self->rowStart(*c));
}

QTextCursor* QTextTable_rowEnd(const QTextTable* self, QTextCursor* c) {
	return new QTextCursor(self->rowEnd(*c));
}

void QTextTable_setFormat(QTextTable* self, QTextTableFormat* format) {
	self->setFormat(*format);
}

QTextTableFormat* QTextTable_format(const QTextTable* self) {
	return new QTextTableFormat(self->format());
}

struct seaqt_string QTextTable_tr_s_c(const char* s, const char* c) {
	QString _ret = QTextTable::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QTextTable_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QTextTable::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QTextTable_trUtf8_s_c(const char* s, const char* c) {
	QString _ret = QTextTable::trUtf8(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QTextTable_trUtf8_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QTextTable::trUtf8(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

const QMetaObject* QTextTable_staticMetaObject() { return &QTextTable::staticMetaObject; }
void* QTextTable_vdata(VirtualQTextTable* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQTextTable>()); }
VirtualQTextTable* vdata_QTextTable(void* vdata) { return reinterpret_cast<VirtualQTextTable*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQTextTable>()); }

QMetaObject* QTextTable_virtualbase_metaObject(const VirtualQTextTable* self) {

	return (QMetaObject*) self->QTextTable::metaObject();
}

void* QTextTable_virtualbase_metacast(VirtualQTextTable* self, const char* param1) {

	return self->QTextTable::qt_metacast(param1);
}

int QTextTable_virtualbase_metacall(VirtualQTextTable* self, int param1, int param2, void** param3) {

	return self->QTextTable::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

bool QTextTable_virtualbase_event(VirtualQTextTable* self, QEvent* event) {

	return self->QTextTable::event(event);
}

bool QTextTable_virtualbase_eventFilter(VirtualQTextTable* self, QObject* watched, QEvent* event) {

	return self->QTextTable::eventFilter(watched, event);
}

void QTextTable_virtualbase_timerEvent(VirtualQTextTable* self, QTimerEvent* event) {

	self->QTextTable::timerEvent(event);
}

void QTextTable_virtualbase_childEvent(VirtualQTextTable* self, QChildEvent* event) {

	self->QTextTable::childEvent(event);
}

void QTextTable_virtualbase_customEvent(VirtualQTextTable* self, QEvent* event) {

	self->QTextTable::customEvent(event);
}

void QTextTable_virtualbase_connectNotify(VirtualQTextTable* self, QMetaMethod* signal) {

	self->QTextTable::connectNotify(*signal);
}

void QTextTable_virtualbase_disconnectNotify(VirtualQTextTable* self, QMetaMethod* signal) {

	self->QTextTable::disconnectNotify(*signal);
}

QObject* QTextTable_protectedbase_sender(const VirtualQTextTable* self) {
	return self->QTextTable::sender();
}

int QTextTable_protectedbase_senderSignalIndex(const VirtualQTextTable* self) {
	return self->QTextTable::senderSignalIndex();
}

int QTextTable_protectedbase_receivers(const VirtualQTextTable* self, const char* signal) {
	return self->QTextTable::receivers(signal);
}

bool QTextTable_protectedbase_isSignalConnected(const VirtualQTextTable* self, QMetaMethod* signal) {
	return self->QTextTable::isSignalConnected(*signal);
}

void QTextTable_delete(QTextTable* self) {
	delete self;
}

