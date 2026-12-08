#pragma once
#ifndef SEAQT_QTGUI_GEN_QACCESSIBLE_H
#define SEAQT_QTGUI_GEN_QACCESSIBLE_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QAccessible__State)
typedef QAccessible::State QAccessible__State;
#else
class QAccessible__State;
#endif
class QAccessibleActionInterface;
class QAccessibleAnnouncementEvent;
class QAccessibleAttributesInterface;
class QAccessibleEditableTextInterface;
class QAccessibleEvent;
class QAccessibleHyperlinkInterface;
class QAccessibleImageInterface;
class QAccessibleInterface;
class QAccessibleSelectionInterface;
class QAccessibleStateChangeEvent;
class QAccessibleTableCellInterface;
class QAccessibleTableInterface;
class QAccessibleTableModelChangeEvent;
class QAccessibleTextCursorEvent;
class QAccessibleTextInsertEvent;
class QAccessibleTextInterface;
class QAccessibleTextRemoveEvent;
class QAccessibleTextSelectionEvent;
class QAccessibleTextUpdateEvent;
class QAccessibleValueChangeEvent;
class QAccessibleValueInterface;
class QAccessibleViewportInterface;
class QColor;
class QObject;
class QPoint;
class QPointF;
class QRect;
class QSize;
class QSizeF;
class QVariant;
class QWindow;
#else
typedef struct QAccessible__State QAccessible__State;
typedef struct QAccessibleActionInterface QAccessibleActionInterface;
typedef struct QAccessibleAnnouncementEvent QAccessibleAnnouncementEvent;
typedef struct QAccessibleAttributesInterface QAccessibleAttributesInterface;
typedef struct QAccessibleEditableTextInterface QAccessibleEditableTextInterface;
typedef struct QAccessibleEvent QAccessibleEvent;
typedef struct QAccessibleHyperlinkInterface QAccessibleHyperlinkInterface;
typedef struct QAccessibleImageInterface QAccessibleImageInterface;
typedef struct QAccessibleInterface QAccessibleInterface;
typedef struct QAccessibleSelectionInterface QAccessibleSelectionInterface;
typedef struct QAccessibleStateChangeEvent QAccessibleStateChangeEvent;
typedef struct QAccessibleTableCellInterface QAccessibleTableCellInterface;
typedef struct QAccessibleTableInterface QAccessibleTableInterface;
typedef struct QAccessibleTableModelChangeEvent QAccessibleTableModelChangeEvent;
typedef struct QAccessibleTextCursorEvent QAccessibleTextCursorEvent;
typedef struct QAccessibleTextInsertEvent QAccessibleTextInsertEvent;
typedef struct QAccessibleTextInterface QAccessibleTextInterface;
typedef struct QAccessibleTextRemoveEvent QAccessibleTextRemoveEvent;
typedef struct QAccessibleTextSelectionEvent QAccessibleTextSelectionEvent;
typedef struct QAccessibleTextUpdateEvent QAccessibleTextUpdateEvent;
typedef struct QAccessibleValueChangeEvent QAccessibleValueChangeEvent;
typedef struct QAccessibleValueInterface QAccessibleValueInterface;
typedef struct QAccessibleViewportInterface QAccessibleViewportInterface;
typedef struct QColor QColor;
typedef struct QObject QObject;
typedef struct QPoint QPoint;
typedef struct QPointF QPointF;
typedef struct QRect QRect;
typedef struct QSize QSize;
typedef struct QSizeF QSizeF;
typedef struct QVariant QVariant;
typedef struct QWindow QWindow;
#endif

bool QAccessibleInterface_isValid(const QAccessibleInterface* self);
QObject* QAccessibleInterface_object(const QAccessibleInterface* self);
QWindow* QAccessibleInterface_window(const QAccessibleInterface* self);
QAccessibleInterface* QAccessibleInterface_focusChild(const QAccessibleInterface* self);
QAccessibleInterface* QAccessibleInterface_childAt(const QAccessibleInterface* self, int x, int y);
QAccessibleInterface* QAccessibleInterface_parent(const QAccessibleInterface* self);
QAccessibleInterface* QAccessibleInterface_child(const QAccessibleInterface* self, int index);
int QAccessibleInterface_childCount(const QAccessibleInterface* self);
int QAccessibleInterface_indexOfChild(const QAccessibleInterface* self, QAccessibleInterface* param1);
struct seaqt_string QAccessibleInterface_text(const QAccessibleInterface* self, int t);
void QAccessibleInterface_setText(QAccessibleInterface* self, int t, struct seaqt_string text);
QRect* QAccessibleInterface_rect(const QAccessibleInterface* self);
int QAccessibleInterface_role(const QAccessibleInterface* self);
QAccessible__State* QAccessibleInterface_state(const QAccessibleInterface* self);
QColor* QAccessibleInterface_foregroundColor(const QAccessibleInterface* self);
QColor* QAccessibleInterface_backgroundColor(const QAccessibleInterface* self);
QAccessibleTextInterface* QAccessibleInterface_textInterface(QAccessibleInterface* self);
QAccessibleEditableTextInterface* QAccessibleInterface_editableTextInterface(QAccessibleInterface* self);
QAccessibleValueInterface* QAccessibleInterface_valueInterface(QAccessibleInterface* self);
QAccessibleActionInterface* QAccessibleInterface_actionInterface(QAccessibleInterface* self);
QAccessibleImageInterface* QAccessibleInterface_imageInterface(QAccessibleInterface* self);
QAccessibleTableInterface* QAccessibleInterface_tableInterface(QAccessibleInterface* self);
QAccessibleTableCellInterface* QAccessibleInterface_tableCellInterface(QAccessibleInterface* self);
QAccessibleHyperlinkInterface* QAccessibleInterface_hyperlinkInterface(QAccessibleInterface* self);
QAccessibleSelectionInterface* QAccessibleInterface_selectionInterface(QAccessibleInterface* self);
QAccessibleAttributesInterface* QAccessibleInterface_attributesInterface(QAccessibleInterface* self);
QAccessibleViewportInterface* QAccessibleInterface_viewportInterface(QAccessibleInterface* self);
void QAccessibleInterface_virtual_hook(QAccessibleInterface* self, int id, void* data);
void* QAccessibleInterface_interface_cast(QAccessibleInterface* self, int param1);


typedef struct VirtualQAccessibleTextInterface VirtualQAccessibleTextInterface;
typedef struct QAccessibleTextInterface_VTable{
	void (*destructor)(VirtualQAccessibleTextInterface* self);
	void (*selection)(const VirtualQAccessibleTextInterface* self, int selectionIndex, int* startOffset, int* endOffset);
	int (*selectionCount)(const VirtualQAccessibleTextInterface* self);
	void (*addSelection)(VirtualQAccessibleTextInterface* self, int startOffset, int endOffset);
	void (*removeSelection)(VirtualQAccessibleTextInterface* self, int selectionIndex);
	void (*setSelection)(VirtualQAccessibleTextInterface* self, int selectionIndex, int startOffset, int endOffset);
	int (*cursorPosition)(const VirtualQAccessibleTextInterface* self);
	void (*setCursorPosition)(VirtualQAccessibleTextInterface* self, int position);
	struct seaqt_string (*text)(const VirtualQAccessibleTextInterface* self, int startOffset, int endOffset);
	struct seaqt_string (*textBeforeOffset)(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
	struct seaqt_string (*textAfterOffset)(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
	struct seaqt_string (*textAtOffset)(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
	int (*characterCount)(const VirtualQAccessibleTextInterface* self);
	QRect* (*characterRect)(const VirtualQAccessibleTextInterface* self, int offset);
	int (*offsetAtPoint)(const VirtualQAccessibleTextInterface* self, QPoint* point);
	void (*scrollToSubstring)(VirtualQAccessibleTextInterface* self, int startIndex, int endIndex);
	struct seaqt_string (*attributes)(const VirtualQAccessibleTextInterface* self, int offset, int* startOffset, int* endOffset);
}QAccessibleTextInterface_VTable;

void* QAccessibleTextInterface_vdata(VirtualQAccessibleTextInterface* self);
VirtualQAccessibleTextInterface* vdata_QAccessibleTextInterface(void* vdata);

VirtualQAccessibleTextInterface* QAccessibleTextInterface_new(const QAccessibleTextInterface_VTable* vtbl, size_t vdata);

void QAccessibleTextInterface_selection(const QAccessibleTextInterface* self, int selectionIndex, int* startOffset, int* endOffset);
int QAccessibleTextInterface_selectionCount(const QAccessibleTextInterface* self);
void QAccessibleTextInterface_addSelection(QAccessibleTextInterface* self, int startOffset, int endOffset);
void QAccessibleTextInterface_removeSelection(QAccessibleTextInterface* self, int selectionIndex);
void QAccessibleTextInterface_setSelection(QAccessibleTextInterface* self, int selectionIndex, int startOffset, int endOffset);
int QAccessibleTextInterface_cursorPosition(const QAccessibleTextInterface* self);
void QAccessibleTextInterface_setCursorPosition(QAccessibleTextInterface* self, int position);
struct seaqt_string QAccessibleTextInterface_text(const QAccessibleTextInterface* self, int startOffset, int endOffset);
struct seaqt_string QAccessibleTextInterface_textBeforeOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
struct seaqt_string QAccessibleTextInterface_textAfterOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
struct seaqt_string QAccessibleTextInterface_textAtOffset(const QAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
int QAccessibleTextInterface_characterCount(const QAccessibleTextInterface* self);
QRect* QAccessibleTextInterface_characterRect(const QAccessibleTextInterface* self, int offset);
int QAccessibleTextInterface_offsetAtPoint(const QAccessibleTextInterface* self, QPoint* point);
void QAccessibleTextInterface_scrollToSubstring(QAccessibleTextInterface* self, int startIndex, int endIndex);
struct seaqt_string QAccessibleTextInterface_attributes(const QAccessibleTextInterface* self, int offset, int* startOffset, int* endOffset);

void QAccessibleTextInterface_virtualbase_selection(const VirtualQAccessibleTextInterface* self, int selectionIndex, int* startOffset, int* endOffset);
int QAccessibleTextInterface_virtualbase_selectionCount(const VirtualQAccessibleTextInterface* self);
void QAccessibleTextInterface_virtualbase_addSelection(VirtualQAccessibleTextInterface* self, int startOffset, int endOffset);
void QAccessibleTextInterface_virtualbase_removeSelection(VirtualQAccessibleTextInterface* self, int selectionIndex);
void QAccessibleTextInterface_virtualbase_setSelection(VirtualQAccessibleTextInterface* self, int selectionIndex, int startOffset, int endOffset);
int QAccessibleTextInterface_virtualbase_cursorPosition(const VirtualQAccessibleTextInterface* self);
void QAccessibleTextInterface_virtualbase_setCursorPosition(VirtualQAccessibleTextInterface* self, int position);
struct seaqt_string QAccessibleTextInterface_virtualbase_text(const VirtualQAccessibleTextInterface* self, int startOffset, int endOffset);
struct seaqt_string QAccessibleTextInterface_virtualbase_textBeforeOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
struct seaqt_string QAccessibleTextInterface_virtualbase_textAfterOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
struct seaqt_string QAccessibleTextInterface_virtualbase_textAtOffset(const VirtualQAccessibleTextInterface* self, int offset, int boundaryType, int* startOffset, int* endOffset);
int QAccessibleTextInterface_virtualbase_characterCount(const VirtualQAccessibleTextInterface* self);
QRect* QAccessibleTextInterface_virtualbase_characterRect(const VirtualQAccessibleTextInterface* self, int offset);
int QAccessibleTextInterface_virtualbase_offsetAtPoint(const VirtualQAccessibleTextInterface* self, QPoint* point);
void QAccessibleTextInterface_virtualbase_scrollToSubstring(VirtualQAccessibleTextInterface* self, int startIndex, int endIndex);
struct seaqt_string QAccessibleTextInterface_virtualbase_attributes(const VirtualQAccessibleTextInterface* self, int offset, int* startOffset, int* endOffset);

void QAccessibleTextInterface_delete(QAccessibleTextInterface* self);

typedef struct VirtualQAccessibleEditableTextInterface VirtualQAccessibleEditableTextInterface;
typedef struct QAccessibleEditableTextInterface_VTable{
	void (*destructor)(VirtualQAccessibleEditableTextInterface* self);
	void (*deleteText)(VirtualQAccessibleEditableTextInterface* self, int startOffset, int endOffset);
	void (*insertText)(VirtualQAccessibleEditableTextInterface* self, int offset, struct seaqt_string text);
	void (*replaceText)(VirtualQAccessibleEditableTextInterface* self, int startOffset, int endOffset, struct seaqt_string text);
}QAccessibleEditableTextInterface_VTable;

void* QAccessibleEditableTextInterface_vdata(VirtualQAccessibleEditableTextInterface* self);
VirtualQAccessibleEditableTextInterface* vdata_QAccessibleEditableTextInterface(void* vdata);

VirtualQAccessibleEditableTextInterface* QAccessibleEditableTextInterface_new(const QAccessibleEditableTextInterface_VTable* vtbl, size_t vdata);

void QAccessibleEditableTextInterface_deleteText(QAccessibleEditableTextInterface* self, int startOffset, int endOffset);
void QAccessibleEditableTextInterface_insertText(QAccessibleEditableTextInterface* self, int offset, struct seaqt_string text);
void QAccessibleEditableTextInterface_replaceText(QAccessibleEditableTextInterface* self, int startOffset, int endOffset, struct seaqt_string text);

void QAccessibleEditableTextInterface_virtualbase_deleteText(VirtualQAccessibleEditableTextInterface* self, int startOffset, int endOffset);
void QAccessibleEditableTextInterface_virtualbase_insertText(VirtualQAccessibleEditableTextInterface* self, int offset, struct seaqt_string text);
void QAccessibleEditableTextInterface_virtualbase_replaceText(VirtualQAccessibleEditableTextInterface* self, int startOffset, int endOffset, struct seaqt_string text);

void QAccessibleEditableTextInterface_delete(QAccessibleEditableTextInterface* self);

typedef struct VirtualQAccessibleValueInterface VirtualQAccessibleValueInterface;
typedef struct QAccessibleValueInterface_VTable{
	void (*destructor)(VirtualQAccessibleValueInterface* self);
	QVariant* (*currentValue)(const VirtualQAccessibleValueInterface* self);
	void (*setCurrentValue)(VirtualQAccessibleValueInterface* self, QVariant* value);
	QVariant* (*maximumValue)(const VirtualQAccessibleValueInterface* self);
	QVariant* (*minimumValue)(const VirtualQAccessibleValueInterface* self);
	QVariant* (*minimumStepSize)(const VirtualQAccessibleValueInterface* self);
}QAccessibleValueInterface_VTable;

void* QAccessibleValueInterface_vdata(VirtualQAccessibleValueInterface* self);
VirtualQAccessibleValueInterface* vdata_QAccessibleValueInterface(void* vdata);

VirtualQAccessibleValueInterface* QAccessibleValueInterface_new(const QAccessibleValueInterface_VTable* vtbl, size_t vdata);

QVariant* QAccessibleValueInterface_currentValue(const QAccessibleValueInterface* self);
void QAccessibleValueInterface_setCurrentValue(QAccessibleValueInterface* self, QVariant* value);
QVariant* QAccessibleValueInterface_maximumValue(const QAccessibleValueInterface* self);
QVariant* QAccessibleValueInterface_minimumValue(const QAccessibleValueInterface* self);
QVariant* QAccessibleValueInterface_minimumStepSize(const QAccessibleValueInterface* self);

QVariant* QAccessibleValueInterface_virtualbase_currentValue(const VirtualQAccessibleValueInterface* self);
void QAccessibleValueInterface_virtualbase_setCurrentValue(VirtualQAccessibleValueInterface* self, QVariant* value);
QVariant* QAccessibleValueInterface_virtualbase_maximumValue(const VirtualQAccessibleValueInterface* self);
QVariant* QAccessibleValueInterface_virtualbase_minimumValue(const VirtualQAccessibleValueInterface* self);
QVariant* QAccessibleValueInterface_virtualbase_minimumStepSize(const VirtualQAccessibleValueInterface* self);

void QAccessibleValueInterface_delete(QAccessibleValueInterface* self);

typedef struct VirtualQAccessibleTableCellInterface VirtualQAccessibleTableCellInterface;
typedef struct QAccessibleTableCellInterface_VTable{
	void (*destructor)(VirtualQAccessibleTableCellInterface* self);
	bool (*isSelected)(const VirtualQAccessibleTableCellInterface* self);
	struct seaqt_array /* of QAccessibleInterface* */  (*columnHeaderCells)(const VirtualQAccessibleTableCellInterface* self);
	struct seaqt_array /* of QAccessibleInterface* */  (*rowHeaderCells)(const VirtualQAccessibleTableCellInterface* self);
	int (*columnIndex)(const VirtualQAccessibleTableCellInterface* self);
	int (*rowIndex)(const VirtualQAccessibleTableCellInterface* self);
	int (*columnExtent)(const VirtualQAccessibleTableCellInterface* self);
	int (*rowExtent)(const VirtualQAccessibleTableCellInterface* self);
	QAccessibleInterface* (*table)(const VirtualQAccessibleTableCellInterface* self);
}QAccessibleTableCellInterface_VTable;

void* QAccessibleTableCellInterface_vdata(VirtualQAccessibleTableCellInterface* self);
VirtualQAccessibleTableCellInterface* vdata_QAccessibleTableCellInterface(void* vdata);

VirtualQAccessibleTableCellInterface* QAccessibleTableCellInterface_new(const QAccessibleTableCellInterface_VTable* vtbl, size_t vdata);

bool QAccessibleTableCellInterface_isSelected(const QAccessibleTableCellInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_columnHeaderCells(const QAccessibleTableCellInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_rowHeaderCells(const QAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_columnIndex(const QAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_rowIndex(const QAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_columnExtent(const QAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_rowExtent(const QAccessibleTableCellInterface* self);
QAccessibleInterface* QAccessibleTableCellInterface_table(const QAccessibleTableCellInterface* self);

bool QAccessibleTableCellInterface_virtualbase_isSelected(const VirtualQAccessibleTableCellInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_virtualbase_columnHeaderCells(const VirtualQAccessibleTableCellInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableCellInterface_virtualbase_rowHeaderCells(const VirtualQAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_virtualbase_columnIndex(const VirtualQAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_virtualbase_rowIndex(const VirtualQAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_virtualbase_columnExtent(const VirtualQAccessibleTableCellInterface* self);
int QAccessibleTableCellInterface_virtualbase_rowExtent(const VirtualQAccessibleTableCellInterface* self);
QAccessibleInterface* QAccessibleTableCellInterface_virtualbase_table(const VirtualQAccessibleTableCellInterface* self);

void QAccessibleTableCellInterface_delete(QAccessibleTableCellInterface* self);

typedef struct VirtualQAccessibleTableInterface VirtualQAccessibleTableInterface;
typedef struct QAccessibleTableInterface_VTable{
	void (*destructor)(VirtualQAccessibleTableInterface* self);
	QAccessibleInterface* (*caption)(const VirtualQAccessibleTableInterface* self);
	QAccessibleInterface* (*summary)(const VirtualQAccessibleTableInterface* self);
	QAccessibleInterface* (*cellAt)(const VirtualQAccessibleTableInterface* self, int row, int column);
	int (*selectedCellCount)(const VirtualQAccessibleTableInterface* self);
	struct seaqt_array /* of QAccessibleInterface* */  (*selectedCells)(const VirtualQAccessibleTableInterface* self);
	struct seaqt_string (*columnDescription)(const VirtualQAccessibleTableInterface* self, int column);
	struct seaqt_string (*rowDescription)(const VirtualQAccessibleTableInterface* self, int row);
	int (*selectedColumnCount)(const VirtualQAccessibleTableInterface* self);
	int (*selectedRowCount)(const VirtualQAccessibleTableInterface* self);
	int (*columnCount)(const VirtualQAccessibleTableInterface* self);
	int (*rowCount)(const VirtualQAccessibleTableInterface* self);
	struct seaqt_array /* of int */  (*selectedColumns)(const VirtualQAccessibleTableInterface* self);
	struct seaqt_array /* of int */  (*selectedRows)(const VirtualQAccessibleTableInterface* self);
	bool (*isColumnSelected)(const VirtualQAccessibleTableInterface* self, int column);
	bool (*isRowSelected)(const VirtualQAccessibleTableInterface* self, int row);
	bool (*selectRow)(VirtualQAccessibleTableInterface* self, int row);
	bool (*selectColumn)(VirtualQAccessibleTableInterface* self, int column);
	bool (*unselectRow)(VirtualQAccessibleTableInterface* self, int row);
	bool (*unselectColumn)(VirtualQAccessibleTableInterface* self, int column);
	void (*modelChange)(VirtualQAccessibleTableInterface* self, QAccessibleTableModelChangeEvent* event);
}QAccessibleTableInterface_VTable;

void* QAccessibleTableInterface_vdata(VirtualQAccessibleTableInterface* self);
VirtualQAccessibleTableInterface* vdata_QAccessibleTableInterface(void* vdata);

VirtualQAccessibleTableInterface* QAccessibleTableInterface_new(const QAccessibleTableInterface_VTable* vtbl, size_t vdata);

QAccessibleInterface* QAccessibleTableInterface_caption(const QAccessibleTableInterface* self);
QAccessibleInterface* QAccessibleTableInterface_summary(const QAccessibleTableInterface* self);
QAccessibleInterface* QAccessibleTableInterface_cellAt(const QAccessibleTableInterface* self, int row, int column);
int QAccessibleTableInterface_selectedCellCount(const QAccessibleTableInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableInterface_selectedCells(const QAccessibleTableInterface* self);
struct seaqt_string QAccessibleTableInterface_columnDescription(const QAccessibleTableInterface* self, int column);
struct seaqt_string QAccessibleTableInterface_rowDescription(const QAccessibleTableInterface* self, int row);
int QAccessibleTableInterface_selectedColumnCount(const QAccessibleTableInterface* self);
int QAccessibleTableInterface_selectedRowCount(const QAccessibleTableInterface* self);
int QAccessibleTableInterface_columnCount(const QAccessibleTableInterface* self);
int QAccessibleTableInterface_rowCount(const QAccessibleTableInterface* self);
struct seaqt_array /* of int */  QAccessibleTableInterface_selectedColumns(const QAccessibleTableInterface* self);
struct seaqt_array /* of int */  QAccessibleTableInterface_selectedRows(const QAccessibleTableInterface* self);
bool QAccessibleTableInterface_isColumnSelected(const QAccessibleTableInterface* self, int column);
bool QAccessibleTableInterface_isRowSelected(const QAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_selectRow(QAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_selectColumn(QAccessibleTableInterface* self, int column);
bool QAccessibleTableInterface_unselectRow(QAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_unselectColumn(QAccessibleTableInterface* self, int column);
void QAccessibleTableInterface_modelChange(QAccessibleTableInterface* self, QAccessibleTableModelChangeEvent* event);

QAccessibleInterface* QAccessibleTableInterface_virtualbase_caption(const VirtualQAccessibleTableInterface* self);
QAccessibleInterface* QAccessibleTableInterface_virtualbase_summary(const VirtualQAccessibleTableInterface* self);
QAccessibleInterface* QAccessibleTableInterface_virtualbase_cellAt(const VirtualQAccessibleTableInterface* self, int row, int column);
int QAccessibleTableInterface_virtualbase_selectedCellCount(const VirtualQAccessibleTableInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleTableInterface_virtualbase_selectedCells(const VirtualQAccessibleTableInterface* self);
struct seaqt_string QAccessibleTableInterface_virtualbase_columnDescription(const VirtualQAccessibleTableInterface* self, int column);
struct seaqt_string QAccessibleTableInterface_virtualbase_rowDescription(const VirtualQAccessibleTableInterface* self, int row);
int QAccessibleTableInterface_virtualbase_selectedColumnCount(const VirtualQAccessibleTableInterface* self);
int QAccessibleTableInterface_virtualbase_selectedRowCount(const VirtualQAccessibleTableInterface* self);
int QAccessibleTableInterface_virtualbase_columnCount(const VirtualQAccessibleTableInterface* self);
int QAccessibleTableInterface_virtualbase_rowCount(const VirtualQAccessibleTableInterface* self);
struct seaqt_array /* of int */  QAccessibleTableInterface_virtualbase_selectedColumns(const VirtualQAccessibleTableInterface* self);
struct seaqt_array /* of int */  QAccessibleTableInterface_virtualbase_selectedRows(const VirtualQAccessibleTableInterface* self);
bool QAccessibleTableInterface_virtualbase_isColumnSelected(const VirtualQAccessibleTableInterface* self, int column);
bool QAccessibleTableInterface_virtualbase_isRowSelected(const VirtualQAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_virtualbase_selectRow(VirtualQAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_virtualbase_selectColumn(VirtualQAccessibleTableInterface* self, int column);
bool QAccessibleTableInterface_virtualbase_unselectRow(VirtualQAccessibleTableInterface* self, int row);
bool QAccessibleTableInterface_virtualbase_unselectColumn(VirtualQAccessibleTableInterface* self, int column);
void QAccessibleTableInterface_virtualbase_modelChange(VirtualQAccessibleTableInterface* self, QAccessibleTableModelChangeEvent* event);

void QAccessibleTableInterface_delete(QAccessibleTableInterface* self);

typedef struct VirtualQAccessibleActionInterface VirtualQAccessibleActionInterface;
typedef struct QAccessibleActionInterface_VTable{
	void (*destructor)(VirtualQAccessibleActionInterface* self);
	struct seaqt_array /* of struct seaqt_string */  (*actionNames)(const VirtualQAccessibleActionInterface* self);
	struct seaqt_string (*localizedActionName)(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);
	struct seaqt_string (*localizedActionDescription)(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);
	void (*doAction)(VirtualQAccessibleActionInterface* self, struct seaqt_string actionName);
	struct seaqt_array /* of struct seaqt_string */  (*keyBindingsForAction)(const VirtualQAccessibleActionInterface* self, struct seaqt_string actionName);
}QAccessibleActionInterface_VTable;

void* QAccessibleActionInterface_vdata(VirtualQAccessibleActionInterface* self);
VirtualQAccessibleActionInterface* vdata_QAccessibleActionInterface(void* vdata);

VirtualQAccessibleActionInterface* QAccessibleActionInterface_new(const QAccessibleActionInterface_VTable* vtbl, size_t vdata);

struct seaqt_string QAccessibleActionInterface_tr_sourceText(const char* sourceText);
struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_actionNames(const QAccessibleActionInterface* self);
struct seaqt_string QAccessibleActionInterface_localizedActionName(const QAccessibleActionInterface* self, struct seaqt_string name);
struct seaqt_string QAccessibleActionInterface_localizedActionDescription(const QAccessibleActionInterface* self, struct seaqt_string name);
void QAccessibleActionInterface_doAction(QAccessibleActionInterface* self, struct seaqt_string actionName);
struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_keyBindingsForAction(const QAccessibleActionInterface* self, struct seaqt_string actionName);
struct seaqt_string QAccessibleActionInterface_pressAction();
struct seaqt_string QAccessibleActionInterface_increaseAction();
struct seaqt_string QAccessibleActionInterface_decreaseAction();
struct seaqt_string QAccessibleActionInterface_showMenuAction();
struct seaqt_string QAccessibleActionInterface_setFocusAction();
struct seaqt_string QAccessibleActionInterface_showOnScreenAction();
struct seaqt_string QAccessibleActionInterface_toggleAction();
struct seaqt_string QAccessibleActionInterface_scrollLeftAction();
struct seaqt_string QAccessibleActionInterface_scrollRightAction();
struct seaqt_string QAccessibleActionInterface_scrollUpAction();
struct seaqt_string QAccessibleActionInterface_scrollDownAction();
struct seaqt_string QAccessibleActionInterface_nextPageAction();
struct seaqt_string QAccessibleActionInterface_previousPageAction();
struct seaqt_string QAccessibleActionInterface_tr_sourceText_disambiguation(const char* sourceText, const char* disambiguation);
struct seaqt_string QAccessibleActionInterface_tr_sourceText_disambiguation_n(const char* sourceText, const char* disambiguation, int n);

struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_virtualbase_actionNames(const VirtualQAccessibleActionInterface* self);
struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionName(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);
struct seaqt_string QAccessibleActionInterface_virtualbase_localizedActionDescription(const VirtualQAccessibleActionInterface* self, struct seaqt_string name);
void QAccessibleActionInterface_virtualbase_doAction(VirtualQAccessibleActionInterface* self, struct seaqt_string actionName);
struct seaqt_array /* of struct seaqt_string */  QAccessibleActionInterface_virtualbase_keyBindingsForAction(const VirtualQAccessibleActionInterface* self, struct seaqt_string actionName);

void QAccessibleActionInterface_delete(QAccessibleActionInterface* self);

typedef struct VirtualQAccessibleImageInterface VirtualQAccessibleImageInterface;
typedef struct QAccessibleImageInterface_VTable{
	void (*destructor)(VirtualQAccessibleImageInterface* self);
	struct seaqt_string (*imageDescription)(const VirtualQAccessibleImageInterface* self);
	QSize* (*imageSize)(const VirtualQAccessibleImageInterface* self);
	QPoint* (*imagePosition)(const VirtualQAccessibleImageInterface* self);
}QAccessibleImageInterface_VTable;

void* QAccessibleImageInterface_vdata(VirtualQAccessibleImageInterface* self);
VirtualQAccessibleImageInterface* vdata_QAccessibleImageInterface(void* vdata);

VirtualQAccessibleImageInterface* QAccessibleImageInterface_new(const QAccessibleImageInterface_VTable* vtbl, size_t vdata);

struct seaqt_string QAccessibleImageInterface_imageDescription(const QAccessibleImageInterface* self);
QSize* QAccessibleImageInterface_imageSize(const QAccessibleImageInterface* self);
QPoint* QAccessibleImageInterface_imagePosition(const QAccessibleImageInterface* self);

struct seaqt_string QAccessibleImageInterface_virtualbase_imageDescription(const VirtualQAccessibleImageInterface* self);
QSize* QAccessibleImageInterface_virtualbase_imageSize(const VirtualQAccessibleImageInterface* self);
QPoint* QAccessibleImageInterface_virtualbase_imagePosition(const VirtualQAccessibleImageInterface* self);

void QAccessibleImageInterface_delete(QAccessibleImageInterface* self);

typedef struct VirtualQAccessibleHyperlinkInterface VirtualQAccessibleHyperlinkInterface;
typedef struct QAccessibleHyperlinkInterface_VTable{
	void (*destructor)(VirtualQAccessibleHyperlinkInterface* self);
	struct seaqt_string (*anchor)(const VirtualQAccessibleHyperlinkInterface* self);
	struct seaqt_string (*anchorTarget)(const VirtualQAccessibleHyperlinkInterface* self);
	int (*startIndex)(const VirtualQAccessibleHyperlinkInterface* self);
	int (*endIndex)(const VirtualQAccessibleHyperlinkInterface* self);
	bool (*isValid)(const VirtualQAccessibleHyperlinkInterface* self);
}QAccessibleHyperlinkInterface_VTable;

void* QAccessibleHyperlinkInterface_vdata(VirtualQAccessibleHyperlinkInterface* self);
VirtualQAccessibleHyperlinkInterface* vdata_QAccessibleHyperlinkInterface(void* vdata);

VirtualQAccessibleHyperlinkInterface* QAccessibleHyperlinkInterface_new(const QAccessibleHyperlinkInterface_VTable* vtbl, size_t vdata);

struct seaqt_string QAccessibleHyperlinkInterface_anchor(const QAccessibleHyperlinkInterface* self);
struct seaqt_string QAccessibleHyperlinkInterface_anchorTarget(const QAccessibleHyperlinkInterface* self);
int QAccessibleHyperlinkInterface_startIndex(const QAccessibleHyperlinkInterface* self);
int QAccessibleHyperlinkInterface_endIndex(const QAccessibleHyperlinkInterface* self);
bool QAccessibleHyperlinkInterface_isValid(const QAccessibleHyperlinkInterface* self);

struct seaqt_string QAccessibleHyperlinkInterface_virtualbase_anchor(const VirtualQAccessibleHyperlinkInterface* self);
struct seaqt_string QAccessibleHyperlinkInterface_virtualbase_anchorTarget(const VirtualQAccessibleHyperlinkInterface* self);
int QAccessibleHyperlinkInterface_virtualbase_startIndex(const VirtualQAccessibleHyperlinkInterface* self);
int QAccessibleHyperlinkInterface_virtualbase_endIndex(const VirtualQAccessibleHyperlinkInterface* self);
bool QAccessibleHyperlinkInterface_virtualbase_isValid(const VirtualQAccessibleHyperlinkInterface* self);

void QAccessibleHyperlinkInterface_delete(QAccessibleHyperlinkInterface* self);

typedef struct VirtualQAccessibleSelectionInterface VirtualQAccessibleSelectionInterface;
typedef struct QAccessibleSelectionInterface_VTable{
	void (*destructor)(VirtualQAccessibleSelectionInterface* self);
	int (*selectedItemCount)(const VirtualQAccessibleSelectionInterface* self);
	struct seaqt_array /* of QAccessibleInterface* */  (*selectedItems)(const VirtualQAccessibleSelectionInterface* self);
	QAccessibleInterface* (*selectedItem)(const VirtualQAccessibleSelectionInterface* self, int selectionIndex);
	bool (*isSelected)(const VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
	bool (*select)(VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
	bool (*unselect)(VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
	bool (*selectAll)(VirtualQAccessibleSelectionInterface* self);
	bool (*clear)(VirtualQAccessibleSelectionInterface* self);
}QAccessibleSelectionInterface_VTable;

void* QAccessibleSelectionInterface_vdata(VirtualQAccessibleSelectionInterface* self);
VirtualQAccessibleSelectionInterface* vdata_QAccessibleSelectionInterface(void* vdata);

VirtualQAccessibleSelectionInterface* QAccessibleSelectionInterface_new(const QAccessibleSelectionInterface_VTable* vtbl, size_t vdata);

int QAccessibleSelectionInterface_selectedItemCount(const QAccessibleSelectionInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleSelectionInterface_selectedItems(const QAccessibleSelectionInterface* self);
QAccessibleInterface* QAccessibleSelectionInterface_selectedItem(const QAccessibleSelectionInterface* self, int selectionIndex);
bool QAccessibleSelectionInterface_isSelected(const QAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_select(QAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_unselect(QAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_selectAll(QAccessibleSelectionInterface* self);
bool QAccessibleSelectionInterface_clear(QAccessibleSelectionInterface* self);

int QAccessibleSelectionInterface_virtualbase_selectedItemCount(const VirtualQAccessibleSelectionInterface* self);
struct seaqt_array /* of QAccessibleInterface* */  QAccessibleSelectionInterface_virtualbase_selectedItems(const VirtualQAccessibleSelectionInterface* self);
QAccessibleInterface* QAccessibleSelectionInterface_virtualbase_selectedItem(const VirtualQAccessibleSelectionInterface* self, int selectionIndex);
bool QAccessibleSelectionInterface_virtualbase_isSelected(const VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_virtualbase_select(VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_virtualbase_unselect(VirtualQAccessibleSelectionInterface* self, QAccessibleInterface* childItem);
bool QAccessibleSelectionInterface_virtualbase_selectAll(VirtualQAccessibleSelectionInterface* self);
bool QAccessibleSelectionInterface_virtualbase_clear(VirtualQAccessibleSelectionInterface* self);

void QAccessibleSelectionInterface_delete(QAccessibleSelectionInterface* self);

typedef struct VirtualQAccessibleAttributesInterface VirtualQAccessibleAttributesInterface;
typedef struct QAccessibleAttributesInterface_VTable{
	void (*destructor)(VirtualQAccessibleAttributesInterface* self);
	struct seaqt_array /* of int */  (*attributeKeys)(const VirtualQAccessibleAttributesInterface* self);
	QVariant* (*attributeValue)(const VirtualQAccessibleAttributesInterface* self, int key);
}QAccessibleAttributesInterface_VTable;

void* QAccessibleAttributesInterface_vdata(VirtualQAccessibleAttributesInterface* self);
VirtualQAccessibleAttributesInterface* vdata_QAccessibleAttributesInterface(void* vdata);

VirtualQAccessibleAttributesInterface* QAccessibleAttributesInterface_new(const QAccessibleAttributesInterface_VTable* vtbl, size_t vdata);

struct seaqt_array /* of int */  QAccessibleAttributesInterface_attributeKeys(const QAccessibleAttributesInterface* self);
QVariant* QAccessibleAttributesInterface_attributeValue(const QAccessibleAttributesInterface* self, int key);

struct seaqt_array /* of int */  QAccessibleAttributesInterface_virtualbase_attributeKeys(const VirtualQAccessibleAttributesInterface* self);
QVariant* QAccessibleAttributesInterface_virtualbase_attributeValue(const VirtualQAccessibleAttributesInterface* self, int key);

void QAccessibleAttributesInterface_delete(QAccessibleAttributesInterface* self);

typedef struct VirtualQAccessibleViewportInterface VirtualQAccessibleViewportInterface;
typedef struct QAccessibleViewportInterface_VTable{
	void (*destructor)(VirtualQAccessibleViewportInterface* self);
	QSizeF* (*contentSize)(const VirtualQAccessibleViewportInterface* self);
	QPointF* (*position)(const VirtualQAccessibleViewportInterface* self);
	QSizeF* (*viewportSize)(const VirtualQAccessibleViewportInterface* self);
	bool (*isIndexed)(const VirtualQAccessibleViewportInterface* self);
	void (*setPosition)(VirtualQAccessibleViewportInterface* self, QPointF* position);
}QAccessibleViewportInterface_VTable;

void* QAccessibleViewportInterface_vdata(VirtualQAccessibleViewportInterface* self);
VirtualQAccessibleViewportInterface* vdata_QAccessibleViewportInterface(void* vdata);

VirtualQAccessibleViewportInterface* QAccessibleViewportInterface_new(const QAccessibleViewportInterface_VTable* vtbl, size_t vdata);

QSizeF* QAccessibleViewportInterface_contentSize(const QAccessibleViewportInterface* self);
QPointF* QAccessibleViewportInterface_position(const QAccessibleViewportInterface* self);
QSizeF* QAccessibleViewportInterface_viewportSize(const QAccessibleViewportInterface* self);
bool QAccessibleViewportInterface_isIndexed(const QAccessibleViewportInterface* self);
void QAccessibleViewportInterface_setPosition(QAccessibleViewportInterface* self, QPointF* position);

QSizeF* QAccessibleViewportInterface_virtualbase_contentSize(const VirtualQAccessibleViewportInterface* self);
QPointF* QAccessibleViewportInterface_virtualbase_position(const VirtualQAccessibleViewportInterface* self);
QSizeF* QAccessibleViewportInterface_virtualbase_viewportSize(const VirtualQAccessibleViewportInterface* self);
bool QAccessibleViewportInterface_virtualbase_isIndexed(const VirtualQAccessibleViewportInterface* self);
void QAccessibleViewportInterface_virtualbase_setPosition(VirtualQAccessibleViewportInterface* self, QPointF* position);

void QAccessibleViewportInterface_delete(QAccessibleViewportInterface* self);

typedef struct VirtualQAccessibleEvent VirtualQAccessibleEvent;
typedef struct QAccessibleEvent_VTable{
	void (*destructor)(VirtualQAccessibleEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleEvent* self);
}QAccessibleEvent_VTable;

void* QAccessibleEvent_vdata(VirtualQAccessibleEvent* self);
VirtualQAccessibleEvent* vdata_QAccessibleEvent(void* vdata);

VirtualQAccessibleEvent* QAccessibleEvent_new_obj_typ(const QAccessibleEvent_VTable* vtbl, size_t vdata, QObject* obj, int typ);
VirtualQAccessibleEvent* QAccessibleEvent_new_iface_typ(const QAccessibleEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int typ);

int QAccessibleEvent_type(const QAccessibleEvent* self);
QObject* QAccessibleEvent_object(const QAccessibleEvent* self);
unsigned int QAccessibleEvent_uniqueId(const QAccessibleEvent* self);
void QAccessibleEvent_setChild(QAccessibleEvent* self, int chld);
int QAccessibleEvent_child(const QAccessibleEvent* self);
QAccessibleInterface* QAccessibleEvent_accessibleInterface(const QAccessibleEvent* self);

QAccessibleInterface* QAccessibleEvent_virtualbase_accessibleInterface(const VirtualQAccessibleEvent* self);

void QAccessibleEvent_delete(QAccessibleEvent* self);

typedef struct VirtualQAccessibleStateChangeEvent VirtualQAccessibleStateChangeEvent;
typedef struct QAccessibleStateChangeEvent_VTable{
	void (*destructor)(VirtualQAccessibleStateChangeEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleStateChangeEvent* self);
}QAccessibleStateChangeEvent_VTable;

void* QAccessibleStateChangeEvent_vdata(VirtualQAccessibleStateChangeEvent* self);
VirtualQAccessibleStateChangeEvent* vdata_QAccessibleStateChangeEvent(void* vdata);

VirtualQAccessibleStateChangeEvent* QAccessibleStateChangeEvent_new_obj_state(const QAccessibleStateChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, QAccessible__State* state);
VirtualQAccessibleStateChangeEvent* QAccessibleStateChangeEvent_new_iface_state(const QAccessibleStateChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, QAccessible__State* state);

void QAccessibleStateChangeEvent_virtbase(QAccessibleStateChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent);
QAccessible__State* QAccessibleStateChangeEvent_changedStates(const QAccessibleStateChangeEvent* self);

QAccessibleInterface* QAccessibleStateChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleStateChangeEvent* self);

void QAccessibleStateChangeEvent_delete(QAccessibleStateChangeEvent* self);

typedef struct VirtualQAccessibleTextCursorEvent VirtualQAccessibleTextCursorEvent;
typedef struct QAccessibleTextCursorEvent_VTable{
	void (*destructor)(VirtualQAccessibleTextCursorEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTextCursorEvent* self);
}QAccessibleTextCursorEvent_VTable;

void* QAccessibleTextCursorEvent_vdata(VirtualQAccessibleTextCursorEvent* self);
VirtualQAccessibleTextCursorEvent* vdata_QAccessibleTextCursorEvent(void* vdata);

VirtualQAccessibleTextCursorEvent* QAccessibleTextCursorEvent_new_obj_cursorPos(const QAccessibleTextCursorEvent_VTable* vtbl, size_t vdata, QObject* obj, int cursorPos);
VirtualQAccessibleTextCursorEvent* QAccessibleTextCursorEvent_new_iface_cursorPos(const QAccessibleTextCursorEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int cursorPos);

void QAccessibleTextCursorEvent_virtbase(QAccessibleTextCursorEvent* src, QAccessibleEvent** outptr_QAccessibleEvent);
void QAccessibleTextCursorEvent_setCursorPosition(QAccessibleTextCursorEvent* self, int position);
int QAccessibleTextCursorEvent_cursorPosition(const QAccessibleTextCursorEvent* self);

QAccessibleInterface* QAccessibleTextCursorEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextCursorEvent* self);

void QAccessibleTextCursorEvent_delete(QAccessibleTextCursorEvent* self);

typedef struct VirtualQAccessibleTextSelectionEvent VirtualQAccessibleTextSelectionEvent;
typedef struct QAccessibleTextSelectionEvent_VTable{
	void (*destructor)(VirtualQAccessibleTextSelectionEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTextSelectionEvent* self);
}QAccessibleTextSelectionEvent_VTable;

void* QAccessibleTextSelectionEvent_vdata(VirtualQAccessibleTextSelectionEvent* self);
VirtualQAccessibleTextSelectionEvent* vdata_QAccessibleTextSelectionEvent(void* vdata);

VirtualQAccessibleTextSelectionEvent* QAccessibleTextSelectionEvent_new_obj_start_end(const QAccessibleTextSelectionEvent_VTable* vtbl, size_t vdata, QObject* obj, int start, int end);
VirtualQAccessibleTextSelectionEvent* QAccessibleTextSelectionEvent_new_iface_start_end(const QAccessibleTextSelectionEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int start, int end);

void QAccessibleTextSelectionEvent_virtbase(QAccessibleTextSelectionEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent);
void QAccessibleTextSelectionEvent_setSelection(QAccessibleTextSelectionEvent* self, int start, int end);
int QAccessibleTextSelectionEvent_selectionStart(const QAccessibleTextSelectionEvent* self);
int QAccessibleTextSelectionEvent_selectionEnd(const QAccessibleTextSelectionEvent* self);

QAccessibleInterface* QAccessibleTextSelectionEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextSelectionEvent* self);

void QAccessibleTextSelectionEvent_delete(QAccessibleTextSelectionEvent* self);

typedef struct VirtualQAccessibleTextInsertEvent VirtualQAccessibleTextInsertEvent;
typedef struct QAccessibleTextInsertEvent_VTable{
	void (*destructor)(VirtualQAccessibleTextInsertEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTextInsertEvent* self);
}QAccessibleTextInsertEvent_VTable;

void* QAccessibleTextInsertEvent_vdata(VirtualQAccessibleTextInsertEvent* self);
VirtualQAccessibleTextInsertEvent* vdata_QAccessibleTextInsertEvent(void* vdata);

VirtualQAccessibleTextInsertEvent* QAccessibleTextInsertEvent_new_obj_position_text(const QAccessibleTextInsertEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string text);
VirtualQAccessibleTextInsertEvent* QAccessibleTextInsertEvent_new_iface_position_text(const QAccessibleTextInsertEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string text);

void QAccessibleTextInsertEvent_virtbase(QAccessibleTextInsertEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent);
struct seaqt_string QAccessibleTextInsertEvent_textInserted(const QAccessibleTextInsertEvent* self);
int QAccessibleTextInsertEvent_changePosition(const QAccessibleTextInsertEvent* self);

QAccessibleInterface* QAccessibleTextInsertEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextInsertEvent* self);

void QAccessibleTextInsertEvent_delete(QAccessibleTextInsertEvent* self);

typedef struct VirtualQAccessibleTextRemoveEvent VirtualQAccessibleTextRemoveEvent;
typedef struct QAccessibleTextRemoveEvent_VTable{
	void (*destructor)(VirtualQAccessibleTextRemoveEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTextRemoveEvent* self);
}QAccessibleTextRemoveEvent_VTable;

void* QAccessibleTextRemoveEvent_vdata(VirtualQAccessibleTextRemoveEvent* self);
VirtualQAccessibleTextRemoveEvent* vdata_QAccessibleTextRemoveEvent(void* vdata);

VirtualQAccessibleTextRemoveEvent* QAccessibleTextRemoveEvent_new_obj_position_text(const QAccessibleTextRemoveEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string text);
VirtualQAccessibleTextRemoveEvent* QAccessibleTextRemoveEvent_new_iface_position_text(const QAccessibleTextRemoveEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string text);

void QAccessibleTextRemoveEvent_virtbase(QAccessibleTextRemoveEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent);
struct seaqt_string QAccessibleTextRemoveEvent_textRemoved(const QAccessibleTextRemoveEvent* self);
int QAccessibleTextRemoveEvent_changePosition(const QAccessibleTextRemoveEvent* self);

QAccessibleInterface* QAccessibleTextRemoveEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextRemoveEvent* self);

void QAccessibleTextRemoveEvent_delete(QAccessibleTextRemoveEvent* self);

typedef struct VirtualQAccessibleTextUpdateEvent VirtualQAccessibleTextUpdateEvent;
typedef struct QAccessibleTextUpdateEvent_VTable{
	void (*destructor)(VirtualQAccessibleTextUpdateEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTextUpdateEvent* self);
}QAccessibleTextUpdateEvent_VTable;

void* QAccessibleTextUpdateEvent_vdata(VirtualQAccessibleTextUpdateEvent* self);
VirtualQAccessibleTextUpdateEvent* vdata_QAccessibleTextUpdateEvent(void* vdata);

VirtualQAccessibleTextUpdateEvent* QAccessibleTextUpdateEvent_new_obj_position_oldText_text(const QAccessibleTextUpdateEvent_VTable* vtbl, size_t vdata, QObject* obj, int position, struct seaqt_string oldText, struct seaqt_string text);
VirtualQAccessibleTextUpdateEvent* QAccessibleTextUpdateEvent_new_iface_position_oldText_text(const QAccessibleTextUpdateEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int position, struct seaqt_string oldText, struct seaqt_string text);

void QAccessibleTextUpdateEvent_virtbase(QAccessibleTextUpdateEvent* src, QAccessibleTextCursorEvent** outptr_QAccessibleTextCursorEvent);
struct seaqt_string QAccessibleTextUpdateEvent_textRemoved(const QAccessibleTextUpdateEvent* self);
struct seaqt_string QAccessibleTextUpdateEvent_textInserted(const QAccessibleTextUpdateEvent* self);
int QAccessibleTextUpdateEvent_changePosition(const QAccessibleTextUpdateEvent* self);

QAccessibleInterface* QAccessibleTextUpdateEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTextUpdateEvent* self);

void QAccessibleTextUpdateEvent_delete(QAccessibleTextUpdateEvent* self);

typedef struct VirtualQAccessibleValueChangeEvent VirtualQAccessibleValueChangeEvent;
typedef struct QAccessibleValueChangeEvent_VTable{
	void (*destructor)(VirtualQAccessibleValueChangeEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleValueChangeEvent* self);
}QAccessibleValueChangeEvent_VTable;

void* QAccessibleValueChangeEvent_vdata(VirtualQAccessibleValueChangeEvent* self);
VirtualQAccessibleValueChangeEvent* vdata_QAccessibleValueChangeEvent(void* vdata);

VirtualQAccessibleValueChangeEvent* QAccessibleValueChangeEvent_new_obj_val(const QAccessibleValueChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, QVariant* val);
VirtualQAccessibleValueChangeEvent* QAccessibleValueChangeEvent_new_iface_val(const QAccessibleValueChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, QVariant* val);

void QAccessibleValueChangeEvent_virtbase(QAccessibleValueChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent);
void QAccessibleValueChangeEvent_setValue(QAccessibleValueChangeEvent* self, QVariant* val);
QVariant* QAccessibleValueChangeEvent_value(const QAccessibleValueChangeEvent* self);

QAccessibleInterface* QAccessibleValueChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleValueChangeEvent* self);

void QAccessibleValueChangeEvent_delete(QAccessibleValueChangeEvent* self);

typedef struct VirtualQAccessibleTableModelChangeEvent VirtualQAccessibleTableModelChangeEvent;
typedef struct QAccessibleTableModelChangeEvent_VTable{
	void (*destructor)(VirtualQAccessibleTableModelChangeEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleTableModelChangeEvent* self);
}QAccessibleTableModelChangeEvent_VTable;

void* QAccessibleTableModelChangeEvent_vdata(VirtualQAccessibleTableModelChangeEvent* self);
VirtualQAccessibleTableModelChangeEvent* vdata_QAccessibleTableModelChangeEvent(void* vdata);

VirtualQAccessibleTableModelChangeEvent* QAccessibleTableModelChangeEvent_new_obj_changeType(const QAccessibleTableModelChangeEvent_VTable* vtbl, size_t vdata, QObject* obj, int changeType);
VirtualQAccessibleTableModelChangeEvent* QAccessibleTableModelChangeEvent_new_iface_changeType(const QAccessibleTableModelChangeEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, int changeType);

void QAccessibleTableModelChangeEvent_virtbase(QAccessibleTableModelChangeEvent* src, QAccessibleEvent** outptr_QAccessibleEvent);
void QAccessibleTableModelChangeEvent_setModelChangeType(QAccessibleTableModelChangeEvent* self, int changeType);
int QAccessibleTableModelChangeEvent_modelChangeType(const QAccessibleTableModelChangeEvent* self);
void QAccessibleTableModelChangeEvent_setFirstRow(QAccessibleTableModelChangeEvent* self, int row);
void QAccessibleTableModelChangeEvent_setFirstColumn(QAccessibleTableModelChangeEvent* self, int col);
void QAccessibleTableModelChangeEvent_setLastRow(QAccessibleTableModelChangeEvent* self, int row);
void QAccessibleTableModelChangeEvent_setLastColumn(QAccessibleTableModelChangeEvent* self, int col);
int QAccessibleTableModelChangeEvent_firstRow(const QAccessibleTableModelChangeEvent* self);
int QAccessibleTableModelChangeEvent_firstColumn(const QAccessibleTableModelChangeEvent* self);
int QAccessibleTableModelChangeEvent_lastRow(const QAccessibleTableModelChangeEvent* self);
int QAccessibleTableModelChangeEvent_lastColumn(const QAccessibleTableModelChangeEvent* self);

QAccessibleInterface* QAccessibleTableModelChangeEvent_virtualbase_accessibleInterface(const VirtualQAccessibleTableModelChangeEvent* self);

void QAccessibleTableModelChangeEvent_delete(QAccessibleTableModelChangeEvent* self);

typedef struct VirtualQAccessibleAnnouncementEvent VirtualQAccessibleAnnouncementEvent;
typedef struct QAccessibleAnnouncementEvent_VTable{
	void (*destructor)(VirtualQAccessibleAnnouncementEvent* self);
	QAccessibleInterface* (*accessibleInterface)(const VirtualQAccessibleAnnouncementEvent* self);
}QAccessibleAnnouncementEvent_VTable;

void* QAccessibleAnnouncementEvent_vdata(VirtualQAccessibleAnnouncementEvent* self);
VirtualQAccessibleAnnouncementEvent* vdata_QAccessibleAnnouncementEvent(void* vdata);

VirtualQAccessibleAnnouncementEvent* QAccessibleAnnouncementEvent_new_object_message(const QAccessibleAnnouncementEvent_VTable* vtbl, size_t vdata, QObject* object, struct seaqt_string message);
VirtualQAccessibleAnnouncementEvent* QAccessibleAnnouncementEvent_new_iface_message(const QAccessibleAnnouncementEvent_VTable* vtbl, size_t vdata, QAccessibleInterface* iface, struct seaqt_string message);

void QAccessibleAnnouncementEvent_virtbase(QAccessibleAnnouncementEvent* src, QAccessibleEvent** outptr_QAccessibleEvent);
struct seaqt_string QAccessibleAnnouncementEvent_message(const QAccessibleAnnouncementEvent* self);
int QAccessibleAnnouncementEvent_politeness(const QAccessibleAnnouncementEvent* self);
void QAccessibleAnnouncementEvent_setPoliteness(QAccessibleAnnouncementEvent* self, int politeness);

QAccessibleInterface* QAccessibleAnnouncementEvent_virtualbase_accessibleInterface(const VirtualQAccessibleAnnouncementEvent* self);

void QAccessibleAnnouncementEvent_delete(QAccessibleAnnouncementEvent* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
