#include <QAbstractItemModel>
#include <QBrush>
#include <QByteArray>
#include <QChildEvent>
#include <QDataStream>
#include <QEvent>
#include <QFont>
#include <QHash>
#include <QIcon>
#include <QList>
#include <QMap>
#include <QMetaMethod>
#include <QMetaObject>
#include <QMimeData>
#include <QModelIndex>
#include <QModelRoleDataSpan>
#include <QObject>
#include <QSize>
#include <QStandardItem>
#include <QStandardItemModel>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <QVariant>
#include <qstandarditemmodel.h>
#include "gen_qstandarditemmodel.h"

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

class VirtualQStandardItem final : public QStandardItem {
	const QStandardItem_VTable* vtbl;
public:
	friend void* QStandardItem_vdata(VirtualQStandardItem* self);
	friend VirtualQStandardItem* vdata_QStandardItem(void* vdata);

	VirtualQStandardItem(const QStandardItem_VTable* vtbl): QStandardItem(), vtbl(vtbl) {}
	VirtualQStandardItem(const QStandardItem_VTable* vtbl, const QString& text): QStandardItem(text), vtbl(vtbl) {}
	VirtualQStandardItem(const QStandardItem_VTable* vtbl, const QIcon& icon, const QString& text): QStandardItem(icon, text), vtbl(vtbl) {}
	VirtualQStandardItem(const QStandardItem_VTable* vtbl, int rows): QStandardItem(rows), vtbl(vtbl) {}
	VirtualQStandardItem(const QStandardItem_VTable* vtbl, int rows, int columns): QStandardItem(rows, columns), vtbl(vtbl) {}

	virtual ~VirtualQStandardItem() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QVariant data(int role) const override {
		if (vtbl->data == 0) {
			return QStandardItem::data(role);
		}

		int sigval1 = role;
		QVariant* callback_return_value = vtbl->data(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QStandardItem_virtualbase_data(const VirtualQStandardItem* self, int role);

	virtual void multiData(QModelRoleDataSpan roleDataSpan) const override {
		if (vtbl->multiData == 0) {
			QStandardItem::multiData(roleDataSpan);
			return;
		}

		QModelRoleDataSpan* sigval1 = new QModelRoleDataSpan(roleDataSpan);
		vtbl->multiData(this, sigval1);
	}

	friend void QStandardItem_virtualbase_multiData(const VirtualQStandardItem* self, QModelRoleDataSpan* roleDataSpan);

	virtual void setData(const QVariant& value, int role) override {
		if (vtbl->setData == 0) {
			QStandardItem::setData(value, role);
			return;
		}

		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval1 = const_cast<QVariant*>(&value_ret);
		int sigval2 = role;
		vtbl->setData(this, sigval1, sigval2);
	}

	friend void QStandardItem_virtualbase_setData(VirtualQStandardItem* self, QVariant* value, int role);

	virtual QStandardItem* clone() const override {
		if (vtbl->clone == 0) {
			return QStandardItem::clone();
		}

		QStandardItem* callback_return_value = vtbl->clone(this);
		return callback_return_value;
	}

	friend QStandardItem* QStandardItem_virtualbase_clone(const VirtualQStandardItem* self);

	virtual int type() const override {
		if (vtbl->type == 0) {
			return QStandardItem::type();
		}

		int callback_return_value = vtbl->type(this);
		return static_cast<int>(callback_return_value);
	}

	friend int QStandardItem_virtualbase_type(const VirtualQStandardItem* self);

	virtual void read(QDataStream& in) override {
		if (vtbl->read == 0) {
			QStandardItem::read(in);
			return;
		}

		QDataStream& in_ret = in;
		// Cast returned reference into pointer
		QDataStream* sigval1 = &in_ret;
		vtbl->read(this, sigval1);
	}

	friend void QStandardItem_virtualbase_read(VirtualQStandardItem* self, QDataStream* in);

	virtual void write(QDataStream& out) const override {
		if (vtbl->write == 0) {
			QStandardItem::write(out);
			return;
		}

		QDataStream& out_ret = out;
		// Cast returned reference into pointer
		QDataStream* sigval1 = &out_ret;
		vtbl->write(this, sigval1);
	}

	friend void QStandardItem_virtualbase_write(const VirtualQStandardItem* self, QDataStream* out);

	virtual bool operator<(const QStandardItem& other) const override {
		if (vtbl->operatorLesser == 0) {
			return QStandardItem::operator<(other);
		}

		const QStandardItem& other_ret = other;
		// Cast returned reference into pointer
		QStandardItem* sigval1 = const_cast<QStandardItem*>(&other_ret);
		bool callback_return_value = vtbl->operatorLesser(this, sigval1);
		return callback_return_value;
	}

	friend bool QStandardItem_virtualbase_operatorLesser(const VirtualQStandardItem* self, QStandardItem* other);

	// Wrappers to allow calling protected methods:
	friend void QStandardItem_protectedbase_emitDataChanged(VirtualQStandardItem* self);
};

VirtualQStandardItem* QStandardItem_new(const QStandardItem_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItem>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItem(vtbl) : nullptr;
}

VirtualQStandardItem* QStandardItem_new_text(const QStandardItem_VTable* vtbl, size_t vdata, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItem>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItem(vtbl, text_QString) : nullptr;
}

VirtualQStandardItem* QStandardItem_new_icon_text(const QStandardItem_VTable* vtbl, size_t vdata, QIcon* icon, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItem>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItem(vtbl, *icon, text_QString) : nullptr;
}

VirtualQStandardItem* QStandardItem_new_rows(const QStandardItem_VTable* vtbl, size_t vdata, int rows) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItem>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItem(vtbl, static_cast<int>(rows)) : nullptr;
}

VirtualQStandardItem* QStandardItem_new_rows_columns(const QStandardItem_VTable* vtbl, size_t vdata, int rows, int columns) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItem>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItem(vtbl, static_cast<int>(rows), static_cast<int>(columns)) : nullptr;
}

QVariant* QStandardItem_data(const QStandardItem* self, int role) {
	return new QVariant(self->data(static_cast<int>(role)));
}

void QStandardItem_multiData(const QStandardItem* self, QModelRoleDataSpan* roleDataSpan) {
	self->multiData(*roleDataSpan);
}

void QStandardItem_setData(QStandardItem* self, QVariant* value, int role) {
	self->setData(*value, static_cast<int>(role));
}

void QStandardItem_clearData(QStandardItem* self) {
	self->clearData();
}

struct seaqt_string QStandardItem_text(const QStandardItem* self) {
	QString _ret = self->text();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setText(QStandardItem* self, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	self->setText(text_QString);
}

QIcon* QStandardItem_icon(const QStandardItem* self) {
	return new QIcon(self->icon());
}

void QStandardItem_setIcon(QStandardItem* self, QIcon* icon) {
	self->setIcon(*icon);
}

struct seaqt_string QStandardItem_toolTip(const QStandardItem* self) {
	QString _ret = self->toolTip();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setToolTip(QStandardItem* self, struct seaqt_string toolTip) {
	QString toolTip_QString = QString::fromUtf8(toolTip.data, toolTip.len);
	self->setToolTip(toolTip_QString);
}

struct seaqt_string QStandardItem_statusTip(const QStandardItem* self) {
	QString _ret = self->statusTip();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setStatusTip(QStandardItem* self, struct seaqt_string statusTip) {
	QString statusTip_QString = QString::fromUtf8(statusTip.data, statusTip.len);
	self->setStatusTip(statusTip_QString);
}

struct seaqt_string QStandardItem_whatsThis(const QStandardItem* self) {
	QString _ret = self->whatsThis();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setWhatsThis(QStandardItem* self, struct seaqt_string whatsThis) {
	QString whatsThis_QString = QString::fromUtf8(whatsThis.data, whatsThis.len);
	self->setWhatsThis(whatsThis_QString);
}

QSize* QStandardItem_sizeHint(const QStandardItem* self) {
	return new QSize(self->sizeHint());
}

void QStandardItem_setSizeHint(QStandardItem* self, QSize* sizeHint) {
	self->setSizeHint(*sizeHint);
}

QFont* QStandardItem_font(const QStandardItem* self) {
	return new QFont(self->font());
}

void QStandardItem_setFont(QStandardItem* self, QFont* font) {
	self->setFont(*font);
}

int QStandardItem_textAlignment(const QStandardItem* self) {
	Qt::Alignment _ret = self->textAlignment();
	return static_cast<int>(_ret);
}

void QStandardItem_setTextAlignment(QStandardItem* self, int textAlignment) {
	self->setTextAlignment(static_cast<Qt::Alignment>(textAlignment));
}

QBrush* QStandardItem_background(const QStandardItem* self) {
	return new QBrush(self->background());
}

void QStandardItem_setBackground(QStandardItem* self, QBrush* brush) {
	self->setBackground(*brush);
}

QBrush* QStandardItem_foreground(const QStandardItem* self) {
	return new QBrush(self->foreground());
}

void QStandardItem_setForeground(QStandardItem* self, QBrush* brush) {
	self->setForeground(*brush);
}

int QStandardItem_checkState(const QStandardItem* self) {
	Qt::CheckState _ret = self->checkState();
	return static_cast<int>(_ret);
}

void QStandardItem_setCheckState(QStandardItem* self, int checkState) {
	self->setCheckState(static_cast<Qt::CheckState>(checkState));
}

struct seaqt_string QStandardItem_accessibleText(const QStandardItem* self) {
	QString _ret = self->accessibleText();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setAccessibleText(QStandardItem* self, struct seaqt_string accessibleText) {
	QString accessibleText_QString = QString::fromUtf8(accessibleText.data, accessibleText.len);
	self->setAccessibleText(accessibleText_QString);
}

struct seaqt_string QStandardItem_accessibleDescription(const QStandardItem* self) {
	QString _ret = self->accessibleDescription();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItem_setAccessibleDescription(QStandardItem* self, struct seaqt_string accessibleDescription) {
	QString accessibleDescription_QString = QString::fromUtf8(accessibleDescription.data, accessibleDescription.len);
	self->setAccessibleDescription(accessibleDescription_QString);
}

int QStandardItem_flags(const QStandardItem* self) {
	Qt::ItemFlags _ret = self->flags();
	return static_cast<int>(_ret);
}

void QStandardItem_setFlags(QStandardItem* self, int flags) {
	self->setFlags(static_cast<Qt::ItemFlags>(flags));
}

bool QStandardItem_isEnabled(const QStandardItem* self) {
	return self->isEnabled();
}

void QStandardItem_setEnabled(QStandardItem* self, bool enabled) {
	self->setEnabled(enabled);
}

bool QStandardItem_isEditable(const QStandardItem* self) {
	return self->isEditable();
}

void QStandardItem_setEditable(QStandardItem* self, bool editable) {
	self->setEditable(editable);
}

bool QStandardItem_isSelectable(const QStandardItem* self) {
	return self->isSelectable();
}

void QStandardItem_setSelectable(QStandardItem* self, bool selectable) {
	self->setSelectable(selectable);
}

bool QStandardItem_isCheckable(const QStandardItem* self) {
	return self->isCheckable();
}

void QStandardItem_setCheckable(QStandardItem* self, bool checkable) {
	self->setCheckable(checkable);
}

bool QStandardItem_isAutoTristate(const QStandardItem* self) {
	return self->isAutoTristate();
}

void QStandardItem_setAutoTristate(QStandardItem* self, bool tristate) {
	self->setAutoTristate(tristate);
}

bool QStandardItem_isUserTristate(const QStandardItem* self) {
	return self->isUserTristate();
}

void QStandardItem_setUserTristate(QStandardItem* self, bool tristate) {
	self->setUserTristate(tristate);
}

bool QStandardItem_isDragEnabled(const QStandardItem* self) {
	return self->isDragEnabled();
}

void QStandardItem_setDragEnabled(QStandardItem* self, bool dragEnabled) {
	self->setDragEnabled(dragEnabled);
}

bool QStandardItem_isDropEnabled(const QStandardItem* self) {
	return self->isDropEnabled();
}

void QStandardItem_setDropEnabled(QStandardItem* self, bool dropEnabled) {
	self->setDropEnabled(dropEnabled);
}

QStandardItem* QStandardItem_parent(const QStandardItem* self) {
	return self->parent();
}

int QStandardItem_row(const QStandardItem* self) {
	return self->row();
}

int QStandardItem_column(const QStandardItem* self) {
	return self->column();
}

QModelIndex* QStandardItem_index(const QStandardItem* self) {
	return new QModelIndex(self->index());
}

QStandardItemModel* QStandardItem_model(const QStandardItem* self) {
	return self->model();
}

int QStandardItem_rowCount(const QStandardItem* self) {
	return self->rowCount();
}

void QStandardItem_setRowCount(QStandardItem* self, int rows) {
	self->setRowCount(static_cast<int>(rows));
}

int QStandardItem_columnCount(const QStandardItem* self) {
	return self->columnCount();
}

void QStandardItem_setColumnCount(QStandardItem* self, int columns) {
	self->setColumnCount(static_cast<int>(columns));
}

bool QStandardItem_hasChildren(const QStandardItem* self) {
	return self->hasChildren();
}

QStandardItem* QStandardItem_child_row(const QStandardItem* self, int row) {
	return self->child(static_cast<int>(row));
}

void QStandardItem_setChild_row_column_item(QStandardItem* self, int row, int column, QStandardItem* item) {
	self->setChild(static_cast<int>(row), static_cast<int>(column), item);
}

void QStandardItem_setChild_row_item(QStandardItem* self, int row, QStandardItem* item) {
	self->setChild(static_cast<int>(row), item);
}

void QStandardItem_insertRow_row_items(QStandardItem* self, int row, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->insertRow(static_cast<int>(row), items_QList);
}

void QStandardItem_insertColumn(QStandardItem* self, int column, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->insertColumn(static_cast<int>(column), items_QList);
}

void QStandardItem_insertRows_row_items(QStandardItem* self, int row, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->insertRows(static_cast<int>(row), items_QList);
}

void QStandardItem_insertRows_row_count(QStandardItem* self, int row, int count) {
	self->insertRows(static_cast<int>(row), static_cast<int>(count));
}

void QStandardItem_insertColumns(QStandardItem* self, int column, int count) {
	self->insertColumns(static_cast<int>(column), static_cast<int>(count));
}

void QStandardItem_removeRow(QStandardItem* self, int row) {
	self->removeRow(static_cast<int>(row));
}

void QStandardItem_removeColumn(QStandardItem* self, int column) {
	self->removeColumn(static_cast<int>(column));
}

void QStandardItem_removeRows(QStandardItem* self, int row, int count) {
	self->removeRows(static_cast<int>(row), static_cast<int>(count));
}

void QStandardItem_removeColumns(QStandardItem* self, int column, int count) {
	self->removeColumns(static_cast<int>(column), static_cast<int>(count));
}

void QStandardItem_appendRow_items(QStandardItem* self, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->appendRow(items_QList);
}

void QStandardItem_appendRows(QStandardItem* self, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->appendRows(items_QList);
}

void QStandardItem_appendColumn(QStandardItem* self, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->appendColumn(items_QList);
}

void QStandardItem_insertRow_row_item(QStandardItem* self, int row, QStandardItem* item) {
	self->insertRow(static_cast<int>(row), item);
}

void QStandardItem_appendRow_item(QStandardItem* self, QStandardItem* item) {
	self->appendRow(item);
}

QStandardItem* QStandardItem_takeChild_row(QStandardItem* self, int row) {
	return self->takeChild(static_cast<int>(row));
}

struct seaqt_array /* of QStandardItem* */  QStandardItem_takeRow(QStandardItem* self, int row) {
	QList<QStandardItem *> _ret = self->takeRow(static_cast<int>(row));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of QStandardItem* */  QStandardItem_takeColumn(QStandardItem* self, int column) {
	QList<QStandardItem *> _ret = self->takeColumn(static_cast<int>(column));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QStandardItem_sortChildren_column(QStandardItem* self, int column) {
	self->sortChildren(static_cast<int>(column));
}

QStandardItem* QStandardItem_clone(const QStandardItem* self) {
	return self->clone();
}

int QStandardItem_type(const QStandardItem* self) {
	return self->type();
}

void QStandardItem_read(QStandardItem* self, QDataStream* in) {
	self->read(*in);
}

void QStandardItem_write(const QStandardItem* self, QDataStream* out) {
	self->write(*out);
}

bool QStandardItem_operatorLesser(const QStandardItem* self, QStandardItem* other) {
	return (*self < *other);
}

QStandardItem* QStandardItem_child_row_column(const QStandardItem* self, int row, int column) {
	return self->child(static_cast<int>(row), static_cast<int>(column));
}

QStandardItem* QStandardItem_takeChild_row_column(QStandardItem* self, int row, int column) {
	return self->takeChild(static_cast<int>(row), static_cast<int>(column));
}

void QStandardItem_sortChildren_column_order(QStandardItem* self, int column, int order) {
	self->sortChildren(static_cast<int>(column), static_cast<Qt::SortOrder>(order));
}

void* QStandardItem_vdata(VirtualQStandardItem* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQStandardItem>()); }
VirtualQStandardItem* vdata_QStandardItem(void* vdata) { return reinterpret_cast<VirtualQStandardItem*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQStandardItem>()); }

QVariant* QStandardItem_virtualbase_data(const VirtualQStandardItem* self, int role) {

	return new QVariant(self->QStandardItem::data(static_cast<int>(role)));
}

void QStandardItem_virtualbase_multiData(const VirtualQStandardItem* self, QModelRoleDataSpan* roleDataSpan) {

	self->QStandardItem::multiData(*roleDataSpan);
}

void QStandardItem_virtualbase_setData(VirtualQStandardItem* self, QVariant* value, int role) {

	self->QStandardItem::setData(*value, static_cast<int>(role));
}

QStandardItem* QStandardItem_virtualbase_clone(const VirtualQStandardItem* self) {

	return self->QStandardItem::clone();
}

int QStandardItem_virtualbase_type(const VirtualQStandardItem* self) {

	return self->QStandardItem::type();
}

void QStandardItem_virtualbase_read(VirtualQStandardItem* self, QDataStream* in) {

	self->QStandardItem::read(*in);
}

void QStandardItem_virtualbase_write(const VirtualQStandardItem* self, QDataStream* out) {

	self->QStandardItem::write(*out);
}

bool QStandardItem_virtualbase_operatorLesser(const VirtualQStandardItem* self, QStandardItem* other) {

	return self->QStandardItem::operator<(*other);
}

void QStandardItem_protectedbase_emitDataChanged(VirtualQStandardItem* self) {
	self->QStandardItem::emitDataChanged();
}

void QStandardItem_delete(QStandardItem* self) {
	delete self;
}

class VirtualQStandardItemModel final : public QStandardItemModel {
	const QStandardItemModel_VTable* vtbl;
public:
	friend void* QStandardItemModel_vdata(VirtualQStandardItemModel* self);
	friend VirtualQStandardItemModel* vdata_QStandardItemModel(void* vdata);

	VirtualQStandardItemModel(const QStandardItemModel_VTable* vtbl): QStandardItemModel(), vtbl(vtbl) {}
	VirtualQStandardItemModel(const QStandardItemModel_VTable* vtbl, int rows, int columns): QStandardItemModel(rows, columns), vtbl(vtbl) {}
	VirtualQStandardItemModel(const QStandardItemModel_VTable* vtbl, QObject* parent): QStandardItemModel(parent), vtbl(vtbl) {}
	VirtualQStandardItemModel(const QStandardItemModel_VTable* vtbl, int rows, int columns, QObject* parent): QStandardItemModel(rows, columns, parent), vtbl(vtbl) {}

	virtual ~VirtualQStandardItemModel() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QStandardItemModel::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QStandardItemModel_virtualbase_metaObject(const VirtualQStandardItemModel* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QStandardItemModel::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QStandardItemModel_virtualbase_metacast(VirtualQStandardItemModel* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QStandardItemModel::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_metacall(VirtualQStandardItemModel* self, int param1, int param2, void** param3);

	virtual QHash<int, QByteArray> roleNames() const override {
		if (vtbl->roleNames == 0) {
			return QStandardItemModel::roleNames();
		}

		struct seaqt_map /* of int to struct seaqt_string */  callback_return_value = vtbl->roleNames(this);
		QHash<int, QByteArray> callback_return_value_QMap;
		callback_return_value_QMap.reserve(callback_return_value.len);
		int* callback_return_value_karr = static_cast<int*>(callback_return_value.keys);
		struct seaqt_string* callback_return_value_varr = static_cast<struct seaqt_string*>(callback_return_value.values);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			QByteArray callback_return_value_varr_i_QByteArray(callback_return_value_varr[i].data, callback_return_value_varr[i].len);
			free(callback_return_value_varr[i].data);
			callback_return_value_QMap[static_cast<int>(callback_return_value_karr[i])] = callback_return_value_varr_i_QByteArray;
		}
		free(callback_return_value.keys);
		free(callback_return_value.values);
		return callback_return_value_QMap;
	}

	friend struct seaqt_map /* of int to struct seaqt_string */  QStandardItemModel_virtualbase_roleNames(const VirtualQStandardItemModel* self);

	virtual QModelIndex index(int row, int column, const QModelIndex& parent) const override {
		if (vtbl->index == 0) {
			return QStandardItemModel::index(row, column, parent);
		}

		int sigval1 = row;
		int sigval2 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		QModelIndex* callback_return_value = vtbl->index(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QStandardItemModel_virtualbase_index(const VirtualQStandardItemModel* self, int row, int column, QModelIndex* parent);

	virtual QModelIndex parent(const QModelIndex& child) const override {
		if (vtbl->parent == 0) {
			return QStandardItemModel::parent(child);
		}

		const QModelIndex& child_ret = child;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&child_ret);
		QModelIndex* callback_return_value = vtbl->parent(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QStandardItemModel_virtualbase_parent(const VirtualQStandardItemModel* self, QModelIndex* child);

	virtual int rowCount(const QModelIndex& parent) const override {
		if (vtbl->rowCount == 0) {
			return QStandardItemModel::rowCount(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		int callback_return_value = vtbl->rowCount(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_rowCount(const VirtualQStandardItemModel* self, QModelIndex* parent);

	virtual int columnCount(const QModelIndex& parent) const override {
		if (vtbl->columnCount == 0) {
			return QStandardItemModel::columnCount(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		int callback_return_value = vtbl->columnCount(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_columnCount(const VirtualQStandardItemModel* self, QModelIndex* parent);

	virtual bool hasChildren(const QModelIndex& parent) const override {
		if (vtbl->hasChildren == 0) {
			return QStandardItemModel::hasChildren(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->hasChildren(this, sigval1);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_hasChildren(const VirtualQStandardItemModel* self, QModelIndex* parent);

	virtual QVariant data(const QModelIndex& index, int role) const override {
		if (vtbl->data == 0) {
			return QStandardItemModel::data(index, role);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		int sigval2 = role;
		QVariant* callback_return_value = vtbl->data(this, sigval1, sigval2);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QStandardItemModel_virtualbase_data(const VirtualQStandardItemModel* self, QModelIndex* index, int role);

	virtual void multiData(const QModelIndex& index, QModelRoleDataSpan roleDataSpan) const override {
		if (vtbl->multiData == 0) {
			QStandardItemModel::multiData(index, roleDataSpan);
			return;
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QModelRoleDataSpan* sigval2 = new QModelRoleDataSpan(roleDataSpan);
		vtbl->multiData(this, sigval1, sigval2);
	}

	friend void QStandardItemModel_virtualbase_multiData(const VirtualQStandardItemModel* self, QModelIndex* index, QModelRoleDataSpan* roleDataSpan);

	virtual bool setData(const QModelIndex& index, const QVariant& value, int role) override {
		if (vtbl->setData == 0) {
			return QStandardItemModel::setData(index, value, role);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval2 = const_cast<QVariant*>(&value_ret);
		int sigval3 = role;
		bool callback_return_value = vtbl->setData(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_setData(VirtualQStandardItemModel* self, QModelIndex* index, QVariant* value, int role);

	virtual bool clearItemData(const QModelIndex& index) override {
		if (vtbl->clearItemData == 0) {
			return QStandardItemModel::clearItemData(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		bool callback_return_value = vtbl->clearItemData(this, sigval1);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_clearItemData(VirtualQStandardItemModel* self, QModelIndex* index);

	virtual QVariant headerData(int section, Qt::Orientation orientation, int role) const override {
		if (vtbl->headerData == 0) {
			return QStandardItemModel::headerData(section, orientation, role);
		}

		int sigval1 = section;
		Qt::Orientation orientation_ret = orientation;
		int sigval2 = static_cast<int>(orientation_ret);
		int sigval3 = role;
		QVariant* callback_return_value = vtbl->headerData(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QStandardItemModel_virtualbase_headerData(const VirtualQStandardItemModel* self, int section, int orientation, int role);

	virtual bool setHeaderData(int section, Qt::Orientation orientation, const QVariant& value, int role) override {
		if (vtbl->setHeaderData == 0) {
			return QStandardItemModel::setHeaderData(section, orientation, value, role);
		}

		int sigval1 = section;
		Qt::Orientation orientation_ret = orientation;
		int sigval2 = static_cast<int>(orientation_ret);
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval3 = const_cast<QVariant*>(&value_ret);
		int sigval4 = role;
		bool callback_return_value = vtbl->setHeaderData(this, sigval1, sigval2, sigval3, sigval4);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_setHeaderData(VirtualQStandardItemModel* self, int section, int orientation, QVariant* value, int role);

	virtual bool insertRows(int row, int count, const QModelIndex& parent) override {
		if (vtbl->insertRows == 0) {
			return QStandardItemModel::insertRows(row, count, parent);
		}

		int sigval1 = row;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->insertRows(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_insertRows(VirtualQStandardItemModel* self, int row, int count, QModelIndex* parent);

	virtual bool insertColumns(int column, int count, const QModelIndex& parent) override {
		if (vtbl->insertColumns == 0) {
			return QStandardItemModel::insertColumns(column, count, parent);
		}

		int sigval1 = column;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->insertColumns(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_insertColumns(VirtualQStandardItemModel* self, int column, int count, QModelIndex* parent);

	virtual bool removeRows(int row, int count, const QModelIndex& parent) override {
		if (vtbl->removeRows == 0) {
			return QStandardItemModel::removeRows(row, count, parent);
		}

		int sigval1 = row;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->removeRows(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_removeRows(VirtualQStandardItemModel* self, int row, int count, QModelIndex* parent);

	virtual bool removeColumns(int column, int count, const QModelIndex& parent) override {
		if (vtbl->removeColumns == 0) {
			return QStandardItemModel::removeColumns(column, count, parent);
		}

		int sigval1 = column;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->removeColumns(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_removeColumns(VirtualQStandardItemModel* self, int column, int count, QModelIndex* parent);

	virtual Qt::ItemFlags flags(const QModelIndex& index) const override {
		if (vtbl->flags == 0) {
			return QStandardItemModel::flags(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		int callback_return_value = vtbl->flags(this, sigval1);
		return static_cast<Qt::ItemFlags>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_flags(const VirtualQStandardItemModel* self, QModelIndex* index);

	virtual Qt::DropActions supportedDropActions() const override {
		if (vtbl->supportedDropActions == 0) {
			return QStandardItemModel::supportedDropActions();
		}

		int callback_return_value = vtbl->supportedDropActions(this);
		return static_cast<Qt::DropActions>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_supportedDropActions(const VirtualQStandardItemModel* self);

	virtual QMap<int, QVariant> itemData(const QModelIndex& index) const override {
		if (vtbl->itemData == 0) {
			return QStandardItemModel::itemData(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		struct seaqt_map /* of int to QVariant* */  callback_return_value = vtbl->itemData(this, sigval1);
		QMap<int, QVariant> callback_return_value_QMap;
		int* callback_return_value_karr = static_cast<int*>(callback_return_value.keys);
		QVariant** callback_return_value_varr = static_cast<QVariant**>(callback_return_value.values);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QMap[static_cast<int>(callback_return_value_karr[i])] = *(callback_return_value_varr[i]);
		}
		free(callback_return_value.keys);
		free(callback_return_value.values);
		return callback_return_value_QMap;
	}

	friend struct seaqt_map /* of int to QVariant* */  QStandardItemModel_virtualbase_itemData(const VirtualQStandardItemModel* self, QModelIndex* index);

	virtual bool setItemData(const QModelIndex& index, const QMap<int, QVariant>& roles) override {
		if (vtbl->setItemData == 0) {
			return QStandardItemModel::setItemData(index, roles);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		const QMap<int, QVariant>& roles_ret = roles;
		// Convert QMap<> from C++ memory to manually-managed C memory
		int* roles_karr = static_cast<int*>(malloc(sizeof(int) * roles_ret.size()));
		QVariant** roles_varr = static_cast<QVariant**>(malloc(sizeof(QVariant*) * roles_ret.size()));
		int roles_ctr = 0;
		for (auto roles_itr = roles_ret.keyValueBegin(); roles_itr != roles_ret.keyValueEnd(); ++roles_itr) {
			roles_karr[roles_ctr] = roles_itr->first;
			roles_varr[roles_ctr] = new QVariant(roles_itr->second);
			roles_ctr++;
		}
		struct seaqt_map roles_out;
		roles_out.len = roles_ret.size();
		roles_out.keys = static_cast<void*>(roles_karr);
		roles_out.values = static_cast<void*>(roles_varr);
		struct seaqt_map /* of int to QVariant* */  sigval2 = roles_out;
		bool callback_return_value = vtbl->setItemData(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_setItemData(VirtualQStandardItemModel* self, QModelIndex* index, struct seaqt_map /* of int to QVariant* */  roles);

	virtual void sort(int column, Qt::SortOrder order) override {
		if (vtbl->sort == 0) {
			QStandardItemModel::sort(column, order);
			return;
		}

		int sigval1 = column;
		Qt::SortOrder order_ret = order;
		int sigval2 = static_cast<int>(order_ret);
		vtbl->sort(this, sigval1, sigval2);
	}

	friend void QStandardItemModel_virtualbase_sort(VirtualQStandardItemModel* self, int column, int order);

	virtual QStringList mimeTypes() const override {
		if (vtbl->mimeTypes == 0) {
			return QStandardItemModel::mimeTypes();
		}

		struct seaqt_array /* of struct seaqt_string */  callback_return_value = vtbl->mimeTypes(this);
		QStringList callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		struct seaqt_string* callback_return_value_arr = static_cast<struct seaqt_string*>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			QString callback_return_value_arr_i_QString = QString::fromUtf8(callback_return_value_arr[i].data, callback_return_value_arr[i].len);
			free(callback_return_value_arr[i].data);
			callback_return_value_QList.push_back(callback_return_value_arr_i_QString);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	friend struct seaqt_array /* of struct seaqt_string */  QStandardItemModel_virtualbase_mimeTypes(const VirtualQStandardItemModel* self);

	virtual QMimeData* mimeData(const QModelIndexList& indexes) const override {
		if (vtbl->mimeData == 0) {
			return QStandardItemModel::mimeData(indexes);
		}

		const QModelIndexList& indexes_ret = indexes;
		// Convert QList<> from C++ memory to manually-managed C memory
		QModelIndex** indexes_arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * indexes_ret.length()));
		for (size_t i = 0, e = indexes_ret.length(); i < e; ++i) {
			indexes_arr[i] = new QModelIndex(indexes_ret[i]);
		}
		struct seaqt_array indexes_out;
		indexes_out.len = indexes_ret.length();
		indexes_out.data = static_cast<void*>(indexes_arr);
		struct seaqt_array /* of QModelIndex* */  sigval1 = indexes_out;
		QMimeData* callback_return_value = vtbl->mimeData(this, sigval1);
		return callback_return_value;
	}

	friend QMimeData* QStandardItemModel_virtualbase_mimeData(const VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  indexes);

	virtual bool dropMimeData(const QMimeData* data, Qt::DropAction action, int row, int column, const QModelIndex& parent) override {
		if (vtbl->dropMimeData == 0) {
			return QStandardItemModel::dropMimeData(data, action, row, column, parent);
		}

		QMimeData* sigval1 = (QMimeData*) data;
		Qt::DropAction action_ret = action;
		int sigval2 = static_cast<int>(action_ret);
		int sigval3 = row;
		int sigval4 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval5 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->dropMimeData(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_dropMimeData(VirtualQStandardItemModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent);

	virtual QModelIndex sibling(int row, int column, const QModelIndex& idx) const override {
		if (vtbl->sibling == 0) {
			return QStandardItemModel::sibling(row, column, idx);
		}

		int sigval1 = row;
		int sigval2 = column;
		const QModelIndex& idx_ret = idx;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&idx_ret);
		QModelIndex* callback_return_value = vtbl->sibling(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QStandardItemModel_virtualbase_sibling(const VirtualQStandardItemModel* self, int row, int column, QModelIndex* idx);

	virtual bool canDropMimeData(const QMimeData* data, Qt::DropAction action, int row, int column, const QModelIndex& parent) const override {
		if (vtbl->canDropMimeData == 0) {
			return QStandardItemModel::canDropMimeData(data, action, row, column, parent);
		}

		QMimeData* sigval1 = (QMimeData*) data;
		Qt::DropAction action_ret = action;
		int sigval2 = static_cast<int>(action_ret);
		int sigval3 = row;
		int sigval4 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval5 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->canDropMimeData(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_canDropMimeData(const VirtualQStandardItemModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent);

	virtual Qt::DropActions supportedDragActions() const override {
		if (vtbl->supportedDragActions == 0) {
			return QStandardItemModel::supportedDragActions();
		}

		int callback_return_value = vtbl->supportedDragActions(this);
		return static_cast<Qt::DropActions>(callback_return_value);
	}

	friend int QStandardItemModel_virtualbase_supportedDragActions(const VirtualQStandardItemModel* self);

	virtual bool moveRows(const QModelIndex& sourceParent, int sourceRow, int count, const QModelIndex& destinationParent, int destinationChild) override {
		if (vtbl->moveRows == 0) {
			return QStandardItemModel::moveRows(sourceParent, sourceRow, count, destinationParent, destinationChild);
		}

		const QModelIndex& sourceParent_ret = sourceParent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&sourceParent_ret);
		int sigval2 = sourceRow;
		int sigval3 = count;
		const QModelIndex& destinationParent_ret = destinationParent;
		// Cast returned reference into pointer
		QModelIndex* sigval4 = const_cast<QModelIndex*>(&destinationParent_ret);
		int sigval5 = destinationChild;
		bool callback_return_value = vtbl->moveRows(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_moveRows(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceRow, int count, QModelIndex* destinationParent, int destinationChild);

	virtual bool moveColumns(const QModelIndex& sourceParent, int sourceColumn, int count, const QModelIndex& destinationParent, int destinationChild) override {
		if (vtbl->moveColumns == 0) {
			return QStandardItemModel::moveColumns(sourceParent, sourceColumn, count, destinationParent, destinationChild);
		}

		const QModelIndex& sourceParent_ret = sourceParent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&sourceParent_ret);
		int sigval2 = sourceColumn;
		int sigval3 = count;
		const QModelIndex& destinationParent_ret = destinationParent;
		// Cast returned reference into pointer
		QModelIndex* sigval4 = const_cast<QModelIndex*>(&destinationParent_ret);
		int sigval5 = destinationChild;
		bool callback_return_value = vtbl->moveColumns(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_moveColumns(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceColumn, int count, QModelIndex* destinationParent, int destinationChild);

	virtual void fetchMore(const QModelIndex& parent) override {
		if (vtbl->fetchMore == 0) {
			QStandardItemModel::fetchMore(parent);
			return;
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		vtbl->fetchMore(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_fetchMore(VirtualQStandardItemModel* self, QModelIndex* parent);

	virtual bool canFetchMore(const QModelIndex& parent) const override {
		if (vtbl->canFetchMore == 0) {
			return QStandardItemModel::canFetchMore(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->canFetchMore(this, sigval1);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_canFetchMore(const VirtualQStandardItemModel* self, QModelIndex* parent);

	virtual QModelIndex buddy(const QModelIndex& index) const override {
		if (vtbl->buddy == 0) {
			return QStandardItemModel::buddy(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QModelIndex* callback_return_value = vtbl->buddy(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QStandardItemModel_virtualbase_buddy(const VirtualQStandardItemModel* self, QModelIndex* index);

	virtual QModelIndexList match(const QModelIndex& start, int role, const QVariant& value, int hits, Qt::MatchFlags flags) const override {
		if (vtbl->match == 0) {
			return QStandardItemModel::match(start, role, value, hits, flags);
		}

		const QModelIndex& start_ret = start;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&start_ret);
		int sigval2 = role;
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval3 = const_cast<QVariant*>(&value_ret);
		int sigval4 = hits;
		Qt::MatchFlags flags_ret = flags;
		int sigval5 = static_cast<int>(flags_ret);
		struct seaqt_array /* of QModelIndex* */  callback_return_value = vtbl->match(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		QModelIndexList callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QModelIndex** callback_return_value_arr = static_cast<QModelIndex**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(*(callback_return_value_arr[i]));
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	friend struct seaqt_array /* of QModelIndex* */  QStandardItemModel_virtualbase_match(const VirtualQStandardItemModel* self, QModelIndex* start, int role, QVariant* value, int hits, int flags);

	virtual QSize span(const QModelIndex& index) const override {
		if (vtbl->span == 0) {
			return QStandardItemModel::span(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QSize* callback_return_value = vtbl->span(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QSize* QStandardItemModel_virtualbase_span(const VirtualQStandardItemModel* self, QModelIndex* index);

	virtual bool submit() override {
		if (vtbl->submit == 0) {
			return QStandardItemModel::submit();
		}

		bool callback_return_value = vtbl->submit(this);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_submit(VirtualQStandardItemModel* self);

	virtual void revert() override {
		if (vtbl->revert == 0) {
			QStandardItemModel::revert();
			return;
		}

		vtbl->revert(this);
	}

	friend void QStandardItemModel_virtualbase_revert(VirtualQStandardItemModel* self);

	virtual void resetInternalData() override {
		if (vtbl->resetInternalData == 0) {
			QStandardItemModel::resetInternalData();
			return;
		}

		vtbl->resetInternalData(this);
	}

	friend void QStandardItemModel_virtualbase_resetInternalData(VirtualQStandardItemModel* self);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QStandardItemModel::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_event(VirtualQStandardItemModel* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QStandardItemModel::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QStandardItemModel_virtualbase_eventFilter(VirtualQStandardItemModel* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QStandardItemModel::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_timerEvent(VirtualQStandardItemModel* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QStandardItemModel::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_childEvent(VirtualQStandardItemModel* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QStandardItemModel::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_customEvent(VirtualQStandardItemModel* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QStandardItemModel::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_connectNotify(VirtualQStandardItemModel* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QStandardItemModel::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QStandardItemModel_virtualbase_disconnectNotify(VirtualQStandardItemModel* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend QModelIndex* QStandardItemModel_protectedbase_createIndex_row_column(const VirtualQStandardItemModel* self, int row, int column);
	friend void QStandardItemModel_protectedbase_encodeData(const VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  indexes, QDataStream* stream);
	friend bool QStandardItemModel_protectedbase_decodeData(VirtualQStandardItemModel* self, int row, int column, QModelIndex* parent, QDataStream* stream);
	friend void QStandardItemModel_protectedbase_beginInsertRows(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last);
	friend void QStandardItemModel_protectedbase_endInsertRows(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_beginRemoveRows(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last);
	friend void QStandardItemModel_protectedbase_endRemoveRows(VirtualQStandardItemModel* self);
	friend bool QStandardItemModel_protectedbase_beginMoveRows(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationRow);
	friend void QStandardItemModel_protectedbase_endMoveRows(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_beginInsertColumns(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last);
	friend void QStandardItemModel_protectedbase_endInsertColumns(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_beginRemoveColumns(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last);
	friend void QStandardItemModel_protectedbase_endRemoveColumns(VirtualQStandardItemModel* self);
	friend bool QStandardItemModel_protectedbase_beginMoveColumns(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationColumn);
	friend void QStandardItemModel_protectedbase_endMoveColumns(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_beginResetModel(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_endResetModel(VirtualQStandardItemModel* self);
	friend void QStandardItemModel_protectedbase_changePersistentIndex(VirtualQStandardItemModel* self, QModelIndex* from, QModelIndex* to);
	friend void QStandardItemModel_protectedbase_changePersistentIndexList(VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  from, struct seaqt_array /* of QModelIndex* */  to);
	friend struct seaqt_array /* of QModelIndex* */  QStandardItemModel_protectedbase_persistentIndexList(const VirtualQStandardItemModel* self);
	friend QObject* QStandardItemModel_protectedbase_sender(const VirtualQStandardItemModel* self);
	friend int QStandardItemModel_protectedbase_senderSignalIndex(const VirtualQStandardItemModel* self);
	friend int QStandardItemModel_protectedbase_receivers(const VirtualQStandardItemModel* self, const char* signal);
	friend bool QStandardItemModel_protectedbase_isSignalConnected(const VirtualQStandardItemModel* self, QMetaMethod* signal);
};

VirtualQStandardItemModel* QStandardItemModel_new(const QStandardItemModel_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItemModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItemModel(vtbl) : nullptr;
}

VirtualQStandardItemModel* QStandardItemModel_new_rows_columns(const QStandardItemModel_VTable* vtbl, size_t vdata, int rows, int columns) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItemModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItemModel(vtbl, static_cast<int>(rows), static_cast<int>(columns)) : nullptr;
}

VirtualQStandardItemModel* QStandardItemModel_new_parent(const QStandardItemModel_VTable* vtbl, size_t vdata, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItemModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItemModel(vtbl, parent) : nullptr;
}

VirtualQStandardItemModel* QStandardItemModel_new_rows_columns_parent(const QStandardItemModel_VTable* vtbl, size_t vdata, int rows, int columns, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQStandardItemModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQStandardItemModel(vtbl, static_cast<int>(rows), static_cast<int>(columns), parent) : nullptr;
}

void QStandardItemModel_virtbase(QStandardItemModel* src, QAbstractItemModel** outptr_QAbstractItemModel) {
	*outptr_QAbstractItemModel = static_cast<QAbstractItemModel*>(src);
}

QMetaObject* QStandardItemModel_metaObject(const QStandardItemModel* self) {
	return (QMetaObject*) self->metaObject();
}

void* QStandardItemModel_metacast(QStandardItemModel* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QStandardItemModel_metacall(QStandardItemModel* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QStandardItemModel_tr_s(const char* s) {
	QString _ret = QStandardItemModel::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStandardItemModel_setItemRoleNames(QStandardItemModel* self, struct seaqt_map /* of int to struct seaqt_string */  roleNames) {
	QHash<int, QByteArray> roleNames_QMap;
	roleNames_QMap.reserve(roleNames.len);
	int* roleNames_karr = static_cast<int*>(roleNames.keys);
	struct seaqt_string* roleNames_varr = static_cast<struct seaqt_string*>(roleNames.values);
	for(size_t i = 0; i < roleNames.len; ++i) {
		QByteArray roleNames_varr_i_QByteArray(roleNames_varr[i].data, roleNames_varr[i].len);
		roleNames_QMap[static_cast<int>(roleNames_karr[i])] = roleNames_varr_i_QByteArray;
	}
	self->setItemRoleNames(roleNames_QMap);
}

struct seaqt_map /* of int to struct seaqt_string */  QStandardItemModel_roleNames(const QStandardItemModel* self) {
	QHash<int, QByteArray> _ret = self->roleNames();
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	struct seaqt_string* _varr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		QByteArray _hashval_qb = _itr->second;
		struct seaqt_string _hashval_ms;
		_hashval_ms.len = _hashval_qb.length();
		_hashval_ms.data = static_cast<char*>(malloc(_hashval_ms.len));
		memcpy(_hashval_ms.data, _hashval_qb.data(), _hashval_ms.len);
		_varr[_ctr] = _hashval_ms;
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

QModelIndex* QStandardItemModel_index(const QStandardItemModel* self, int row, int column, QModelIndex* parent) {
	return new QModelIndex(self->index(static_cast<int>(row), static_cast<int>(column), *parent));
}

QModelIndex* QStandardItemModel_parent(const QStandardItemModel* self, QModelIndex* child) {
	return new QModelIndex(self->parent(*child));
}

int QStandardItemModel_rowCount(const QStandardItemModel* self, QModelIndex* parent) {
	return self->rowCount(*parent);
}

int QStandardItemModel_columnCount(const QStandardItemModel* self, QModelIndex* parent) {
	return self->columnCount(*parent);
}

bool QStandardItemModel_hasChildren(const QStandardItemModel* self, QModelIndex* parent) {
	return self->hasChildren(*parent);
}

QVariant* QStandardItemModel_data(const QStandardItemModel* self, QModelIndex* index, int role) {
	return new QVariant(self->data(*index, static_cast<int>(role)));
}

void QStandardItemModel_multiData(const QStandardItemModel* self, QModelIndex* index, QModelRoleDataSpan* roleDataSpan) {
	self->multiData(*index, *roleDataSpan);
}

bool QStandardItemModel_setData(QStandardItemModel* self, QModelIndex* index, QVariant* value, int role) {
	return self->setData(*index, *value, static_cast<int>(role));
}

bool QStandardItemModel_clearItemData(QStandardItemModel* self, QModelIndex* index) {
	return self->clearItemData(*index);
}

QVariant* QStandardItemModel_headerData(const QStandardItemModel* self, int section, int orientation, int role) {
	return new QVariant(self->headerData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), static_cast<int>(role)));
}

bool QStandardItemModel_setHeaderData(QStandardItemModel* self, int section, int orientation, QVariant* value, int role) {
	return self->setHeaderData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), *value, static_cast<int>(role));
}

bool QStandardItemModel_insertRows(QStandardItemModel* self, int row, int count, QModelIndex* parent) {
	return self->insertRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QStandardItemModel_insertColumns(QStandardItemModel* self, int column, int count, QModelIndex* parent) {
	return self->insertColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

bool QStandardItemModel_removeRows(QStandardItemModel* self, int row, int count, QModelIndex* parent) {
	return self->removeRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QStandardItemModel_removeColumns(QStandardItemModel* self, int column, int count, QModelIndex* parent) {
	return self->removeColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

int QStandardItemModel_flags(const QStandardItemModel* self, QModelIndex* index) {
	Qt::ItemFlags _ret = self->flags(*index);
	return static_cast<int>(_ret);
}

int QStandardItemModel_supportedDropActions(const QStandardItemModel* self) {
	Qt::DropActions _ret = self->supportedDropActions();
	return static_cast<int>(_ret);
}

struct seaqt_map /* of int to QVariant* */  QStandardItemModel_itemData(const QStandardItemModel* self, QModelIndex* index) {
	QMap<int, QVariant> _ret = self->itemData(*index);
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	QVariant** _varr = static_cast<QVariant**>(malloc(sizeof(QVariant*) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		_varr[_ctr] = new QVariant(_itr->second);
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

bool QStandardItemModel_setItemData(QStandardItemModel* self, QModelIndex* index, struct seaqt_map /* of int to QVariant* */  roles) {
	QMap<int, QVariant> roles_QMap;
	int* roles_karr = static_cast<int*>(roles.keys);
	QVariant** roles_varr = static_cast<QVariant**>(roles.values);
	for(size_t i = 0; i < roles.len; ++i) {
		roles_QMap[static_cast<int>(roles_karr[i])] = *(roles_varr[i]);
	}
	return self->setItemData(*index, roles_QMap);
}

void QStandardItemModel_clear(QStandardItemModel* self) {
	self->clear();
}

void QStandardItemModel_sort(QStandardItemModel* self, int column, int order) {
	self->sort(static_cast<int>(column), static_cast<Qt::SortOrder>(order));
}

QStandardItem* QStandardItemModel_itemFromIndex(const QStandardItemModel* self, QModelIndex* index) {
	return self->itemFromIndex(*index);
}

QModelIndex* QStandardItemModel_indexFromItem(const QStandardItemModel* self, QStandardItem* item) {
	return new QModelIndex(self->indexFromItem(item));
}

QStandardItem* QStandardItemModel_item_row(const QStandardItemModel* self, int row) {
	return self->item(static_cast<int>(row));
}

void QStandardItemModel_setItem_row_column_item(QStandardItemModel* self, int row, int column, QStandardItem* item) {
	self->setItem(static_cast<int>(row), static_cast<int>(column), item);
}

void QStandardItemModel_setItem_row_item(QStandardItemModel* self, int row, QStandardItem* item) {
	self->setItem(static_cast<int>(row), item);
}

QStandardItem* QStandardItemModel_invisibleRootItem(const QStandardItemModel* self) {
	return self->invisibleRootItem();
}

QStandardItem* QStandardItemModel_horizontalHeaderItem(const QStandardItemModel* self, int column) {
	return self->horizontalHeaderItem(static_cast<int>(column));
}

void QStandardItemModel_setHorizontalHeaderItem(QStandardItemModel* self, int column, QStandardItem* item) {
	self->setHorizontalHeaderItem(static_cast<int>(column), item);
}

QStandardItem* QStandardItemModel_verticalHeaderItem(const QStandardItemModel* self, int row) {
	return self->verticalHeaderItem(static_cast<int>(row));
}

void QStandardItemModel_setVerticalHeaderItem(QStandardItemModel* self, int row, QStandardItem* item) {
	self->setVerticalHeaderItem(static_cast<int>(row), item);
}

void QStandardItemModel_setHorizontalHeaderLabels(QStandardItemModel* self, struct seaqt_array /* of struct seaqt_string */  labels) {
	QStringList labels_QList;
	labels_QList.reserve(labels.len);
	struct seaqt_string* labels_arr = static_cast<struct seaqt_string*>(labels.data);
	for(size_t i = 0; i < labels.len; ++i) {
		QString labels_arr_i_QString = QString::fromUtf8(labels_arr[i].data, labels_arr[i].len);
		labels_QList.push_back(labels_arr_i_QString);
	}
	self->setHorizontalHeaderLabels(labels_QList);
}

void QStandardItemModel_setVerticalHeaderLabels(QStandardItemModel* self, struct seaqt_array /* of struct seaqt_string */  labels) {
	QStringList labels_QList;
	labels_QList.reserve(labels.len);
	struct seaqt_string* labels_arr = static_cast<struct seaqt_string*>(labels.data);
	for(size_t i = 0; i < labels.len; ++i) {
		QString labels_arr_i_QString = QString::fromUtf8(labels_arr[i].data, labels_arr[i].len);
		labels_QList.push_back(labels_arr_i_QString);
	}
	self->setVerticalHeaderLabels(labels_QList);
}

void QStandardItemModel_setRowCount(QStandardItemModel* self, int rows) {
	self->setRowCount(static_cast<int>(rows));
}

void QStandardItemModel_setColumnCount(QStandardItemModel* self, int columns) {
	self->setColumnCount(static_cast<int>(columns));
}

void QStandardItemModel_appendRow_items(QStandardItemModel* self, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->appendRow(items_QList);
}

void QStandardItemModel_appendColumn(QStandardItemModel* self, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->appendColumn(items_QList);
}

void QStandardItemModel_appendRow_item(QStandardItemModel* self, QStandardItem* item) {
	self->appendRow(item);
}

void QStandardItemModel_insertRow_row_items(QStandardItemModel* self, int row, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->insertRow(static_cast<int>(row), items_QList);
}

void QStandardItemModel_insertColumn_column_items(QStandardItemModel* self, int column, struct seaqt_array /* of QStandardItem* */  items) {
	QList<QStandardItem *> items_QList;
	items_QList.reserve(items.len);
	QStandardItem** items_arr = static_cast<QStandardItem**>(items.data);
	for(size_t i = 0; i < items.len; ++i) {
		items_QList.push_back(items_arr[i]);
	}
	self->insertColumn(static_cast<int>(column), items_QList);
}

void QStandardItemModel_insertRow_row_item(QStandardItemModel* self, int row, QStandardItem* item) {
	self->insertRow(static_cast<int>(row), item);
}

bool QStandardItemModel_insertRow_row(QStandardItemModel* self, int row) {
	return self->insertRow(static_cast<int>(row));
}

bool QStandardItemModel_insertColumn_column(QStandardItemModel* self, int column) {
	return self->insertColumn(static_cast<int>(column));
}

QStandardItem* QStandardItemModel_takeItem_row(QStandardItemModel* self, int row) {
	return self->takeItem(static_cast<int>(row));
}

struct seaqt_array /* of QStandardItem* */  QStandardItemModel_takeRow(QStandardItemModel* self, int row) {
	QList<QStandardItem *> _ret = self->takeRow(static_cast<int>(row));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of QStandardItem* */  QStandardItemModel_takeColumn(QStandardItemModel* self, int column) {
	QList<QStandardItem *> _ret = self->takeColumn(static_cast<int>(column));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QStandardItem* QStandardItemModel_takeHorizontalHeaderItem(QStandardItemModel* self, int column) {
	return self->takeHorizontalHeaderItem(static_cast<int>(column));
}

QStandardItem* QStandardItemModel_takeVerticalHeaderItem(QStandardItemModel* self, int row) {
	return self->takeVerticalHeaderItem(static_cast<int>(row));
}

QStandardItem* QStandardItemModel_itemPrototype(const QStandardItemModel* self) {
	return (QStandardItem*) self->itemPrototype();
}

void QStandardItemModel_setItemPrototype(QStandardItemModel* self, QStandardItem* item) {
	self->setItemPrototype(item);
}

struct seaqt_array /* of QStandardItem* */  QStandardItemModel_findItems_text(const QStandardItemModel* self, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	QList<QStandardItem *> _ret = self->findItems(text_QString);
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

int QStandardItemModel_sortRole(const QStandardItemModel* self) {
	return self->sortRole();
}

void QStandardItemModel_setSortRole(QStandardItemModel* self, int role) {
	self->setSortRole(static_cast<int>(role));
}

struct seaqt_array /* of struct seaqt_string */  QStandardItemModel_mimeTypes(const QStandardItemModel* self) {
	QStringList _ret = self->mimeTypes();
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

QMimeData* QStandardItemModel_mimeData(const QStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  indexes) {
	QModelIndexList indexes_QList;
	indexes_QList.reserve(indexes.len);
	QModelIndex** indexes_arr = static_cast<QModelIndex**>(indexes.data);
	for(size_t i = 0; i < indexes.len; ++i) {
		indexes_QList.push_back(*(indexes_arr[i]));
	}
	return self->mimeData(indexes_QList);
}

bool QStandardItemModel_dropMimeData(QStandardItemModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent) {
	return self->dropMimeData(data, static_cast<Qt::DropAction>(action), static_cast<int>(row), static_cast<int>(column), *parent);
}

void QStandardItemModel_itemChanged(QStandardItemModel* self, QStandardItem* item) {
	self->itemChanged(item);
}

void QStandardItemModel_connect_itemChanged(QStandardItemModel* self, intptr_t slot, void (*callback)(intptr_t, QStandardItem*), void (*release)(intptr_t)) {
	QStandardItemModel::connect(self, static_cast<void (QStandardItemModel::*)(QStandardItem*)>(&QStandardItemModel::itemChanged), self, [callback, release = seaqt::release_callback{slot,release}](QStandardItem* item) {
			QStandardItem* sigval1 = item;
			callback(release.slot, sigval1);
	});
}

struct seaqt_string QStandardItemModel_tr_s_c(const char* s, const char* c) {
	QString _ret = QStandardItemModel::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QStandardItemModel_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QStandardItemModel::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QStandardItem* QStandardItemModel_item_row_column(const QStandardItemModel* self, int row, int column) {
	return self->item(static_cast<int>(row), static_cast<int>(column));
}

bool QStandardItemModel_insertRow_row_parent(QStandardItemModel* self, int row, QModelIndex* parent) {
	return self->insertRow(static_cast<int>(row), *parent);
}

bool QStandardItemModel_insertColumn_column_parent(QStandardItemModel* self, int column, QModelIndex* parent) {
	return self->insertColumn(static_cast<int>(column), *parent);
}

QStandardItem* QStandardItemModel_takeItem_row_column(QStandardItemModel* self, int row, int column) {
	return self->takeItem(static_cast<int>(row), static_cast<int>(column));
}

struct seaqt_array /* of QStandardItem* */  QStandardItemModel_findItems_text_flags(const QStandardItemModel* self, struct seaqt_string text, int flags) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	QList<QStandardItem *> _ret = self->findItems(text_QString, static_cast<Qt::MatchFlags>(flags));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of QStandardItem* */  QStandardItemModel_findItems_text_flags_column(const QStandardItemModel* self, struct seaqt_string text, int flags, int column) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	QList<QStandardItem *> _ret = self->findItems(text_QString, static_cast<Qt::MatchFlags>(flags), static_cast<int>(column));
	// Convert QList<> from C++ memory to manually-managed C memory
	QStandardItem** _arr = static_cast<QStandardItem**>(malloc(sizeof(QStandardItem*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

const QMetaObject* QStandardItemModel_staticMetaObject() { return &QStandardItemModel::staticMetaObject; }
void* QStandardItemModel_vdata(VirtualQStandardItemModel* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQStandardItemModel>()); }
VirtualQStandardItemModel* vdata_QStandardItemModel(void* vdata) { return reinterpret_cast<VirtualQStandardItemModel*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQStandardItemModel>()); }

QMetaObject* QStandardItemModel_virtualbase_metaObject(const VirtualQStandardItemModel* self) {

	return (QMetaObject*) self->QStandardItemModel::metaObject();
}

void* QStandardItemModel_virtualbase_metacast(VirtualQStandardItemModel* self, const char* param1) {

	return self->QStandardItemModel::qt_metacast(param1);
}

int QStandardItemModel_virtualbase_metacall(VirtualQStandardItemModel* self, int param1, int param2, void** param3) {

	return self->QStandardItemModel::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_map /* of int to struct seaqt_string */  QStandardItemModel_virtualbase_roleNames(const VirtualQStandardItemModel* self) {

	QHash<int, QByteArray> _ret = self->QStandardItemModel::roleNames();
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	struct seaqt_string* _varr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		QByteArray _hashval_qb = _itr->second;
		struct seaqt_string _hashval_ms;
		_hashval_ms.len = _hashval_qb.length();
		_hashval_ms.data = static_cast<char*>(malloc(_hashval_ms.len));
		memcpy(_hashval_ms.data, _hashval_qb.data(), _hashval_ms.len);
		_varr[_ctr] = _hashval_ms;
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

QModelIndex* QStandardItemModel_virtualbase_index(const VirtualQStandardItemModel* self, int row, int column, QModelIndex* parent) {

	return new QModelIndex(self->QStandardItemModel::index(static_cast<int>(row), static_cast<int>(column), *parent));
}

QModelIndex* QStandardItemModel_virtualbase_parent(const VirtualQStandardItemModel* self, QModelIndex* child) {

	return new QModelIndex(self->QStandardItemModel::parent(*child));
}

int QStandardItemModel_virtualbase_rowCount(const VirtualQStandardItemModel* self, QModelIndex* parent) {

	return self->QStandardItemModel::rowCount(*parent);
}

int QStandardItemModel_virtualbase_columnCount(const VirtualQStandardItemModel* self, QModelIndex* parent) {

	return self->QStandardItemModel::columnCount(*parent);
}

bool QStandardItemModel_virtualbase_hasChildren(const VirtualQStandardItemModel* self, QModelIndex* parent) {

	return self->QStandardItemModel::hasChildren(*parent);
}

QVariant* QStandardItemModel_virtualbase_data(const VirtualQStandardItemModel* self, QModelIndex* index, int role) {

	return new QVariant(self->QStandardItemModel::data(*index, static_cast<int>(role)));
}

void QStandardItemModel_virtualbase_multiData(const VirtualQStandardItemModel* self, QModelIndex* index, QModelRoleDataSpan* roleDataSpan) {

	self->QStandardItemModel::multiData(*index, *roleDataSpan);
}

bool QStandardItemModel_virtualbase_setData(VirtualQStandardItemModel* self, QModelIndex* index, QVariant* value, int role) {

	return self->QStandardItemModel::setData(*index, *value, static_cast<int>(role));
}

bool QStandardItemModel_virtualbase_clearItemData(VirtualQStandardItemModel* self, QModelIndex* index) {

	return self->QStandardItemModel::clearItemData(*index);
}

QVariant* QStandardItemModel_virtualbase_headerData(const VirtualQStandardItemModel* self, int section, int orientation, int role) {

	return new QVariant(self->QStandardItemModel::headerData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), static_cast<int>(role)));
}

bool QStandardItemModel_virtualbase_setHeaderData(VirtualQStandardItemModel* self, int section, int orientation, QVariant* value, int role) {

	return self->QStandardItemModel::setHeaderData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), *value, static_cast<int>(role));
}

bool QStandardItemModel_virtualbase_insertRows(VirtualQStandardItemModel* self, int row, int count, QModelIndex* parent) {

	return self->QStandardItemModel::insertRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QStandardItemModel_virtualbase_insertColumns(VirtualQStandardItemModel* self, int column, int count, QModelIndex* parent) {

	return self->QStandardItemModel::insertColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

bool QStandardItemModel_virtualbase_removeRows(VirtualQStandardItemModel* self, int row, int count, QModelIndex* parent) {

	return self->QStandardItemModel::removeRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QStandardItemModel_virtualbase_removeColumns(VirtualQStandardItemModel* self, int column, int count, QModelIndex* parent) {

	return self->QStandardItemModel::removeColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

int QStandardItemModel_virtualbase_flags(const VirtualQStandardItemModel* self, QModelIndex* index) {

	Qt::ItemFlags _ret = self->QStandardItemModel::flags(*index);
	return static_cast<int>(_ret);
}

int QStandardItemModel_virtualbase_supportedDropActions(const VirtualQStandardItemModel* self) {

	Qt::DropActions _ret = self->QStandardItemModel::supportedDropActions();
	return static_cast<int>(_ret);
}

struct seaqt_map /* of int to QVariant* */  QStandardItemModel_virtualbase_itemData(const VirtualQStandardItemModel* self, QModelIndex* index) {

	QMap<int, QVariant> _ret = self->QStandardItemModel::itemData(*index);
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	QVariant** _varr = static_cast<QVariant**>(malloc(sizeof(QVariant*) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		_varr[_ctr] = new QVariant(_itr->second);
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

bool QStandardItemModel_virtualbase_setItemData(VirtualQStandardItemModel* self, QModelIndex* index, struct seaqt_map /* of int to QVariant* */  roles) {
	QMap<int, QVariant> roles_QMap;
	int* roles_karr = static_cast<int*>(roles.keys);
	QVariant** roles_varr = static_cast<QVariant**>(roles.values);
	for(size_t i = 0; i < roles.len; ++i) {
		roles_QMap[static_cast<int>(roles_karr[i])] = *(roles_varr[i]);
	}

	return self->QStandardItemModel::setItemData(*index, roles_QMap);
}

void QStandardItemModel_virtualbase_sort(VirtualQStandardItemModel* self, int column, int order) {

	self->QStandardItemModel::sort(static_cast<int>(column), static_cast<Qt::SortOrder>(order));
}

struct seaqt_array /* of struct seaqt_string */  QStandardItemModel_virtualbase_mimeTypes(const VirtualQStandardItemModel* self) {

	QStringList _ret = self->QStandardItemModel::mimeTypes();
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

QMimeData* QStandardItemModel_virtualbase_mimeData(const VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  indexes) {
	QModelIndexList indexes_QList;
	indexes_QList.reserve(indexes.len);
	QModelIndex** indexes_arr = static_cast<QModelIndex**>(indexes.data);
	for(size_t i = 0; i < indexes.len; ++i) {
		indexes_QList.push_back(*(indexes_arr[i]));
	}

	return self->QStandardItemModel::mimeData(indexes_QList);
}

bool QStandardItemModel_virtualbase_dropMimeData(VirtualQStandardItemModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent) {

	return self->QStandardItemModel::dropMimeData(data, static_cast<Qt::DropAction>(action), static_cast<int>(row), static_cast<int>(column), *parent);
}

QModelIndex* QStandardItemModel_virtualbase_sibling(const VirtualQStandardItemModel* self, int row, int column, QModelIndex* idx) {

	return new QModelIndex(self->QStandardItemModel::sibling(static_cast<int>(row), static_cast<int>(column), *idx));
}

bool QStandardItemModel_virtualbase_canDropMimeData(const VirtualQStandardItemModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent) {

	return self->QStandardItemModel::canDropMimeData(data, static_cast<Qt::DropAction>(action), static_cast<int>(row), static_cast<int>(column), *parent);
}

int QStandardItemModel_virtualbase_supportedDragActions(const VirtualQStandardItemModel* self) {

	Qt::DropActions _ret = self->QStandardItemModel::supportedDragActions();
	return static_cast<int>(_ret);
}

bool QStandardItemModel_virtualbase_moveRows(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceRow, int count, QModelIndex* destinationParent, int destinationChild) {

	return self->QStandardItemModel::moveRows(*sourceParent, static_cast<int>(sourceRow), static_cast<int>(count), *destinationParent, static_cast<int>(destinationChild));
}

bool QStandardItemModel_virtualbase_moveColumns(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceColumn, int count, QModelIndex* destinationParent, int destinationChild) {

	return self->QStandardItemModel::moveColumns(*sourceParent, static_cast<int>(sourceColumn), static_cast<int>(count), *destinationParent, static_cast<int>(destinationChild));
}

void QStandardItemModel_virtualbase_fetchMore(VirtualQStandardItemModel* self, QModelIndex* parent) {

	self->QStandardItemModel::fetchMore(*parent);
}

bool QStandardItemModel_virtualbase_canFetchMore(const VirtualQStandardItemModel* self, QModelIndex* parent) {

	return self->QStandardItemModel::canFetchMore(*parent);
}

QModelIndex* QStandardItemModel_virtualbase_buddy(const VirtualQStandardItemModel* self, QModelIndex* index) {

	return new QModelIndex(self->QStandardItemModel::buddy(*index));
}

struct seaqt_array /* of QModelIndex* */  QStandardItemModel_virtualbase_match(const VirtualQStandardItemModel* self, QModelIndex* start, int role, QVariant* value, int hits, int flags) {

	QModelIndexList _ret = self->QStandardItemModel::match(*start, static_cast<int>(role), *value, static_cast<int>(hits), static_cast<Qt::MatchFlags>(flags));
	// Convert QList<> from C++ memory to manually-managed C memory
	QModelIndex** _arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QModelIndex(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QSize* QStandardItemModel_virtualbase_span(const VirtualQStandardItemModel* self, QModelIndex* index) {

	return new QSize(self->QStandardItemModel::span(*index));
}

bool QStandardItemModel_virtualbase_submit(VirtualQStandardItemModel* self) {

	return self->QStandardItemModel::submit();
}

void QStandardItemModel_virtualbase_revert(VirtualQStandardItemModel* self) {

	self->QStandardItemModel::revert();
}

void QStandardItemModel_virtualbase_resetInternalData(VirtualQStandardItemModel* self) {

	self->QStandardItemModel::resetInternalData();
}

bool QStandardItemModel_virtualbase_event(VirtualQStandardItemModel* self, QEvent* event) {

	return self->QStandardItemModel::event(event);
}

bool QStandardItemModel_virtualbase_eventFilter(VirtualQStandardItemModel* self, QObject* watched, QEvent* event) {

	return self->QStandardItemModel::eventFilter(watched, event);
}

void QStandardItemModel_virtualbase_timerEvent(VirtualQStandardItemModel* self, QTimerEvent* event) {

	self->QStandardItemModel::timerEvent(event);
}

void QStandardItemModel_virtualbase_childEvent(VirtualQStandardItemModel* self, QChildEvent* event) {

	self->QStandardItemModel::childEvent(event);
}

void QStandardItemModel_virtualbase_customEvent(VirtualQStandardItemModel* self, QEvent* event) {

	self->QStandardItemModel::customEvent(event);
}

void QStandardItemModel_virtualbase_connectNotify(VirtualQStandardItemModel* self, QMetaMethod* signal) {

	self->QStandardItemModel::connectNotify(*signal);
}

void QStandardItemModel_virtualbase_disconnectNotify(VirtualQStandardItemModel* self, QMetaMethod* signal) {

	self->QStandardItemModel::disconnectNotify(*signal);
}

QModelIndex* QStandardItemModel_protectedbase_createIndex_row_column(const VirtualQStandardItemModel* self, int row, int column) {
	return new QModelIndex(self->QStandardItemModel::createIndex(static_cast<int>(row), static_cast<int>(column)));
}

void QStandardItemModel_protectedbase_encodeData(const VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  indexes, QDataStream* stream) {
		QModelIndexList indexes_QList;
		indexes_QList.reserve(indexes.len);
		QModelIndex** indexes_arr = static_cast<QModelIndex**>(indexes.data);
		for(size_t i = 0; i < indexes.len; ++i) {
			indexes_QList.push_back(*(indexes_arr[i]));
		}
	self->QStandardItemModel::encodeData(indexes_QList, *stream);
}

bool QStandardItemModel_protectedbase_decodeData(VirtualQStandardItemModel* self, int row, int column, QModelIndex* parent, QDataStream* stream) {
	return self->QStandardItemModel::decodeData(static_cast<int>(row), static_cast<int>(column), *parent, *stream);
}

void QStandardItemModel_protectedbase_beginInsertRows(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last) {
	self->QStandardItemModel::beginInsertRows(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QStandardItemModel_protectedbase_endInsertRows(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endInsertRows();
}

void QStandardItemModel_protectedbase_beginRemoveRows(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last) {
	self->QStandardItemModel::beginRemoveRows(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QStandardItemModel_protectedbase_endRemoveRows(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endRemoveRows();
}

bool QStandardItemModel_protectedbase_beginMoveRows(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationRow) {
	return self->QStandardItemModel::beginMoveRows(*sourceParent, static_cast<int>(sourceFirst), static_cast<int>(sourceLast), *destinationParent, static_cast<int>(destinationRow));
}

void QStandardItemModel_protectedbase_endMoveRows(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endMoveRows();
}

void QStandardItemModel_protectedbase_beginInsertColumns(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last) {
	self->QStandardItemModel::beginInsertColumns(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QStandardItemModel_protectedbase_endInsertColumns(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endInsertColumns();
}

void QStandardItemModel_protectedbase_beginRemoveColumns(VirtualQStandardItemModel* self, QModelIndex* parent, int first, int last) {
	self->QStandardItemModel::beginRemoveColumns(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QStandardItemModel_protectedbase_endRemoveColumns(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endRemoveColumns();
}

bool QStandardItemModel_protectedbase_beginMoveColumns(VirtualQStandardItemModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationColumn) {
	return self->QStandardItemModel::beginMoveColumns(*sourceParent, static_cast<int>(sourceFirst), static_cast<int>(sourceLast), *destinationParent, static_cast<int>(destinationColumn));
}

void QStandardItemModel_protectedbase_endMoveColumns(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endMoveColumns();
}

void QStandardItemModel_protectedbase_beginResetModel(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::beginResetModel();
}

void QStandardItemModel_protectedbase_endResetModel(VirtualQStandardItemModel* self) {
	self->QStandardItemModel::endResetModel();
}

void QStandardItemModel_protectedbase_changePersistentIndex(VirtualQStandardItemModel* self, QModelIndex* from, QModelIndex* to) {
	self->QStandardItemModel::changePersistentIndex(*from, *to);
}

void QStandardItemModel_protectedbase_changePersistentIndexList(VirtualQStandardItemModel* self, struct seaqt_array /* of QModelIndex* */  from, struct seaqt_array /* of QModelIndex* */  to) {
		QModelIndexList from_QList;
		from_QList.reserve(from.len);
		QModelIndex** from_arr = static_cast<QModelIndex**>(from.data);
		for(size_t i = 0; i < from.len; ++i) {
			from_QList.push_back(*(from_arr[i]));
		}
		QModelIndexList to_QList;
		to_QList.reserve(to.len);
		QModelIndex** to_arr = static_cast<QModelIndex**>(to.data);
		for(size_t i = 0; i < to.len; ++i) {
			to_QList.push_back(*(to_arr[i]));
		}
	self->QStandardItemModel::changePersistentIndexList(from_QList, to_QList);
}

struct seaqt_array /* of QModelIndex* */  QStandardItemModel_protectedbase_persistentIndexList(const VirtualQStandardItemModel* self) {
	QModelIndexList _ret = self->QStandardItemModel::persistentIndexList();
	// Convert QList<> from C++ memory to manually-managed C memory
	QModelIndex** _arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QModelIndex(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QObject* QStandardItemModel_protectedbase_sender(const VirtualQStandardItemModel* self) {
	return self->QStandardItemModel::sender();
}

int QStandardItemModel_protectedbase_senderSignalIndex(const VirtualQStandardItemModel* self) {
	return self->QStandardItemModel::senderSignalIndex();
}

int QStandardItemModel_protectedbase_receivers(const VirtualQStandardItemModel* self, const char* signal) {
	return self->QStandardItemModel::receivers(signal);
}

bool QStandardItemModel_protectedbase_isSignalConnected(const VirtualQStandardItemModel* self, QMetaMethod* signal) {
	return self->QStandardItemModel::isSignalConnected(*signal);
}

void QStandardItemModel_delete(QStandardItemModel* self) {
	delete self;
}

