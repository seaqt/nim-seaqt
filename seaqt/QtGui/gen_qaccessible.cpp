#define WORKAROUND_INNER_CLASS_DEFINITION_QAccessible__State
#include <QAccessibleActionInterface>
#include <QAccessibleAnnouncementEvent>
#include <QAccessibleAttributesInterface>
#include <QAccessibleEditableTextInterface>
#include <QAccessibleEvent>
#include <QAccessibleHyperlinkInterface>
#include <QAccessibleImageInterface>
#include <QAccessibleInterface>
#include <QAccessibleSelectionInterface>
#include <QAccessibleStateChangeEvent>
#include <QAccessibleTableCellInterface>
#include <QAccessibleTableInterface>
#include <QAccessibleTableModelChangeEvent>
#include <QAccessibleTextCursorEvent>
#include <QAccessibleTextInsertEvent>
#include <QAccessibleTextInterface>
#include <QAccessibleTextRemoveEvent>
#include <QAccessibleTextSelectionEvent>
#include <QAccessibleTextUpdateEvent>
#include <QAccessibleValueChangeEvent>
#include <QAccessibleValueInterface>
#include <QAccessibleViewportInterface>
#include <QColor>
#include <QList>
#include <QObject>
#include <QPoint>
#include <QPointF>
#include <QRect>
#include <QSize>
#include <QSizeF>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QVariant>
#include <QWindow>
#include <qaccessible.h>
#include "gen_qaccessible.h"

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

bool QAccessibleInterface_isValid(const QAccessibleInterface* self) {
	return self->isValid();
}

QObject* QAccessibleInterface_object(const QAccessibleInterface* self) {
	return self->object();
}

QWindow* QAccessibleInterface_window(const QAccessibleInterface* self) {
	return self->window();
}

QAccessibleInterface* QAccessibleInterface_focusChild(const QAccessibleInterface* self) {
	return self->focusChild();
}

QAccessibleInterface* QAccessibleInterface_childAt(const QAccessibleInterface* self, int x, int y) {
	return self->childAt(static_cast<int>(x), static_cast<int>(y));
}

QAccessibleInterface* QAccessibleInterface_parent(const QAccessibleInterface* self) {
	return self->parent();
}

QAccessibleInterface* QAccessibleInterface_child(const QAccessibleInterface* self, int index) {
	return self->child(static_cast<int>(index));
}

int QAccessibleInterface_childCount(const QAccessibleInterface* self) {
	return self->childCount();
}

int QAccessibleInterface_indexOfChild(const QAccessibleInterface* self, QAccessibleInterface* param1) {
	return self->indexOfChild(param1);
}

struct seaqt_string QAccessibleInterface_text(const QAccessibleInterface* self, int t) {
	QString _ret = self->text(static_cast<QAccessible::Text>(t));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QAccessibleInterface_setText(QAccessibleInterface* self, int t, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	self->setText(static_cast<QAccessible::Text>(t), text_QString);
}

QRect* QAccessibleInterface_rect(const QAccessibleInterface* self) {
	return new QRect(self->rect());
}

int QAccessibleInterface_role(const QAccessibleInterface* self) {
	QAccessible::Role _ret = self->role();
	return static_cast<int>(_ret);
}

QAccessible__State* QAccessibleInterface_state(const QAccessibleInterface* self) {
	return new QAccessible::State(self->state());
}

QColor* QAccessibleInterface_foregroundColor(const QAccessibleInterface* self) {
	return new QColor(self->foregroundColor());
}

QColor* QAccessibleInterface_backgroundColor(const QAccessibleInterface* self) {
	return new QColor(self->backgroundColor());
}

QAccessibleTextInterface* QAccessibleInterface_textInterface(QAccessibleInterface* self) {
	return self->textInterface();
}

QAccessibleEditableTextInterface* QAccessibleInterface_editableTextInterface(QAccessibleInterface* self) {
	return self->editableTextInterface();
}

QAccessibleValueInterface* QAccessibleInterface_valueInterface(QAccessibleInterface* self) {
	return self->valueInterface();
}

QAccessibleActionInterface* QAccessibleInterface_actionInterface(QAccessibleInterface* self) {
	return self->actionInterface();
}

QAccessibleImageInterface* QAccessibleInterface_imageInterface(QAccessibleInterface* self) {
	return self->imageInterface();
}

QAccessibleTableInterface* QAccessibleInterface_tableInterface(QAccessibleInterface* self) {
	return self->tableInterface();
}

QAccessibleTableCellInterface* QAccessibleInterface_tableCellInterface(QAccessibleInterface* self) {
	return self->tableCellInterface();
}

QAccessibleHyperlinkInterface* QAccessibleInterface_hyperlinkInterface(QAccessibleInterface* self) {
	return self->hyperlinkInterface();
}

QAccessibleSelectionInterface* QAccessibleInterface_selectionInterface(QAccessibleInterface* self) {
	return self->selectionInterface();
}

QAccessibleAttributesInterface* QAccessibleInterface_attributesInterface(QAccessibleInterface* self) {
	return self->attributesInterface();
}

QAccessibleViewportInterface* QAccessibleInterface_viewportInterface(QAccessibleInterface* self) {
	return self->viewportInterface();
}

void QAccessibleInterface_virtual_hook(QAccessibleInterface* self, int id, void* data) {
	self->virtual_hook(static_cast<int>(id), data);
}

void* QAccessibleInterface_interface_cast(QAccessibleInterface* self, int param1) {
	return self->interface_cast(static_cast<QAccessible::InterfaceType>(param1));
}

class VirtualQAccessibleTextInterface final : public QAccessibleTextInterface {
	const QAccessibleTextInterface_VTable* vtbl;
public:
	friend void* QAccessibleTextInterface_vdata(VirtualQAccessibleTextInterface* self);
	friend VirtualQAccessibleTextInterface* vdata_QAccessibleTextInterface(void* vdata);

	VirtualQAccessibleTextInterface(const QAccessibleTextInterface_VTable* vtbl): QAccessibleTextInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual void selection(int selectionIndex, int* startOffset, int* endOffset) const override {
		if (vtbl->selection == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = selectionIndex;
		int* sigval2 = startOffset;
		int* sigval3 = endOffset;
		vtbl->selection(this, sigval1, sigval2, sigval3);
	}

	virtual int selectionCount() const override {
		if (vtbl->selectionCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->selectionCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual void addSelection(int startOffset, int endOffset) override {
		if (vtbl->addSelection == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = startOffset;
		int sigval2 = endOffset;
		vtbl->addSelection(this, sigval1, sigval2);
	}

	virtual void removeSelection(int selectionIndex) override {
		if (vtbl->removeSelection == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = selectionIndex;
		vtbl->removeSelection(this, sigval1);
	}

	virtual void setSelection(int selectionIndex, int startOffset, int endOffset) override {
		if (vtbl->setSelection == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = selectionIndex;
		int sigval2 = startOffset;
		int sigval3 = endOffset;
		vtbl->setSelection(this, sigval1, sigval2, sigval3);
	}

	virtual int cursorPosition() const override {
		if (vtbl->cursorPosition == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->cursorPosition(this);
		return static_cast<int>(callback_return_value);
	}

	virtual void setCursorPosition(int position) override {
		if (vtbl->setCursorPosition == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = position;
		vtbl->setCursorPosition(this, sigval1);
	}

	virtual QString text(int startOffset, int endOffset) const override {
		if (vtbl->text == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		int sigval1 = startOffset;
		int sigval2 = endOffset;
		struct seaqt_string callback_return_value = vtbl->text(this, sigval1, sigval2);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual QString textBeforeOffset(int offset, QAccessible::TextBoundaryType boundaryType, int* startOffset, int* endOffset) const override {
		if (vtbl->textBeforeOffset == 0) {
			return QAccessibleTextInterface::textBeforeOffset(offset, boundaryType, startOffset, endOffset);
		}

		int sigval1 = offset;
		QAccessible::TextBoundaryType boundaryType_ret = boundaryType;
		int sigval2 = static_cast<int>(boundaryType_ret);
		int* sigval3 = startOffset;
		int* sigval4 = endOffset;
		struct seaqt_string callback_return_value = vtbl->textBeforeOffset(this, sigval1, sigval2, sigval3, sigval4);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QAccessibleTextInterface_virtualbase_textBeforeOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);

	virtual QString textAfterOffset(int offset, QAccessible::TextBoundaryType boundaryType, int* startOffset, int* endOffset) const override {
		if (vtbl->textAfterOffset == 0) {
			return QAccessibleTextInterface::textAfterOffset(offset, boundaryType, startOffset, endOffset);
		}

		int sigval1 = offset;
		QAccessible::TextBoundaryType boundaryType_ret = boundaryType;
		int sigval2 = static_cast<int>(boundaryType_ret);
		int* sigval3 = startOffset;
		int* sigval4 = endOffset;
		struct seaqt_string callback_return_value = vtbl->textAfterOffset(this, sigval1, sigval2, sigval3, sigval4);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QAccessibleTextInterface_virtualbase_textAfterOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);

	virtual QString textAtOffset(int offset, QAccessible::TextBoundaryType boundaryType, int* startOffset, int* endOffset) const override {
		if (vtbl->textAtOffset == 0) {
			return QAccessibleTextInterface::textAtOffset(offset, boundaryType, startOffset, endOffset);
		}

		int sigval1 = offset;
		QAccessible::TextBoundaryType boundaryType_ret = boundaryType;
		int sigval2 = static_cast<int>(boundaryType_ret);
		int* sigval3 = startOffset;
		int* sigval4 = endOffset;
		struct seaqt_string callback_return_value = vtbl->textAtOffset(this, sigval1, sigval2, sigval3, sigval4);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QAccessibleTextInterface_virtualbase_textAtOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);

	virtual int characterCount() const override {
		if (vtbl->characterCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->characterCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QRect characterRect(int offset) const override {
		if (vtbl->characterRect == 0) {
			return QRect(); // Pure virtual, there is no base we can call
		}

		int sigval1 = offset;
		QRect* callback_return_value = vtbl->characterRect(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual int offsetAtPoint(const QPoint& point) const override {
		if (vtbl->offsetAtPoint == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		const QPoint& point_ret = point;
		// Cast returned reference into pointer
		QPoint* sigval1 = const_cast<QPoint*>(&point_ret);
		int callback_return_value = vtbl->offsetAtPoint(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	virtual void scrollToSubstring(int startIndex, int endIndex) override {
		if (vtbl->scrollToSubstring == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = startIndex;
		int sigval2 = endIndex;
		vtbl->scrollToSubstring(this, sigval1, sigval2);
	}

	virtual QString attributes(int offset, int* startOffset, int* endOffset) const override {
		if (vtbl->attributes == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		int sigval1 = offset;
		int* sigval2 = startOffset;
		int* sigval3 = endOffset;
		struct seaqt_string callback_return_value = vtbl->attributes(this, sigval1, sigval2, sigval3);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

};

VirtualQAccessibleTextInterface* QAccessibleTextInterface_new(const QAccessibleTextInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextInterface(vtbl) : nullptr;
}

void QAccessibleTextInterface_selection(const QAccessibleTextInterface* self, int selectionIndex, int* startOffset, int* endOffset) {
	self->selection(static_cast<int>(selectionIndex), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
}

int QAccessibleTextInterface_selectionCount(const QAccessibleTextInterface* self) {
	return self->selectionCount();
}

void QAccessibleTextInterface_addSelection(QAccessibleTextInterface* self, int startOffset, int endOffset) {
	self->addSelection(static_cast<int>(startOffset), static_cast<int>(endOffset));
}

void QAccessibleTextInterface_removeSelection(QAccessibleTextInterface* self, int selectionIndex) {
	self->removeSelection(static_cast<int>(selectionIndex));
}

void QAccessibleTextInterface_setSelection(QAccessibleTextInterface* self, int selectionIndex, int startOffset, int endOffset) {
	self->setSelection(static_cast<int>(selectionIndex), static_cast<int>(startOffset), static_cast<int>(endOffset));
}

int QAccessibleTextInterface_cursorPosition(const QAccessibleTextInterface* self) {
	return self->cursorPosition();
}

void QAccessibleTextInterface_setCursorPosition(QAccessibleTextInterface* self, int position) {
	self->setCursorPosition(static_cast<int>(position));
}

struct seaqt_string QAccessibleTextInterface_text(const QAccessibleTextInterface* self, int startOffset, int endOffset) {
	QString _ret = self->text(static_cast<int>(startOffset), static_cast<int>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextInterface_textBeforeOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {
	QString _ret = self->textBeforeOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextInterface_textAfterOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {
	QString _ret = self->textAfterOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextInterface_textAtOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {
	QString _ret = self->textAtOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleTextInterface_characterCount(const QAccessibleTextInterface* self) {
	return self->characterCount();
}

QRect* QAccessibleTextInterface_characterRect(const QAccessibleTextInterface* self, int offset) {
	return new QRect(self->characterRect(static_cast<int>(offset)));
}

int QAccessibleTextInterface_offsetAtPoint(const QAccessibleTextInterface* self, QPoint* point) {
	return self->offsetAtPoint(*point);
}

void QAccessibleTextInterface_scrollToSubstring(QAccessibleTextInterface* self, int startIndex, int endIndex) {
	self->scrollToSubstring(static_cast<int>(startIndex), static_cast<int>(endIndex));
}

struct seaqt_string QAccessibleTextInterface_attributes(const QAccessibleTextInterface* self, int offset, int* startOffset, int* endOffset) {
	QString _ret = self->attributes(static_cast<int>(offset), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void* QAccessibleTextInterface_vdata(VirtualQAccessibleTextInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextInterface>()); }
VirtualQAccessibleTextInterface* vdata_QAccessibleTextInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextInterface>()); }

struct seaqt_string QAccessibleTextInterface_virtualbase_textBeforeOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {

	QString _ret = self->QAccessibleTextInterface::textBeforeOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextInterface_virtualbase_textAfterOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {

	QString _ret = self->QAccessibleTextInterface::textAfterOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextInterface_virtualbase_textAtOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset) {

	QString _ret = self->QAccessibleTextInterface::textAtOffset(static_cast<int>(offset), static_cast<QAccessible::TextBoundaryType>(boundaryType), static_cast<int*>(startOffset), static_cast<int*>(endOffset));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QAccessibleTextInterface_delete(QAccessibleTextInterface* self) {
	delete self;
}

class VirtualQAccessibleEditableTextInterface final : public QAccessibleEditableTextInterface {
	const QAccessibleEditableTextInterface_VTable* vtbl;
public:
	friend void* QAccessibleEditableTextInterface_vdata(VirtualQAccessibleEditableTextInterface* self);
	friend VirtualQAccessibleEditableTextInterface* vdata_QAccessibleEditableTextInterface(void* vdata);

	VirtualQAccessibleEditableTextInterface(const QAccessibleEditableTextInterface_VTable* vtbl): QAccessibleEditableTextInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleEditableTextInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual void deleteText(int startOffset, int endOffset) override {
		if (vtbl->deleteText == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = startOffset;
		int sigval2 = endOffset;
		vtbl->deleteText(this, sigval1, sigval2);
	}

	virtual void insertText(int offset, const QString& text) override {
		if (vtbl->insertText == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = offset;
		const QString text_ret = text;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray text_b = text_ret.toUtf8();
		struct seaqt_string text_ms;
		text_ms.len = text_b.length();
		text_ms.data = static_cast<char*>(malloc(text_ms.len));
		memcpy(text_ms.data, text_b.data(), text_ms.len);
		struct seaqt_string sigval2 = text_ms;
		vtbl->insertText(this, sigval1, sigval2);
	}

	virtual void replaceText(int startOffset, int endOffset, const QString& text) override {
		if (vtbl->replaceText == 0) {
			return; // Pure virtual, there is no base we can call
		}

		int sigval1 = startOffset;
		int sigval2 = endOffset;
		const QString text_ret = text;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray text_b = text_ret.toUtf8();
		struct seaqt_string text_ms;
		text_ms.len = text_b.length();
		text_ms.data = static_cast<char*>(malloc(text_ms.len));
		memcpy(text_ms.data, text_b.data(), text_ms.len);
		struct seaqt_string sigval3 = text_ms;
		vtbl->replaceText(this, sigval1, sigval2, sigval3);
	}

};

VirtualQAccessibleEditableTextInterface* QAccessibleEditableTextInterface_new(const QAccessibleEditableTextInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleEditableTextInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleEditableTextInterface(vtbl) : nullptr;
}

void QAccessibleEditableTextInterface_deleteText(QAccessibleEditableTextInterface* self, int startOffset, int endOffset) {
	self->deleteText(static_cast<int>(startOffset), static_cast<int>(endOffset));
}

void QAccessibleEditableTextInterface_insertText(QAccessibleEditableTextInterface* self, int offset, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	self->insertText(static_cast<int>(offset), text_QString);
}

void QAccessibleEditableTextInterface_replaceText(QAccessibleEditableTextInterface* self, int startOffset, int endOffset, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	self->replaceText(static_cast<int>(startOffset), static_cast<int>(endOffset), text_QString);
}

void* QAccessibleEditableTextInterface_vdata(VirtualQAccessibleEditableTextInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleEditableTextInterface>()); }
VirtualQAccessibleEditableTextInterface* vdata_QAccessibleEditableTextInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleEditableTextInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleEditableTextInterface>()); }

void QAccessibleEditableTextInterface_delete(QAccessibleEditableTextInterface* self) {
	delete self;
}

class VirtualQAccessibleValueInterface final : public QAccessibleValueInterface {
	const QAccessibleValueInterface_VTable* vtbl;
public:
	friend void* QAccessibleValueInterface_vdata(VirtualQAccessibleValueInterface* self);
	friend VirtualQAccessibleValueInterface* vdata_QAccessibleValueInterface(void* vdata);

	VirtualQAccessibleValueInterface(const QAccessibleValueInterface_VTable* vtbl): QAccessibleValueInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleValueInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QVariant currentValue() const override {
		if (vtbl->currentValue == 0) {
			return QVariant(); // Pure virtual, there is no base we can call
		}

		QVariant* callback_return_value = vtbl->currentValue(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual void setCurrentValue(const QVariant& value) override {
		if (vtbl->setCurrentValue == 0) {
			return; // Pure virtual, there is no base we can call
		}

		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval1 = const_cast<QVariant*>(&value_ret);
		vtbl->setCurrentValue(this, sigval1);
	}

	virtual QVariant maximumValue() const override {
		if (vtbl->maximumValue == 0) {
			return QVariant(); // Pure virtual, there is no base we can call
		}

		QVariant* callback_return_value = vtbl->maximumValue(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual QVariant minimumValue() const override {
		if (vtbl->minimumValue == 0) {
			return QVariant(); // Pure virtual, there is no base we can call
		}

		QVariant* callback_return_value = vtbl->minimumValue(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual QVariant minimumStepSize() const override {
		if (vtbl->minimumStepSize == 0) {
			return QVariant(); // Pure virtual, there is no base we can call
		}

		QVariant* callback_return_value = vtbl->minimumStepSize(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

};

VirtualQAccessibleValueInterface* QAccessibleValueInterface_new(const QAccessibleValueInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleValueInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleValueInterface(vtbl) : nullptr;
}

QVariant* QAccessibleValueInterface_currentValue(const QAccessibleValueInterface* self) {
	return new QVariant(self->currentValue());
}

void QAccessibleValueInterface_setCurrentValue(QAccessibleValueInterface* self, QVariant* value) {
	self->setCurrentValue(*value);
}

QVariant* QAccessibleValueInterface_maximumValue(const QAccessibleValueInterface* self) {
	return new QVariant(self->maximumValue());
}

QVariant* QAccessibleValueInterface_minimumValue(const QAccessibleValueInterface* self) {
	return new QVariant(self->minimumValue());
}

QVariant* QAccessibleValueInterface_minimumStepSize(const QAccessibleValueInterface* self) {
	return new QVariant(self->minimumStepSize());
}

void* QAccessibleValueInterface_vdata(VirtualQAccessibleValueInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleValueInterface>()); }
VirtualQAccessibleValueInterface* vdata_QAccessibleValueInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleValueInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleValueInterface>()); }

void QAccessibleValueInterface_delete(QAccessibleValueInterface* self) {
	delete self;
}

class VirtualQAccessibleTableCellInterface final : public QAccessibleTableCellInterface {
	const QAccessibleTableCellInterface_VTable* vtbl;
public:
	friend void* QAccessibleTableCellInterface_vdata(VirtualQAccessibleTableCellInterface* self);
	friend VirtualQAccessibleTableCellInterface* vdata_QAccessibleTableCellInterface(void* vdata);

	VirtualQAccessibleTableCellInterface(const QAccessibleTableCellInterface_VTable* vtbl): QAccessibleTableCellInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTableCellInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual bool isSelected() const override {
		if (vtbl->isSelected == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		bool callback_return_value = vtbl->isSelected(this);
		return callback_return_value;
	}

	virtual QList<QAccessibleInterface *> columnHeaderCells() const override {
		if (vtbl->columnHeaderCells == 0) {
			return QList<QAccessibleInterface *>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of QAccessibleInterface* */  callback_return_value = vtbl->columnHeaderCells(this);
		QList<QAccessibleInterface *> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QAccessibleInterface** callback_return_value_arr = static_cast<QAccessibleInterface**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(callback_return_value_arr[i]);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual QList<QAccessibleInterface *> rowHeaderCells() const override {
		if (vtbl->rowHeaderCells == 0) {
			return QList<QAccessibleInterface *>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of QAccessibleInterface* */  callback_return_value = vtbl->rowHeaderCells(this);
		QList<QAccessibleInterface *> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QAccessibleInterface** callback_return_value_arr = static_cast<QAccessibleInterface**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(callback_return_value_arr[i]);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual int columnIndex() const override {
		if (vtbl->columnIndex == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->columnIndex(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int rowIndex() const override {
		if (vtbl->rowIndex == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->rowIndex(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int columnExtent() const override {
		if (vtbl->columnExtent == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->columnExtent(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int rowExtent() const override {
		if (vtbl->rowExtent == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->rowExtent(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QAccessibleInterface* table() const override {
		if (vtbl->table == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		QAccessibleInterface* callback_return_value = vtbl->table(this);
		return callback_return_value;
	}

};

VirtualQAccessibleTableCellInterface* QAccessibleTableCellInterface_new(const QAccessibleTableCellInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTableCellInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTableCellInterface(vtbl) : nullptr;
}

bool QAccessibleTableCellInterface_isSelected(const QAccessibleTableCellInterface* self) {
	return self->isSelected();
}

struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_columnHeaderCells(const QAccessibleTableCellInterface* self) {
	QList<QAccessibleInterface *> _ret = self->columnHeaderCells();
	// Convert QList<> from C++ memory to manually-managed C memory
	QAccessibleInterface** _arr = static_cast<QAccessibleInterface**>(malloc(sizeof(QAccessibleInterface*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_rowHeaderCells(const QAccessibleTableCellInterface* self) {
	QList<QAccessibleInterface *> _ret = self->rowHeaderCells();
	// Convert QList<> from C++ memory to manually-managed C memory
	QAccessibleInterface** _arr = static_cast<QAccessibleInterface**>(malloc(sizeof(QAccessibleInterface*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

int QAccessibleTableCellInterface_columnIndex(const QAccessibleTableCellInterface* self) {
	return self->columnIndex();
}

int QAccessibleTableCellInterface_rowIndex(const QAccessibleTableCellInterface* self) {
	return self->rowIndex();
}

int QAccessibleTableCellInterface_columnExtent(const QAccessibleTableCellInterface* self) {
	return self->columnExtent();
}

int QAccessibleTableCellInterface_rowExtent(const QAccessibleTableCellInterface* self) {
	return self->rowExtent();
}

QAccessibleInterface* QAccessibleTableCellInterface_table(const QAccessibleTableCellInterface* self) {
	return self->table();
}

void* QAccessibleTableCellInterface_vdata(VirtualQAccessibleTableCellInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTableCellInterface>()); }
VirtualQAccessibleTableCellInterface* vdata_QAccessibleTableCellInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleTableCellInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTableCellInterface>()); }

void QAccessibleTableCellInterface_delete(QAccessibleTableCellInterface* self) {
	delete self;
}

class VirtualQAccessibleTableInterface final : public QAccessibleTableInterface {
	const QAccessibleTableInterface_VTable* vtbl;
public:
	friend void* QAccessibleTableInterface_vdata(VirtualQAccessibleTableInterface* self);
	friend VirtualQAccessibleTableInterface* vdata_QAccessibleTableInterface(void* vdata);

	VirtualQAccessibleTableInterface(const QAccessibleTableInterface_VTable* vtbl): QAccessibleTableInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTableInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* caption() const override {
		if (vtbl->caption == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		QAccessibleInterface* callback_return_value = vtbl->caption(this);
		return callback_return_value;
	}

	virtual QAccessibleInterface* summary() const override {
		if (vtbl->summary == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		QAccessibleInterface* callback_return_value = vtbl->summary(this);
		return callback_return_value;
	}

	virtual QAccessibleInterface* cellAt(int row, int column) const override {
		if (vtbl->cellAt == 0) {
			return nullptr; // Pure virtual, there is no base we can call
		}

		int sigval1 = row;
		int sigval2 = column;
		QAccessibleInterface* callback_return_value = vtbl->cellAt(this, sigval1, sigval2);
		return callback_return_value;
	}

	virtual int selectedCellCount() const override {
		if (vtbl->selectedCellCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->selectedCellCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QList<QAccessibleInterface *> selectedCells() const override {
		if (vtbl->selectedCells == 0) {
			return QList<QAccessibleInterface *>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of QAccessibleInterface* */  callback_return_value = vtbl->selectedCells(this);
		QList<QAccessibleInterface *> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QAccessibleInterface** callback_return_value_arr = static_cast<QAccessibleInterface**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(callback_return_value_arr[i]);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual QString columnDescription(int column) const override {
		if (vtbl->columnDescription == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		int sigval1 = column;
		struct seaqt_string callback_return_value = vtbl->columnDescription(this, sigval1);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual QString rowDescription(int row) const override {
		if (vtbl->rowDescription == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		int sigval1 = row;
		struct seaqt_string callback_return_value = vtbl->rowDescription(this, sigval1);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual int selectedColumnCount() const override {
		if (vtbl->selectedColumnCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->selectedColumnCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int selectedRowCount() const override {
		if (vtbl->selectedRowCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->selectedRowCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int columnCount() const override {
		if (vtbl->columnCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->columnCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int rowCount() const override {
		if (vtbl->rowCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->rowCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QList<int> selectedColumns() const override {
		if (vtbl->selectedColumns == 0) {
			return QList<int>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of int */  callback_return_value = vtbl->selectedColumns(this);
		QList<int> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		int* callback_return_value_arr = static_cast<int*>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(static_cast<int>(callback_return_value_arr[i]));
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual QList<int> selectedRows() const override {
		if (vtbl->selectedRows == 0) {
			return QList<int>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of int */  callback_return_value = vtbl->selectedRows(this);
		QList<int> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		int* callback_return_value_arr = static_cast<int*>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(static_cast<int>(callback_return_value_arr[i]));
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual bool isColumnSelected(int column) const override {
		if (vtbl->isColumnSelected == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = column;
		bool callback_return_value = vtbl->isColumnSelected(this, sigval1);
		return callback_return_value;
	}

	virtual bool isRowSelected(int row) const override {
		if (vtbl->isRowSelected == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = row;
		bool callback_return_value = vtbl->isRowSelected(this, sigval1);
		return callback_return_value;
	}

	virtual bool selectRow(int row) override {
		if (vtbl->selectRow == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = row;
		bool callback_return_value = vtbl->selectRow(this, sigval1);
		return callback_return_value;
	}

	virtual bool selectColumn(int column) override {
		if (vtbl->selectColumn == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = column;
		bool callback_return_value = vtbl->selectColumn(this, sigval1);
		return callback_return_value;
	}

	virtual bool unselectRow(int row) override {
		if (vtbl->unselectRow == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = row;
		bool callback_return_value = vtbl->unselectRow(this, sigval1);
		return callback_return_value;
	}

	virtual bool unselectColumn(int column) override {
		if (vtbl->unselectColumn == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		int sigval1 = column;
		bool callback_return_value = vtbl->unselectColumn(this, sigval1);
		return callback_return_value;
	}

	virtual void modelChange(QAccessibleTableModelChangeEvent* event) override {
		if (vtbl->modelChange == 0) {
			return; // Pure virtual, there is no base we can call
		}

		QAccessibleTableModelChangeEvent* sigval1 = event;
		vtbl->modelChange(this, sigval1);
	}

};

VirtualQAccessibleTableInterface* QAccessibleTableInterface_new(const QAccessibleTableInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTableInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTableInterface(vtbl) : nullptr;
}

QAccessibleInterface* QAccessibleTableInterface_caption(const QAccessibleTableInterface* self) {
	return self->caption();
}

QAccessibleInterface* QAccessibleTableInterface_summary(const QAccessibleTableInterface* self) {
	return self->summary();
}

QAccessibleInterface* QAccessibleTableInterface_cellAt(const QAccessibleTableInterface* self, int row, int column) {
	return self->cellAt(static_cast<int>(row), static_cast<int>(column));
}

int QAccessibleTableInterface_selectedCellCount(const QAccessibleTableInterface* self) {
	return self->selectedCellCount();
}

struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableInterface_selectedCells(const QAccessibleTableInterface* self) {
	QList<QAccessibleInterface *> _ret = self->selectedCells();
	// Convert QList<> from C++ memory to manually-managed C memory
	QAccessibleInterface** _arr = static_cast<QAccessibleInterface**>(malloc(sizeof(QAccessibleInterface*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QAccessibleTableInterface_columnDescription(const QAccessibleTableInterface* self, int column) {
	QString _ret = self->columnDescription(static_cast<int>(column));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTableInterface_rowDescription(const QAccessibleTableInterface* self, int row) {
	QString _ret = self->rowDescription(static_cast<int>(row));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleTableInterface_selectedColumnCount(const QAccessibleTableInterface* self) {
	return self->selectedColumnCount();
}

int QAccessibleTableInterface_selectedRowCount(const QAccessibleTableInterface* self) {
	return self->selectedRowCount();
}

int QAccessibleTableInterface_columnCount(const QAccessibleTableInterface* self) {
	return self->columnCount();
}

int QAccessibleTableInterface_rowCount(const QAccessibleTableInterface* self) {
	return self->rowCount();
}

struct seaqt_array /* of int */  QAccessibleTableInterface_selectedColumns(const QAccessibleTableInterface* self) {
	QList<int> _ret = self->selectedColumns();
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

struct seaqt_array /* of int */  QAccessibleTableInterface_selectedRows(const QAccessibleTableInterface* self) {
	QList<int> _ret = self->selectedRows();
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

bool QAccessibleTableInterface_isColumnSelected(const QAccessibleTableInterface* self, int column) {
	return self->isColumnSelected(static_cast<int>(column));
}

bool QAccessibleTableInterface_isRowSelected(const QAccessibleTableInterface* self, int row) {
	return self->isRowSelected(static_cast<int>(row));
}

bool QAccessibleTableInterface_selectRow(QAccessibleTableInterface* self, int row) {
	return self->selectRow(static_cast<int>(row));
}

bool QAccessibleTableInterface_selectColumn(QAccessibleTableInterface* self, int column) {
	return self->selectColumn(static_cast<int>(column));
}

bool QAccessibleTableInterface_unselectRow(QAccessibleTableInterface* self, int row) {
	return self->unselectRow(static_cast<int>(row));
}

bool QAccessibleTableInterface_unselectColumn(QAccessibleTableInterface* self, int column) {
	return self->unselectColumn(static_cast<int>(column));
}

void QAccessibleTableInterface_modelChange(QAccessibleTableInterface* self, QAccessibleTableModelChangeEvent* event) {
	self->modelChange(event);
}

void* QAccessibleTableInterface_vdata(VirtualQAccessibleTableInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTableInterface>()); }
VirtualQAccessibleTableInterface* vdata_QAccessibleTableInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleTableInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTableInterface>()); }

void QAccessibleTableInterface_delete(QAccessibleTableInterface* self) {
	delete self;
}

class VirtualQAccessibleActionInterface final : public QAccessibleActionInterface {
	const QAccessibleActionInterface_VTable* vtbl;
public:
	friend void* QAccessibleActionInterface_vdata(VirtualQAccessibleActionInterface* self);
	friend VirtualQAccessibleActionInterface* vdata_QAccessibleActionInterface(void* vdata);

	VirtualQAccessibleActionInterface(const QAccessibleActionInterface_VTable* vtbl): QAccessibleActionInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleActionInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QStringList actionNames() const override {
		if (vtbl->actionNames == 0) {
			return QStringList(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of struct seaqt_string */  callback_return_value = vtbl->actionNames(this);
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

	virtual QString localizedActionName(const QString& name) const override {
		if (vtbl->localizedActionName == 0) {
			return QAccessibleActionInterface::localizedActionName(name);
		}

		const QString name_ret = name;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray name_b = name_ret.toUtf8();
		struct seaqt_string name_ms;
		name_ms.len = name_b.length();
		name_ms.data = static_cast<char*>(malloc(name_ms.len));
		memcpy(name_ms.data, name_b.data(), name_ms.len);
		struct seaqt_string sigval1 = name_ms;
		struct seaqt_string callback_return_value = vtbl->localizedActionName(this, sigval1);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionName(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);

	virtual QString localizedActionDescription(const QString& name) const override {
		if (vtbl->localizedActionDescription == 0) {
			return QAccessibleActionInterface::localizedActionDescription(name);
		}

		const QString name_ret = name;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray name_b = name_ret.toUtf8();
		struct seaqt_string name_ms;
		name_ms.len = name_b.length();
		name_ms.data = static_cast<char*>(malloc(name_ms.len));
		memcpy(name_ms.data, name_b.data(), name_ms.len);
		struct seaqt_string sigval1 = name_ms;
		struct seaqt_string callback_return_value = vtbl->localizedActionDescription(this, sigval1);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionDescription(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);

	virtual void doAction(const QString& actionName) override {
		if (vtbl->doAction == 0) {
			return; // Pure virtual, there is no base we can call
		}

		const QString actionName_ret = actionName;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray actionName_b = actionName_ret.toUtf8();
		struct seaqt_string actionName_ms;
		actionName_ms.len = actionName_b.length();
		actionName_ms.data = static_cast<char*>(malloc(actionName_ms.len));
		memcpy(actionName_ms.data, actionName_b.data(), actionName_ms.len);
		struct seaqt_string sigval1 = actionName_ms;
		vtbl->doAction(this, sigval1);
	}

	virtual QStringList keyBindingsForAction(const QString& actionName) const override {
		if (vtbl->keyBindingsForAction == 0) {
			return QStringList(); // Pure virtual, there is no base we can call
		}

		const QString actionName_ret = actionName;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray actionName_b = actionName_ret.toUtf8();
		struct seaqt_string actionName_ms;
		actionName_ms.len = actionName_b.length();
		actionName_ms.data = static_cast<char*>(malloc(actionName_ms.len));
		memcpy(actionName_ms.data, actionName_b.data(), actionName_ms.len);
		struct seaqt_string sigval1 = actionName_ms;
		struct seaqt_array /* of struct seaqt_string */  callback_return_value = vtbl->keyBindingsForAction(this, sigval1);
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

};

VirtualQAccessibleActionInterface* QAccessibleActionInterface_new(const QAccessibleActionInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleActionInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleActionInterface(vtbl) : nullptr;
}

struct seaqt_string QAccessibleActionInterface_tr_sourceText(const char* sourceText) {
	QString _ret = QAccessibleActionInterface::tr(sourceText);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_actionNames(const QAccessibleActionInterface* self) {
	QStringList _ret = self->actionNames();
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

struct seaqt_string QAccessibleActionInterface_localizedActionName(const QAccessibleActionInterface* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	QString _ret = self->localizedActionName(name_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_localizedActionDescription(const QAccessibleActionInterface* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	QString _ret = self->localizedActionDescription(name_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QAccessibleActionInterface_doAction(QAccessibleActionInterface* self, struct seaqt_string actionName) {
	QString actionName_QString = QString::fromUtf8(actionName.data, actionName.len);
	self->doAction(actionName_QString);
}

struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_keyBindingsForAction(const QAccessibleActionInterface* self, struct seaqt_string actionName) {
	QString actionName_QString = QString::fromUtf8(actionName.data, actionName.len);
	QStringList _ret = self->keyBindingsForAction(actionName_QString);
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

struct seaqt_string QAccessibleActionInterface_pressAction() {
	const QString _ret = QAccessibleActionInterface::pressAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_increaseAction() {
	const QString _ret = QAccessibleActionInterface::increaseAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_decreaseAction() {
	const QString _ret = QAccessibleActionInterface::decreaseAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_showMenuAction() {
	const QString _ret = QAccessibleActionInterface::showMenuAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_setFocusAction() {
	const QString _ret = QAccessibleActionInterface::setFocusAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_showOnScreenAction() {
	const QString _ret = QAccessibleActionInterface::showOnScreenAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_toggleAction() {
	const QString _ret = QAccessibleActionInterface::toggleAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_scrollLeftAction() {
	QString _ret = QAccessibleActionInterface::scrollLeftAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_scrollRightAction() {
	QString _ret = QAccessibleActionInterface::scrollRightAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_scrollUpAction() {
	QString _ret = QAccessibleActionInterface::scrollUpAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_scrollDownAction() {
	QString _ret = QAccessibleActionInterface::scrollDownAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_nextPageAction() {
	QString _ret = QAccessibleActionInterface::nextPageAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_previousPageAction() {
	QString _ret = QAccessibleActionInterface::previousPageAction();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_tr_sourceText_disambiguation(const char* sourceText, const char* disambiguation) {
	QString _ret = QAccessibleActionInterface::tr(sourceText, disambiguation);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_tr_sourceText_disambiguation_n(const char* sourceText, const char* disambiguation, int n) {
	QString _ret = QAccessibleActionInterface::tr(sourceText, disambiguation, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void* QAccessibleActionInterface_vdata(VirtualQAccessibleActionInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleActionInterface>()); }
VirtualQAccessibleActionInterface* vdata_QAccessibleActionInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleActionInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleActionInterface>()); }

struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionName(const VirtualQAccessibleActionInterface* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);

	QString _ret = self->QAccessibleActionInterface::localizedActionName(name_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionDescription(const VirtualQAccessibleActionInterface* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);

	QString _ret = self->QAccessibleActionInterface::localizedActionDescription(name_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QAccessibleActionInterface_delete(QAccessibleActionInterface* self) {
	delete self;
}

class VirtualQAccessibleImageInterface final : public QAccessibleImageInterface {
	const QAccessibleImageInterface_VTable* vtbl;
public:
	friend void* QAccessibleImageInterface_vdata(VirtualQAccessibleImageInterface* self);
	friend VirtualQAccessibleImageInterface* vdata_QAccessibleImageInterface(void* vdata);

	VirtualQAccessibleImageInterface(const QAccessibleImageInterface_VTable* vtbl): QAccessibleImageInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleImageInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QString imageDescription() const override {
		if (vtbl->imageDescription == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		struct seaqt_string callback_return_value = vtbl->imageDescription(this);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual QSize imageSize() const override {
		if (vtbl->imageSize == 0) {
			return QSize(); // Pure virtual, there is no base we can call
		}

		QSize* callback_return_value = vtbl->imageSize(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual QPoint imagePosition() const override {
		if (vtbl->imagePosition == 0) {
			return QPoint(); // Pure virtual, there is no base we can call
		}

		QPoint* callback_return_value = vtbl->imagePosition(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

};

VirtualQAccessibleImageInterface* QAccessibleImageInterface_new(const QAccessibleImageInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleImageInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleImageInterface(vtbl) : nullptr;
}

struct seaqt_string QAccessibleImageInterface_imageDescription(const QAccessibleImageInterface* self) {
	QString _ret = self->imageDescription();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QSize* QAccessibleImageInterface_imageSize(const QAccessibleImageInterface* self) {
	return new QSize(self->imageSize());
}

QPoint* QAccessibleImageInterface_imagePosition(const QAccessibleImageInterface* self) {
	return new QPoint(self->imagePosition());
}

void* QAccessibleImageInterface_vdata(VirtualQAccessibleImageInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleImageInterface>()); }
VirtualQAccessibleImageInterface* vdata_QAccessibleImageInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleImageInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleImageInterface>()); }

void QAccessibleImageInterface_delete(QAccessibleImageInterface* self) {
	delete self;
}

class VirtualQAccessibleHyperlinkInterface final : public QAccessibleHyperlinkInterface {
	const QAccessibleHyperlinkInterface_VTable* vtbl;
public:
	friend void* QAccessibleHyperlinkInterface_vdata(VirtualQAccessibleHyperlinkInterface* self);
	friend VirtualQAccessibleHyperlinkInterface* vdata_QAccessibleHyperlinkInterface(void* vdata);

	VirtualQAccessibleHyperlinkInterface(const QAccessibleHyperlinkInterface_VTable* vtbl): QAccessibleHyperlinkInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleHyperlinkInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QString anchor() const override {
		if (vtbl->anchor == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		struct seaqt_string callback_return_value = vtbl->anchor(this);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual QString anchorTarget() const override {
		if (vtbl->anchorTarget == 0) {
			return QString(); // Pure virtual, there is no base we can call
		}

		struct seaqt_string callback_return_value = vtbl->anchorTarget(this);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	virtual int startIndex() const override {
		if (vtbl->startIndex == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->startIndex(this);
		return static_cast<int>(callback_return_value);
	}

	virtual int endIndex() const override {
		if (vtbl->endIndex == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->endIndex(this);
		return static_cast<int>(callback_return_value);
	}

	virtual bool isValid() const override {
		if (vtbl->isValid == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		bool callback_return_value = vtbl->isValid(this);
		return callback_return_value;
	}

};

VirtualQAccessibleHyperlinkInterface* QAccessibleHyperlinkInterface_new(const QAccessibleHyperlinkInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleHyperlinkInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleHyperlinkInterface(vtbl) : nullptr;
}

struct seaqt_string QAccessibleHyperlinkInterface_anchor(const QAccessibleHyperlinkInterface* self) {
	QString _ret = self->anchor();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleHyperlinkInterface_anchorTarget(const QAccessibleHyperlinkInterface* self) {
	QString _ret = self->anchorTarget();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleHyperlinkInterface_startIndex(const QAccessibleHyperlinkInterface* self) {
	return self->startIndex();
}

int QAccessibleHyperlinkInterface_endIndex(const QAccessibleHyperlinkInterface* self) {
	return self->endIndex();
}

bool QAccessibleHyperlinkInterface_isValid(const QAccessibleHyperlinkInterface* self) {
	return self->isValid();
}

void* QAccessibleHyperlinkInterface_vdata(VirtualQAccessibleHyperlinkInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleHyperlinkInterface>()); }
VirtualQAccessibleHyperlinkInterface* vdata_QAccessibleHyperlinkInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleHyperlinkInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleHyperlinkInterface>()); }

void QAccessibleHyperlinkInterface_delete(QAccessibleHyperlinkInterface* self) {
	delete self;
}

class VirtualQAccessibleSelectionInterface final : public QAccessibleSelectionInterface {
	const QAccessibleSelectionInterface_VTable* vtbl;
public:
	friend void* QAccessibleSelectionInterface_vdata(VirtualQAccessibleSelectionInterface* self);
	friend VirtualQAccessibleSelectionInterface* vdata_QAccessibleSelectionInterface(void* vdata);

	VirtualQAccessibleSelectionInterface(const QAccessibleSelectionInterface_VTable* vtbl): QAccessibleSelectionInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleSelectionInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual int selectedItemCount() const override {
		if (vtbl->selectedItemCount == 0) {
			return 0; // Pure virtual, there is no base we can call
		}

		int callback_return_value = vtbl->selectedItemCount(this);
		return static_cast<int>(callback_return_value);
	}

	virtual QList<QAccessibleInterface *> selectedItems() const override {
		if (vtbl->selectedItems == 0) {
			return QList<QAccessibleInterface *>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of QAccessibleInterface* */  callback_return_value = vtbl->selectedItems(this);
		QList<QAccessibleInterface *> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QAccessibleInterface** callback_return_value_arr = static_cast<QAccessibleInterface**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(callback_return_value_arr[i]);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual QAccessibleInterface* selectedItem(int selectionIndex) const override {
		if (vtbl->selectedItem == 0) {
			return QAccessibleSelectionInterface::selectedItem(selectionIndex);
		}

		int sigval1 = selectionIndex;
		QAccessibleInterface* callback_return_value = vtbl->selectedItem(this, sigval1);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleSelectionInterface_virtualbase_selectedItem(const VirtualQAccessibleSelectionInterface* self, int selectionIndex);

	virtual bool isSelected(QAccessibleInterface* childItem) const override {
		if (vtbl->isSelected == 0) {
			return QAccessibleSelectionInterface::isSelected(childItem);
		}

		QAccessibleInterface* sigval1 = childItem;
		bool callback_return_value = vtbl->isSelected(this, sigval1);
		return callback_return_value;
	}

	friend bool QAccessibleSelectionInterface_virtualbase_isSelected(const VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);

	virtual bool select(QAccessibleInterface* childItem) override {
		if (vtbl->select == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		QAccessibleInterface* sigval1 = childItem;
		bool callback_return_value = vtbl->select(this, sigval1);
		return callback_return_value;
	}

	virtual bool unselect(QAccessibleInterface* childItem) override {
		if (vtbl->unselect == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		QAccessibleInterface* sigval1 = childItem;
		bool callback_return_value = vtbl->unselect(this, sigval1);
		return callback_return_value;
	}

	virtual bool selectAll() override {
		if (vtbl->selectAll == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		bool callback_return_value = vtbl->selectAll(this);
		return callback_return_value;
	}

	virtual bool clear() override {
		if (vtbl->clear == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		bool callback_return_value = vtbl->clear(this);
		return callback_return_value;
	}

};

VirtualQAccessibleSelectionInterface* QAccessibleSelectionInterface_new(const QAccessibleSelectionInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleSelectionInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleSelectionInterface(vtbl) : nullptr;
}

int QAccessibleSelectionInterface_selectedItemCount(const QAccessibleSelectionInterface* self) {
	return self->selectedItemCount();
}

struct seaqt_array /* of QAccessibleInterface* */  QAccessibleSelectionInterface_selectedItems(const QAccessibleSelectionInterface* self) {
	QList<QAccessibleInterface *> _ret = self->selectedItems();
	// Convert QList<> from C++ memory to manually-managed C memory
	QAccessibleInterface** _arr = static_cast<QAccessibleInterface**>(malloc(sizeof(QAccessibleInterface*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = _ret[i];
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QAccessibleInterface* QAccessibleSelectionInterface_selectedItem(const QAccessibleSelectionInterface* self, int selectionIndex) {
	return self->selectedItem(static_cast<int>(selectionIndex));
}

bool QAccessibleSelectionInterface_isSelected(const QAccessibleSelectionInterface* self, QAccessibleInterface* childItem) {
	return self->isSelected(childItem);
}

bool QAccessibleSelectionInterface_select(QAccessibleSelectionInterface* self, QAccessibleInterface* childItem) {
	return self->select(childItem);
}

bool QAccessibleSelectionInterface_unselect(QAccessibleSelectionInterface* self, QAccessibleInterface* childItem) {
	return self->unselect(childItem);
}

bool QAccessibleSelectionInterface_selectAll(QAccessibleSelectionInterface* self) {
	return self->selectAll();
}

bool QAccessibleSelectionInterface_clear(QAccessibleSelectionInterface* self) {
	return self->clear();
}

void* QAccessibleSelectionInterface_vdata(VirtualQAccessibleSelectionInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleSelectionInterface>()); }
VirtualQAccessibleSelectionInterface* vdata_QAccessibleSelectionInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleSelectionInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleSelectionInterface>()); }

QAccessibleInterface* QAccessibleSelectionInterface_virtualbase_selectedItem(const VirtualQAccessibleSelectionInterface* self, int selectionIndex) {

	return self->QAccessibleSelectionInterface::selectedItem(static_cast<int>(selectionIndex));
}

bool QAccessibleSelectionInterface_virtualbase_isSelected(const VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem) {

	return self->QAccessibleSelectionInterface::isSelected(childItem);
}

void QAccessibleSelectionInterface_delete(QAccessibleSelectionInterface* self) {
	delete self;
}

class VirtualQAccessibleAttributesInterface final : public QAccessibleAttributesInterface {
	const QAccessibleAttributesInterface_VTable* vtbl;
public:
	friend void* QAccessibleAttributesInterface_vdata(VirtualQAccessibleAttributesInterface* self);
	friend VirtualQAccessibleAttributesInterface* vdata_QAccessibleAttributesInterface(void* vdata);

	VirtualQAccessibleAttributesInterface(const QAccessibleAttributesInterface_VTable* vtbl): QAccessibleAttributesInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleAttributesInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QList<QAccessible::Attribute> attributeKeys() const override {
		if (vtbl->attributeKeys == 0) {
			return QList<QAccessible::Attribute>(); // Pure virtual, there is no base we can call
		}

		struct seaqt_array /* of int */  callback_return_value = vtbl->attributeKeys(this);
		QList<QAccessible::Attribute> callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		int* callback_return_value_arr = static_cast<int*>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(static_cast<QAccessible::Attribute>(callback_return_value_arr[i]));
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	virtual QVariant attributeValue(QAccessible::Attribute key) const override {
		if (vtbl->attributeValue == 0) {
			return QVariant(); // Pure virtual, there is no base we can call
		}

		QAccessible::Attribute key_ret = key;
		int sigval1 = static_cast<int>(key_ret);
		QVariant* callback_return_value = vtbl->attributeValue(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

};

VirtualQAccessibleAttributesInterface* QAccessibleAttributesInterface_new(const QAccessibleAttributesInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleAttributesInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleAttributesInterface(vtbl) : nullptr;
}

struct seaqt_array /* of int */  QAccessibleAttributesInterface_attributeKeys(const QAccessibleAttributesInterface* self) {
	QList<QAccessible::Attribute> _ret = self->attributeKeys();
	// Convert QList<> from C++ memory to manually-managed C memory
	int* _arr = static_cast<int*>(malloc(sizeof(int) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QAccessible::Attribute _lv_ret = _ret[i];
		_arr[i] = static_cast<int>(_lv_ret);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QVariant* QAccessibleAttributesInterface_attributeValue(const QAccessibleAttributesInterface* self, int key) {
	return new QVariant(self->attributeValue(static_cast<QAccessible::Attribute>(key)));
}

void* QAccessibleAttributesInterface_vdata(VirtualQAccessibleAttributesInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleAttributesInterface>()); }
VirtualQAccessibleAttributesInterface* vdata_QAccessibleAttributesInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleAttributesInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleAttributesInterface>()); }

void QAccessibleAttributesInterface_delete(QAccessibleAttributesInterface* self) {
	delete self;
}

class VirtualQAccessibleViewportInterface final : public QAccessibleViewportInterface {
	const QAccessibleViewportInterface_VTable* vtbl;
public:
	friend void* QAccessibleViewportInterface_vdata(VirtualQAccessibleViewportInterface* self);
	friend VirtualQAccessibleViewportInterface* vdata_QAccessibleViewportInterface(void* vdata);

	VirtualQAccessibleViewportInterface(const QAccessibleViewportInterface_VTable* vtbl): QAccessibleViewportInterface(), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleViewportInterface() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QSizeF contentSize() const override {
		if (vtbl->contentSize == 0) {
			return QSizeF(); // Pure virtual, there is no base we can call
		}

		QSizeF* callback_return_value = vtbl->contentSize(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual QPointF position() const override {
		if (vtbl->position == 0) {
			return QPointF(); // Pure virtual, there is no base we can call
		}

		QPointF* callback_return_value = vtbl->position(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual QSizeF viewportSize() const override {
		if (vtbl->viewportSize == 0) {
			return QSizeF(); // Pure virtual, there is no base we can call
		}

		QSizeF* callback_return_value = vtbl->viewportSize(this);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	virtual bool isIndexed() const override {
		if (vtbl->isIndexed == 0) {
			return false; // Pure virtual, there is no base we can call
		}

		bool callback_return_value = vtbl->isIndexed(this);
		return callback_return_value;
	}

	virtual void setPosition(QPointF position) override {
		if (vtbl->setPosition == 0) {
			return; // Pure virtual, there is no base we can call
		}

		QPointF* sigval1 = new QPointF(position);
		vtbl->setPosition(this, sigval1);
	}

};

VirtualQAccessibleViewportInterface* QAccessibleViewportInterface_new(const QAccessibleViewportInterface_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleViewportInterface>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleViewportInterface(vtbl) : nullptr;
}

QSizeF* QAccessibleViewportInterface_contentSize(const QAccessibleViewportInterface* self) {
	return new QSizeF(self->contentSize());
}

QPointF* QAccessibleViewportInterface_position(const QAccessibleViewportInterface* self) {
	return new QPointF(self->position());
}

QSizeF* QAccessibleViewportInterface_viewportSize(const QAccessibleViewportInterface* self) {
	return new QSizeF(self->viewportSize());
}

bool QAccessibleViewportInterface_isIndexed(const QAccessibleViewportInterface* self) {
	return self->isIndexed();
}

void QAccessibleViewportInterface_setPosition(QAccessibleViewportInterface* self, QPointF* position) {
	self->setPosition(*position);
}

void* QAccessibleViewportInterface_vdata(VirtualQAccessibleViewportInterface* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleViewportInterface>()); }
VirtualQAccessibleViewportInterface* vdata_QAccessibleViewportInterface(void* vdata) { return reinterpret_cast<VirtualQAccessibleViewportInterface*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleViewportInterface>()); }

void QAccessibleViewportInterface_delete(QAccessibleViewportInterface* self) {
	delete self;
}

class VirtualQAccessibleEvent final : public QAccessibleEvent {
	const QAccessibleEvent_VTable* vtbl;
public:
	friend void* QAccessibleEvent_vdata(VirtualQAccessibleEvent* self);
	friend VirtualQAccessibleEvent* vdata_QAccessibleEvent(void* vdata);

	VirtualQAccessibleEvent(const QAccessibleEvent_VTable* vtbl, QObject* obj, QAccessible::Event typ): QAccessibleEvent(obj, typ), vtbl(vtbl) {}
	VirtualQAccessibleEvent(const QAccessibleEvent_VTable* vtbl, QAccessibleInterface* iface, QAccessible::Event typ): QAccessibleEvent(iface, typ), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleEvent_virtualbase_accessibleInterface(const VirtualQAccessibleEvent* self);

};

VirtualQAccessibleEvent* QAccessibleEvent_new_obj_typ(const QAccessibleEvent_VTable* vtbl, size_t vdata, QObject* obj, int typ) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleEvent(vtbl, obj, static_cast<QAccessible::Event>(typ)) : nullptr;
}

VirtualQAccessibleEvent* QAccessibleEvent_new_iface_typ(const QAccessibleEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int typ) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleEvent(vtbl, iface, static_cast<QAccessible::Event>(typ)) : nullptr;
}

int QAccessibleEvent_type(const QAccessibleEvent* self) {
	QAccessible::Event _ret = self->type();
	return static_cast<int>(_ret);
}

QObject* QAccessibleEvent_object(const QAccessibleEvent* self) {
	return self->object();
}

unsigned int QAccessibleEvent_uniqueId(const QAccessibleEvent* self) {
	QAccessible::Id _ret = self->uniqueId();
	return static_cast<unsigned int>(_ret);
}

void QAccessibleEvent_setChild(QAccessibleEvent* self, int chld) {
	self->setChild(static_cast<int>(chld));
}

int QAccessibleEvent_child(const QAccessibleEvent* self) {
	return self->child();
}

QAccessibleInterface* QAccessibleEvent_accessibleInterface(const QAccessibleEvent* self) {
	return self->accessibleInterface();
}

void* QAccessibleEvent_vdata(VirtualQAccessibleEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleEvent>()); }
VirtualQAccessibleEvent* vdata_QAccessibleEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleEvent>()); }

QAccessibleInterface* QAccessibleEvent_virtualbase_accessibleInterface(const VirtualQAccessibleEvent* self) {

	return self->QAccessibleEvent::accessibleInterface();
}

void QAccessibleEvent_delete(QAccessibleEvent* self) {
	delete self;
}

class VirtualQAccessibleStateChangeEvent final : public QAccessibleStateChangeEvent {
	const QAccessibleStateChangeEvent_VTable* vtbl;
public:
	friend void* QAccessibleStateChangeEvent_vdata(VirtualQAccessibleStateChangeEvent* self);
	friend VirtualQAccessibleStateChangeEvent* vdata_QAccessibleStateChangeEvent(void* vdata);

	VirtualQAccessibleStateChangeEvent(const QAccessibleStateChangeEvent_VTable* vtbl, QObject* obj, QAccessible::State state): QAccessibleStateChangeEvent(obj, state), vtbl(vtbl) {}
	VirtualQAccessibleStateChangeEvent(const QAccessibleStateChangeEvent_VTable* vtbl, QAccessibleInterface* iface, QAccessible::State state): QAccessibleStateChangeEvent(iface, state), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleStateChangeEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleStateChangeEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleStateChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleStateChangeEvent* self);

};

VirtualQAccessibleStateChangeEvent* QAccessibleStateChangeEvent_new_obj_state(const QAccessibleStateChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, QAccessible__State* state) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleStateChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleStateChangeEvent(vtbl, obj, *state) : nullptr;
}

VirtualQAccessibleStateChangeEvent* QAccessibleStateChangeEvent_new_iface_state(const QAccessibleStateChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, QAccessible__State* state) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleStateChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleStateChangeEvent(vtbl, iface, *state) : nullptr;
}

void QAccessibleStateChangeEvent_virtbase(QAccessibleStateChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent) {
	*outptr_QAccessibleEvent = static_cast<QAccessibleEvent*>(src);
}

QAccessible__State* QAccessibleStateChangeEvent_changedStates(const QAccessibleStateChangeEvent* self) {
	return new QAccessible::State(self->changedStates());
}

void* QAccessibleStateChangeEvent_vdata(VirtualQAccessibleStateChangeEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleStateChangeEvent>()); }
VirtualQAccessibleStateChangeEvent* vdata_QAccessibleStateChangeEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleStateChangeEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleStateChangeEvent>()); }

QAccessibleInterface* QAccessibleStateChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleStateChangeEvent* self) {

	return self->QAccessibleStateChangeEvent::accessibleInterface();
}

void QAccessibleStateChangeEvent_delete(QAccessibleStateChangeEvent* self) {
	delete self;
}

class VirtualQAccessibleTextCursorEvent final : public QAccessibleTextCursorEvent {
	const QAccessibleTextCursorEvent_VTable* vtbl;
public:
	friend void* QAccessibleTextCursorEvent_vdata(VirtualQAccessibleTextCursorEvent* self);
	friend VirtualQAccessibleTextCursorEvent* vdata_QAccessibleTextCursorEvent(void* vdata);

	VirtualQAccessibleTextCursorEvent(const QAccessibleTextCursorEvent_VTable* vtbl, QObject* obj, int cursorPos): QAccessibleTextCursorEvent(obj, cursorPos), vtbl(vtbl) {}
	VirtualQAccessibleTextCursorEvent(const QAccessibleTextCursorEvent_VTable* vtbl, QAccessibleInterface* iface, int cursorPos): QAccessibleTextCursorEvent(iface, cursorPos), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextCursorEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTextCursorEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTextCursorEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextCursorEvent* self);

};

VirtualQAccessibleTextCursorEvent* QAccessibleTextCursorEvent_new_obj_cursorPos(const QAccessibleTextCursorEvent_VTable* vtbl, size_t vdata, QObject* obj, int cursorPos) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextCursorEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextCursorEvent(vtbl, obj, static_cast<int>(cursorPos)) : nullptr;
}

VirtualQAccessibleTextCursorEvent* QAccessibleTextCursorEvent_new_iface_cursorPos(const QAccessibleTextCursorEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int cursorPos) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextCursorEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextCursorEvent(vtbl, iface, static_cast<int>(cursorPos)) : nullptr;
}

void QAccessibleTextCursorEvent_virtbase(QAccessibleTextCursorEvent* src, QAccessibleEvent** outptr_QAccessibleEvent) {
	*outptr_QAccessibleEvent = static_cast<QAccessibleEvent*>(src);
}

void QAccessibleTextCursorEvent_setCursorPosition(QAccessibleTextCursorEvent* self, int position) {
	self->setCursorPosition(static_cast<int>(position));
}

int QAccessibleTextCursorEvent_cursorPosition(const QAccessibleTextCursorEvent* self) {
	return self->cursorPosition();
}

void* QAccessibleTextCursorEvent_vdata(VirtualQAccessibleTextCursorEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextCursorEvent>()); }
VirtualQAccessibleTextCursorEvent* vdata_QAccessibleTextCursorEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextCursorEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextCursorEvent>()); }

QAccessibleInterface* QAccessibleTextCursorEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextCursorEvent* self) {

	return self->QAccessibleTextCursorEvent::accessibleInterface();
}

void QAccessibleTextCursorEvent_delete(QAccessibleTextCursorEvent* self) {
	delete self;
}

class VirtualQAccessibleTextSelectionEvent final : public QAccessibleTextSelectionEvent {
	const QAccessibleTextSelectionEvent_VTable* vtbl;
public:
	friend void* QAccessibleTextSelectionEvent_vdata(VirtualQAccessibleTextSelectionEvent* self);
	friend VirtualQAccessibleTextSelectionEvent* vdata_QAccessibleTextSelectionEvent(void* vdata);

	VirtualQAccessibleTextSelectionEvent(const QAccessibleTextSelectionEvent_VTable* vtbl, QObject* obj, int start, int end): QAccessibleTextSelectionEvent(obj, start, end), vtbl(vtbl) {}
	VirtualQAccessibleTextSelectionEvent(const QAccessibleTextSelectionEvent_VTable* vtbl, QAccessibleInterface* iface, int start, int end): QAccessibleTextSelectionEvent(iface, start, end), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextSelectionEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTextSelectionEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTextSelectionEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextSelectionEvent* self);

};

VirtualQAccessibleTextSelectionEvent* QAccessibleTextSelectionEvent_new_obj_start_end(const QAccessibleTextSelectionEvent_VTable* vtbl, size_t vdata, QObject* obj, int start, int end) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextSelectionEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextSelectionEvent(vtbl, obj, static_cast<int>(start), static_cast<int>(end)) : nullptr;
}

VirtualQAccessibleTextSelectionEvent* QAccessibleTextSelectionEvent_new_iface_start_end(const QAccessibleTextSelectionEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int start, int end) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextSelectionEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextSelectionEvent(vtbl, iface, static_cast<int>(start), static_cast<int>(end)) : nullptr;
}

void QAccessibleTextSelectionEvent_virtbase(QAccessibleTextSelectionEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent) {
	*outptr_QAccessibleTextCursorEvent = static_cast<QAccessibleTextCursorEvent*>(src);
}

void QAccessibleTextSelectionEvent_setSelection(QAccessibleTextSelectionEvent* self, int start, int end) {
	self->setSelection(static_cast<int>(start), static_cast<int>(end));
}

int QAccessibleTextSelectionEvent_selectionStart(const QAccessibleTextSelectionEvent* self) {
	return self->selectionStart();
}

int QAccessibleTextSelectionEvent_selectionEnd(const QAccessibleTextSelectionEvent* self) {
	return self->selectionEnd();
}

void* QAccessibleTextSelectionEvent_vdata(VirtualQAccessibleTextSelectionEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextSelectionEvent>()); }
VirtualQAccessibleTextSelectionEvent* vdata_QAccessibleTextSelectionEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextSelectionEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextSelectionEvent>()); }

QAccessibleInterface* QAccessibleTextSelectionEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextSelectionEvent* self) {

	return self->QAccessibleTextSelectionEvent::accessibleInterface();
}

void QAccessibleTextSelectionEvent_delete(QAccessibleTextSelectionEvent* self) {
	delete self;
}

class VirtualQAccessibleTextInsertEvent final : public QAccessibleTextInsertEvent {
	const QAccessibleTextInsertEvent_VTable* vtbl;
public:
	friend void* QAccessibleTextInsertEvent_vdata(VirtualQAccessibleTextInsertEvent* self);
	friend VirtualQAccessibleTextInsertEvent* vdata_QAccessibleTextInsertEvent(void* vdata);

	VirtualQAccessibleTextInsertEvent(const QAccessibleTextInsertEvent_VTable* vtbl, QObject* obj, int position, const QString& text): QAccessibleTextInsertEvent(obj, position, text), vtbl(vtbl) {}
	VirtualQAccessibleTextInsertEvent(const QAccessibleTextInsertEvent_VTable* vtbl, QAccessibleInterface* iface, int position, const QString& text): QAccessibleTextInsertEvent(iface, position, text), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextInsertEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTextInsertEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTextInsertEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextInsertEvent* self);

};

VirtualQAccessibleTextInsertEvent* QAccessibleTextInsertEvent_new_obj_position_text(const QAccessibleTextInsertEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextInsertEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextInsertEvent(vtbl, obj, static_cast<int>(position), text_QString) : nullptr;
}

VirtualQAccessibleTextInsertEvent* QAccessibleTextInsertEvent_new_iface_position_text(const QAccessibleTextInsertEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextInsertEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextInsertEvent(vtbl, iface, static_cast<int>(position), text_QString) : nullptr;
}

void QAccessibleTextInsertEvent_virtbase(QAccessibleTextInsertEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent) {
	*outptr_QAccessibleTextCursorEvent = static_cast<QAccessibleTextCursorEvent*>(src);
}

struct seaqt_string QAccessibleTextInsertEvent_textInserted(const QAccessibleTextInsertEvent* self) {
	QString _ret = self->textInserted();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleTextInsertEvent_changePosition(const QAccessibleTextInsertEvent* self) {
	return self->changePosition();
}

void* QAccessibleTextInsertEvent_vdata(VirtualQAccessibleTextInsertEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextInsertEvent>()); }
VirtualQAccessibleTextInsertEvent* vdata_QAccessibleTextInsertEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextInsertEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextInsertEvent>()); }

QAccessibleInterface* QAccessibleTextInsertEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextInsertEvent* self) {

	return self->QAccessibleTextInsertEvent::accessibleInterface();
}

void QAccessibleTextInsertEvent_delete(QAccessibleTextInsertEvent* self) {
	delete self;
}

class VirtualQAccessibleTextRemoveEvent final : public QAccessibleTextRemoveEvent {
	const QAccessibleTextRemoveEvent_VTable* vtbl;
public:
	friend void* QAccessibleTextRemoveEvent_vdata(VirtualQAccessibleTextRemoveEvent* self);
	friend VirtualQAccessibleTextRemoveEvent* vdata_QAccessibleTextRemoveEvent(void* vdata);

	VirtualQAccessibleTextRemoveEvent(const QAccessibleTextRemoveEvent_VTable* vtbl, QObject* obj, int position, const QString& text): QAccessibleTextRemoveEvent(obj, position, text), vtbl(vtbl) {}
	VirtualQAccessibleTextRemoveEvent(const QAccessibleTextRemoveEvent_VTable* vtbl, QAccessibleInterface* iface, int position, const QString& text): QAccessibleTextRemoveEvent(iface, position, text), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextRemoveEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTextRemoveEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTextRemoveEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextRemoveEvent* self);

};

VirtualQAccessibleTextRemoveEvent* QAccessibleTextRemoveEvent_new_obj_position_text(const QAccessibleTextRemoveEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextRemoveEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextRemoveEvent(vtbl, obj, static_cast<int>(position), text_QString) : nullptr;
}

VirtualQAccessibleTextRemoveEvent* QAccessibleTextRemoveEvent_new_iface_position_text(const QAccessibleTextRemoveEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextRemoveEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextRemoveEvent(vtbl, iface, static_cast<int>(position), text_QString) : nullptr;
}

void QAccessibleTextRemoveEvent_virtbase(QAccessibleTextRemoveEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent) {
	*outptr_QAccessibleTextCursorEvent = static_cast<QAccessibleTextCursorEvent*>(src);
}

struct seaqt_string QAccessibleTextRemoveEvent_textRemoved(const QAccessibleTextRemoveEvent* self) {
	QString _ret = self->textRemoved();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleTextRemoveEvent_changePosition(const QAccessibleTextRemoveEvent* self) {
	return self->changePosition();
}

void* QAccessibleTextRemoveEvent_vdata(VirtualQAccessibleTextRemoveEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextRemoveEvent>()); }
VirtualQAccessibleTextRemoveEvent* vdata_QAccessibleTextRemoveEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextRemoveEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextRemoveEvent>()); }

QAccessibleInterface* QAccessibleTextRemoveEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextRemoveEvent* self) {

	return self->QAccessibleTextRemoveEvent::accessibleInterface();
}

void QAccessibleTextRemoveEvent_delete(QAccessibleTextRemoveEvent* self) {
	delete self;
}

class VirtualQAccessibleTextUpdateEvent final : public QAccessibleTextUpdateEvent {
	const QAccessibleTextUpdateEvent_VTable* vtbl;
public:
	friend void* QAccessibleTextUpdateEvent_vdata(VirtualQAccessibleTextUpdateEvent* self);
	friend VirtualQAccessibleTextUpdateEvent* vdata_QAccessibleTextUpdateEvent(void* vdata);

	VirtualQAccessibleTextUpdateEvent(const QAccessibleTextUpdateEvent_VTable* vtbl, QObject* obj, int position, const QString& oldText, const QString& text): QAccessibleTextUpdateEvent(obj, position, oldText, text), vtbl(vtbl) {}
	VirtualQAccessibleTextUpdateEvent(const QAccessibleTextUpdateEvent_VTable* vtbl, QAccessibleInterface* iface, int position, const QString& oldText, const QString& text): QAccessibleTextUpdateEvent(iface, position, oldText, text), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTextUpdateEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTextUpdateEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTextUpdateEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextUpdateEvent* self);

};

VirtualQAccessibleTextUpdateEvent* QAccessibleTextUpdateEvent_new_obj_position_oldText_text(const QAccessibleTextUpdateEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string oldText, struct seaqt_string text) {
	QString oldText_QString = QString::fromUtf8(oldText.data, oldText.len);
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextUpdateEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextUpdateEvent(vtbl, obj, static_cast<int>(position), oldText_QString, text_QString) : nullptr;
}

VirtualQAccessibleTextUpdateEvent* QAccessibleTextUpdateEvent_new_iface_position_oldText_text(const QAccessibleTextUpdateEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string oldText, struct seaqt_string text) {
	QString oldText_QString = QString::fromUtf8(oldText.data, oldText.len);
	QString text_QString = QString::fromUtf8(text.data, text.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTextUpdateEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTextUpdateEvent(vtbl, iface, static_cast<int>(position), oldText_QString, text_QString) : nullptr;
}

void QAccessibleTextUpdateEvent_virtbase(QAccessibleTextUpdateEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent) {
	*outptr_QAccessibleTextCursorEvent = static_cast<QAccessibleTextCursorEvent*>(src);
}

struct seaqt_string QAccessibleTextUpdateEvent_textRemoved(const QAccessibleTextUpdateEvent* self) {
	QString _ret = self->textRemoved();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QAccessibleTextUpdateEvent_textInserted(const QAccessibleTextUpdateEvent* self) {
	QString _ret = self->textInserted();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleTextUpdateEvent_changePosition(const QAccessibleTextUpdateEvent* self) {
	return self->changePosition();
}

void* QAccessibleTextUpdateEvent_vdata(VirtualQAccessibleTextUpdateEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTextUpdateEvent>()); }
VirtualQAccessibleTextUpdateEvent* vdata_QAccessibleTextUpdateEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTextUpdateEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTextUpdateEvent>()); }

QAccessibleInterface* QAccessibleTextUpdateEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextUpdateEvent* self) {

	return self->QAccessibleTextUpdateEvent::accessibleInterface();
}

void QAccessibleTextUpdateEvent_delete(QAccessibleTextUpdateEvent* self) {
	delete self;
}

class VirtualQAccessibleValueChangeEvent final : public QAccessibleValueChangeEvent {
	const QAccessibleValueChangeEvent_VTable* vtbl;
public:
	friend void* QAccessibleValueChangeEvent_vdata(VirtualQAccessibleValueChangeEvent* self);
	friend VirtualQAccessibleValueChangeEvent* vdata_QAccessibleValueChangeEvent(void* vdata);

	VirtualQAccessibleValueChangeEvent(const QAccessibleValueChangeEvent_VTable* vtbl, QObject* obj, const QVariant& val): QAccessibleValueChangeEvent(obj, val), vtbl(vtbl) {}
	VirtualQAccessibleValueChangeEvent(const QAccessibleValueChangeEvent_VTable* vtbl, QAccessibleInterface* iface, const QVariant& val): QAccessibleValueChangeEvent(iface, val), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleValueChangeEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleValueChangeEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleValueChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleValueChangeEvent* self);

};

VirtualQAccessibleValueChangeEvent* QAccessibleValueChangeEvent_new_obj_val(const QAccessibleValueChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, QVariant* val) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleValueChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleValueChangeEvent(vtbl, obj, *val) : nullptr;
}

VirtualQAccessibleValueChangeEvent* QAccessibleValueChangeEvent_new_iface_val(const QAccessibleValueChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, QVariant* val) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleValueChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleValueChangeEvent(vtbl, iface, *val) : nullptr;
}

void QAccessibleValueChangeEvent_virtbase(QAccessibleValueChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent) {
	*outptr_QAccessibleEvent = static_cast<QAccessibleEvent*>(src);
}

void QAccessibleValueChangeEvent_setValue(QAccessibleValueChangeEvent* self, QVariant* val) {
	self->setValue(*val);
}

QVariant* QAccessibleValueChangeEvent_value(const QAccessibleValueChangeEvent* self) {
	return new QVariant(self->value());
}

void* QAccessibleValueChangeEvent_vdata(VirtualQAccessibleValueChangeEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleValueChangeEvent>()); }
VirtualQAccessibleValueChangeEvent* vdata_QAccessibleValueChangeEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleValueChangeEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleValueChangeEvent>()); }

QAccessibleInterface* QAccessibleValueChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleValueChangeEvent* self) {

	return self->QAccessibleValueChangeEvent::accessibleInterface();
}

void QAccessibleValueChangeEvent_delete(QAccessibleValueChangeEvent* self) {
	delete self;
}

class VirtualQAccessibleTableModelChangeEvent final : public QAccessibleTableModelChangeEvent {
	const QAccessibleTableModelChangeEvent_VTable* vtbl;
public:
	friend void* QAccessibleTableModelChangeEvent_vdata(VirtualQAccessibleTableModelChangeEvent* self);
	friend VirtualQAccessibleTableModelChangeEvent* vdata_QAccessibleTableModelChangeEvent(void* vdata);

	VirtualQAccessibleTableModelChangeEvent(const QAccessibleTableModelChangeEvent_VTable* vtbl, QObject* obj, QAccessibleTableModelChangeEvent::ModelChangeType changeType): QAccessibleTableModelChangeEvent(obj, changeType), vtbl(vtbl) {}
	VirtualQAccessibleTableModelChangeEvent(const QAccessibleTableModelChangeEvent_VTable* vtbl, QAccessibleInterface* iface, QAccessibleTableModelChangeEvent::ModelChangeType changeType): QAccessibleTableModelChangeEvent(iface, changeType), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleTableModelChangeEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleTableModelChangeEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleTableModelChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTableModelChangeEvent* self);

};

VirtualQAccessibleTableModelChangeEvent* QAccessibleTableModelChangeEvent_new_obj_changeType(const QAccessibleTableModelChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, int changeType) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTableModelChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTableModelChangeEvent(vtbl, obj, static_cast<QAccessibleTableModelChangeEvent::ModelChangeType>(changeType)) : nullptr;
}

VirtualQAccessibleTableModelChangeEvent* QAccessibleTableModelChangeEvent_new_iface_changeType(const QAccessibleTableModelChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int changeType) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleTableModelChangeEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleTableModelChangeEvent(vtbl, iface, static_cast<QAccessibleTableModelChangeEvent::ModelChangeType>(changeType)) : nullptr;
}

void QAccessibleTableModelChangeEvent_virtbase(QAccessibleTableModelChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent) {
	*outptr_QAccessibleEvent = static_cast<QAccessibleEvent*>(src);
}

void QAccessibleTableModelChangeEvent_setModelChangeType(QAccessibleTableModelChangeEvent* self, int changeType) {
	self->setModelChangeType(static_cast<QAccessibleTableModelChangeEvent::ModelChangeType>(changeType));
}

int QAccessibleTableModelChangeEvent_modelChangeType(const QAccessibleTableModelChangeEvent* self) {
	QAccessibleTableModelChangeEvent::ModelChangeType _ret = self->modelChangeType();
	return static_cast<int>(_ret);
}

void QAccessibleTableModelChangeEvent_setFirstRow(QAccessibleTableModelChangeEvent* self, int row) {
	self->setFirstRow(static_cast<int>(row));
}

void QAccessibleTableModelChangeEvent_setFirstColumn(QAccessibleTableModelChangeEvent* self, int col) {
	self->setFirstColumn(static_cast<int>(col));
}

void QAccessibleTableModelChangeEvent_setLastRow(QAccessibleTableModelChangeEvent* self, int row) {
	self->setLastRow(static_cast<int>(row));
}

void QAccessibleTableModelChangeEvent_setLastColumn(QAccessibleTableModelChangeEvent* self, int col) {
	self->setLastColumn(static_cast<int>(col));
}

int QAccessibleTableModelChangeEvent_firstRow(const QAccessibleTableModelChangeEvent* self) {
	return self->firstRow();
}

int QAccessibleTableModelChangeEvent_firstColumn(const QAccessibleTableModelChangeEvent* self) {
	return self->firstColumn();
}

int QAccessibleTableModelChangeEvent_lastRow(const QAccessibleTableModelChangeEvent* self) {
	return self->lastRow();
}

int QAccessibleTableModelChangeEvent_lastColumn(const QAccessibleTableModelChangeEvent* self) {
	return self->lastColumn();
}

void* QAccessibleTableModelChangeEvent_vdata(VirtualQAccessibleTableModelChangeEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleTableModelChangeEvent>()); }
VirtualQAccessibleTableModelChangeEvent* vdata_QAccessibleTableModelChangeEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleTableModelChangeEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleTableModelChangeEvent>()); }

QAccessibleInterface* QAccessibleTableModelChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTableModelChangeEvent* self) {

	return self->QAccessibleTableModelChangeEvent::accessibleInterface();
}

void QAccessibleTableModelChangeEvent_delete(QAccessibleTableModelChangeEvent* self) {
	delete self;
}

class VirtualQAccessibleAnnouncementEvent final : public QAccessibleAnnouncementEvent {
	const QAccessibleAnnouncementEvent_VTable* vtbl;
public:
	friend void* QAccessibleAnnouncementEvent_vdata(VirtualQAccessibleAnnouncementEvent* self);
	friend VirtualQAccessibleAnnouncementEvent* vdata_QAccessibleAnnouncementEvent(void* vdata);

	VirtualQAccessibleAnnouncementEvent(const QAccessibleAnnouncementEvent_VTable* vtbl, QObject* object, const QString& message): QAccessibleAnnouncementEvent(object, message), vtbl(vtbl) {}
	VirtualQAccessibleAnnouncementEvent(const QAccessibleAnnouncementEvent_VTable* vtbl, QAccessibleInterface* iface, const QString& message): QAccessibleAnnouncementEvent(iface, message), vtbl(vtbl) {}

	virtual ~VirtualQAccessibleAnnouncementEvent() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual QAccessibleInterface* accessibleInterface() const override {
		if (vtbl->accessibleInterface == 0) {
			return QAccessibleAnnouncementEvent::accessibleInterface();
		}

		QAccessibleInterface* callback_return_value = vtbl->accessibleInterface(this);
		return callback_return_value;
	}

	friend QAccessibleInterface* QAccessibleAnnouncementEvent_virtualbase_accessibleInterface(const VirtualQAccessibleAnnouncementEvent* self);

};

VirtualQAccessibleAnnouncementEvent* QAccessibleAnnouncementEvent_new_object_message(const QAccessibleAnnouncementEvent_VTable* vtbl, size_t vdata, QObject* object, struct seaqt_string message) {
	QString message_QString = QString::fromUtf8(message.data, message.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleAnnouncementEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleAnnouncementEvent(vtbl, object, message_QString) : nullptr;
}

VirtualQAccessibleAnnouncementEvent* QAccessibleAnnouncementEvent_new_iface_message(const QAccessibleAnnouncementEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, struct seaqt_string message) {
	QString message_QString = QString::fromUtf8(message.data, message.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQAccessibleAnnouncementEvent>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQAccessibleAnnouncementEvent(vtbl, iface, message_QString) : nullptr;
}

void QAccessibleAnnouncementEvent_virtbase(QAccessibleAnnouncementEvent* src, QAccessibleEvent** outptr_QAccessibleEvent) {
	*outptr_QAccessibleEvent = static_cast<QAccessibleEvent*>(src);
}

struct seaqt_string QAccessibleAnnouncementEvent_message(const QAccessibleAnnouncementEvent* self) {
	QString _ret = self->message();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QAccessibleAnnouncementEvent_politeness(const QAccessibleAnnouncementEvent* self) {
	QAccessible::AnnouncementPoliteness _ret = self->politeness();
	return static_cast<int>(_ret);
}

void QAccessibleAnnouncementEvent_setPoliteness(QAccessibleAnnouncementEvent* self, int politeness) {
	self->setPoliteness(static_cast<QAccessible::AnnouncementPoliteness>(politeness));
}

void* QAccessibleAnnouncementEvent_vdata(VirtualQAccessibleAnnouncementEvent* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQAccessibleAnnouncementEvent>()); }
VirtualQAccessibleAnnouncementEvent* vdata_QAccessibleAnnouncementEvent(void* vdata) { return reinterpret_cast<VirtualQAccessibleAnnouncementEvent*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQAccessibleAnnouncementEvent>()); }

QAccessibleInterface* QAccessibleAnnouncementEvent_virtualbase_accessibleInterface(const VirtualQAccessibleAnnouncementEvent* self) {

	return self->QAccessibleAnnouncementEvent::accessibleInterface();
}

void QAccessibleAnnouncementEvent_delete(QAccessibleAnnouncementEvent* self) {
	delete self;
}

