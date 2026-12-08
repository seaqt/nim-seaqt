import ./qtgui_pkg

{.push raises: [].}

from system/ansi_c import c_free, c_malloc

type
  struct_seaqt_string {.used.} = object
    len: csize_t
    data: pointer

  struct_seaqt_array {.used.} = object
    len: csize_t
    data: pointer

  struct_seaqt_map {.used.} = object
    len: csize_t
    keys: pointer
    values: pointer

  miqt_uintptr_t {.importc: "uintptr_t", header: "stdint.h", used.} = uint
  miqt_intptr_t {.importc: "intptr_t", header: "stdint.h", used.} = int

func fromBytes(T: type string, v: struct_seaqt_string): string {.used.} =
  if v.len > 0:
    let len = cast[int](v.len)
    result = newStringUninit(len)
    when nimvm:
      let d = cast[ptr UncheckedArray[char]](v.data)
      for i in 0..<len:
        result[i] = d[i]
    else:
      copyMem(addr result[0], v.data, len)


type QAccessibleTableModelChangeEventModelChangeTypeEnum* = distinct cint
template ModelReset*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 0
template DataChanged*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 1
template RowsInserted*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 2
template ColumnsInserted*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 3
template RowsRemoved*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 4
template ColumnsRemoved*(_: type QAccessibleTableModelChangeEventModelChangeTypeEnum): untyped = 5


import ./gen_qaccessible_types
export gen_qaccessible_types

import
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ../QtCore/gen_qvariant_types,
  ./gen_qaccessible_base_types,
  ./gen_qcolor_types,
  ./gen_qwindow_types
export
  gen_qobject_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qvariant_types,
  gen_qaccessible_base_types,
  gen_qcolor_types,
  gen_qwindow_types

type cQAccessibleInterface*{.exportc: "QAccessibleInterface", incompleteStruct.} = object
type cQAccessibleTextInterface*{.exportc: "QAccessibleTextInterface", incompleteStruct.} = object
type cQAccessibleEditableTextInterface*{.exportc: "QAccessibleEditableTextInterface", incompleteStruct.} = object
type cQAccessibleValueInterface*{.exportc: "QAccessibleValueInterface", incompleteStruct.} = object
type cQAccessibleTableCellInterface*{.exportc: "QAccessibleTableCellInterface", incompleteStruct.} = object
type cQAccessibleTableInterface*{.exportc: "QAccessibleTableInterface", incompleteStruct.} = object
type cQAccessibleActionInterface*{.exportc: "QAccessibleActionInterface", incompleteStruct.} = object
type cQAccessibleImageInterface*{.exportc: "QAccessibleImageInterface", incompleteStruct.} = object
type cQAccessibleHyperlinkInterface*{.exportc: "QAccessibleHyperlinkInterface", incompleteStruct.} = object
type cQAccessibleSelectionInterface*{.exportc: "QAccessibleSelectionInterface", incompleteStruct.} = object
type cQAccessibleAttributesInterface*{.exportc: "QAccessibleAttributesInterface", incompleteStruct.} = object
type cQAccessibleViewportInterface*{.exportc: "QAccessibleViewportInterface", incompleteStruct.} = object
type cQAccessibleEvent*{.exportc: "QAccessibleEvent", incompleteStruct.} = object
type cQAccessibleStateChangeEvent*{.exportc: "QAccessibleStateChangeEvent", incompleteStruct.} = object
type cQAccessibleTextCursorEvent*{.exportc: "QAccessibleTextCursorEvent", incompleteStruct.} = object
type cQAccessibleTextSelectionEvent*{.exportc: "QAccessibleTextSelectionEvent", incompleteStruct.} = object
type cQAccessibleTextInsertEvent*{.exportc: "QAccessibleTextInsertEvent", incompleteStruct.} = object
type cQAccessibleTextRemoveEvent*{.exportc: "QAccessibleTextRemoveEvent", incompleteStruct.} = object
type cQAccessibleTextUpdateEvent*{.exportc: "QAccessibleTextUpdateEvent", incompleteStruct.} = object
type cQAccessibleValueChangeEvent*{.exportc: "QAccessibleValueChangeEvent", incompleteStruct.} = object
type cQAccessibleTableModelChangeEvent*{.exportc: "QAccessibleTableModelChangeEvent", incompleteStruct.} = object
type cQAccessibleAnnouncementEvent*{.exportc: "QAccessibleAnnouncementEvent", incompleteStruct.} = object

proc fcQAccessibleInterface_isValid(self: pointer): bool {.importc: "QAccessibleInterface_isValid".}
proc fcQAccessibleInterface_objectX(self: pointer): pointer {.importc: "QAccessibleInterface_object".}
proc fcQAccessibleInterface_window(self: pointer): pointer {.importc: "QAccessibleInterface_window".}
proc fcQAccessibleInterface_focusChild(self: pointer): pointer {.importc: "QAccessibleInterface_focusChild".}
proc fcQAccessibleInterface_childAt(self: pointer, x: cint, y: cint): pointer {.importc: "QAccessibleInterface_childAt".}
proc fcQAccessibleInterface_parent(self: pointer): pointer {.importc: "QAccessibleInterface_parent".}
proc fcQAccessibleInterface_child(self: pointer, index: cint): pointer {.importc: "QAccessibleInterface_child".}
proc fcQAccessibleInterface_childCount(self: pointer): cint {.importc: "QAccessibleInterface_childCount".}
proc fcQAccessibleInterface_indexOfChild(self: pointer, param1: pointer): cint {.importc: "QAccessibleInterface_indexOfChild".}
proc fcQAccessibleInterface_text(self: pointer, t: cint): struct_seaqt_string {.importc: "QAccessibleInterface_text".}
proc fcQAccessibleInterface_setText(self: pointer, t: cint, text: struct_seaqt_string): void {.importc: "QAccessibleInterface_setText".}
proc fcQAccessibleInterface_rect(self: pointer): pointer {.importc: "QAccessibleInterface_rect".}
proc fcQAccessibleInterface_role(self: pointer): cint {.importc: "QAccessibleInterface_role".}
proc fcQAccessibleInterface_state(self: pointer): pointer {.importc: "QAccessibleInterface_state".}
proc fcQAccessibleInterface_foregroundColor(self: pointer): pointer {.importc: "QAccessibleInterface_foregroundColor".}
proc fcQAccessibleInterface_backgroundColor(self: pointer): pointer {.importc: "QAccessibleInterface_backgroundColor".}
proc fcQAccessibleInterface_textInterface(self: pointer): pointer {.importc: "QAccessibleInterface_textInterface".}
proc fcQAccessibleInterface_editableTextInterface(self: pointer): pointer {.importc: "QAccessibleInterface_editableTextInterface".}
proc fcQAccessibleInterface_valueInterface(self: pointer): pointer {.importc: "QAccessibleInterface_valueInterface".}
proc fcQAccessibleInterface_actionInterface(self: pointer): pointer {.importc: "QAccessibleInterface_actionInterface".}
proc fcQAccessibleInterface_imageInterface(self: pointer): pointer {.importc: "QAccessibleInterface_imageInterface".}
proc fcQAccessibleInterface_tableInterface(self: pointer): pointer {.importc: "QAccessibleInterface_tableInterface".}
proc fcQAccessibleInterface_tableCellInterface(self: pointer): pointer {.importc: "QAccessibleInterface_tableCellInterface".}
proc fcQAccessibleInterface_hyperlinkInterface(self: pointer): pointer {.importc: "QAccessibleInterface_hyperlinkInterface".}
proc fcQAccessibleInterface_selectionInterface(self: pointer): pointer {.importc: "QAccessibleInterface_selectionInterface".}
proc fcQAccessibleInterface_attributesInterface(self: pointer): pointer {.importc: "QAccessibleInterface_attributesInterface".}
proc fcQAccessibleInterface_viewportInterface(self: pointer): pointer {.importc: "QAccessibleInterface_viewportInterface".}
proc fcQAccessibleInterface_virtualHook(self: pointer, id: cint, data: pointer): void {.importc: "QAccessibleInterface_virtual_hook".}
proc fcQAccessibleInterface_interfaceCast(self: pointer, param1: cint): pointer {.importc: "QAccessibleInterface_interface_cast".}
proc fcQAccessibleTextInterface_selection(self: pointer, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.importc: "QAccessibleTextInterface_selection".}
proc fcQAccessibleTextInterface_selectionCount(self: pointer): cint {.importc: "QAccessibleTextInterface_selectionCount".}
proc fcQAccessibleTextInterface_addSelection(self: pointer, startOffset: cint, endOffset: cint): void {.importc: "QAccessibleTextInterface_addSelection".}
proc fcQAccessibleTextInterface_removeSelection(self: pointer, selectionIndex: cint): void {.importc: "QAccessibleTextInterface_removeSelection".}
proc fcQAccessibleTextInterface_setSelection(self: pointer, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.importc: "QAccessibleTextInterface_setSelection".}
proc fcQAccessibleTextInterface_cursorPosition(self: pointer): cint {.importc: "QAccessibleTextInterface_cursorPosition".}
proc fcQAccessibleTextInterface_setCursorPosition(self: pointer, position: cint): void {.importc: "QAccessibleTextInterface_setCursorPosition".}
proc fcQAccessibleTextInterface_text(self: pointer, startOffset: cint, endOffset: cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_text".}
proc fcQAccessibleTextInterface_textBeforeOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_textBeforeOffset".}
proc fcQAccessibleTextInterface_textAfterOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_textAfterOffset".}
proc fcQAccessibleTextInterface_textAtOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_textAtOffset".}
proc fcQAccessibleTextInterface_characterCount(self: pointer): cint {.importc: "QAccessibleTextInterface_characterCount".}
proc fcQAccessibleTextInterface_characterRect(self: pointer, offset: cint): pointer {.importc: "QAccessibleTextInterface_characterRect".}
proc fcQAccessibleTextInterface_offsetAtPoint(self: pointer, point: pointer): cint {.importc: "QAccessibleTextInterface_offsetAtPoint".}
proc fcQAccessibleTextInterface_scrollToSubstring(self: pointer, startIndex: cint, endIndex: cint): void {.importc: "QAccessibleTextInterface_scrollToSubstring".}
proc fcQAccessibleTextInterface_attributes(self: pointer, offset: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_attributes".}
proc fcQAccessibleTextInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextInterface_vdata".}
proc fvdata_cQAccessibleTextInterface(self: pointer): pointer {.importc: "vdata_QAccessibleTextInterface".}

type cQAccessibleTextInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  selection*: proc(self: pointer, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.cdecl, raises: [], gcsafe.}
  selectionCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  addSelection*: proc(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl, raises: [], gcsafe.}
  removeSelection*: proc(self: pointer, selectionIndex: cint): void {.cdecl, raises: [], gcsafe.}
  setSelection*: proc(self: pointer, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.cdecl, raises: [], gcsafe.}
  cursorPosition*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  setCursorPosition*: proc(self: pointer, position: cint): void {.cdecl, raises: [], gcsafe.}
  text*: proc(self: pointer, startOffset: cint, endOffset: cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  textBeforeOffset*: proc(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  textAfterOffset*: proc(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  textAtOffset*: proc(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  characterCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  characterRect*: proc(self: pointer, offset: cint): pointer {.cdecl, raises: [], gcsafe.}
  offsetAtPoint*: proc(self: pointer, point: pointer): cint {.cdecl, raises: [], gcsafe.}
  scrollToSubstring*: proc(self: pointer, startIndex: cint, endIndex: cint): void {.cdecl, raises: [], gcsafe.}
  attributes*: proc(self: pointer, offset: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextInterface_virtualbase_textBeforeOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_virtualbase_textBeforeOffset".}
proc fcQAccessibleTextInterface_virtualbase_textAfterOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_virtualbase_textAfterOffset".}
proc fcQAccessibleTextInterface_virtualbase_textAtOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.importc: "QAccessibleTextInterface_virtualbase_textAtOffset".}
proc fcQAccessibleTextInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleTextInterface {.importc: "QAccessibleTextInterface_new".}
proc fcQAccessibleEditableTextInterface_deleteText(self: pointer, startOffset: cint, endOffset: cint): void {.importc: "QAccessibleEditableTextInterface_deleteText".}
proc fcQAccessibleEditableTextInterface_insertText(self: pointer, offset: cint, text: struct_seaqt_string): void {.importc: "QAccessibleEditableTextInterface_insertText".}
proc fcQAccessibleEditableTextInterface_replaceText(self: pointer, startOffset: cint, endOffset: cint, text: struct_seaqt_string): void {.importc: "QAccessibleEditableTextInterface_replaceText".}
proc fcQAccessibleEditableTextInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleEditableTextInterface_vdata".}
proc fvdata_cQAccessibleEditableTextInterface(self: pointer): pointer {.importc: "vdata_QAccessibleEditableTextInterface".}

type cQAccessibleEditableTextInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  deleteText*: proc(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl, raises: [], gcsafe.}
  insertText*: proc(self: pointer, offset: cint, text: struct_seaqt_string): void {.cdecl, raises: [], gcsafe.}
  replaceText*: proc(self: pointer, startOffset: cint, endOffset: cint, text: struct_seaqt_string): void {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleEditableTextInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleEditableTextInterface {.importc: "QAccessibleEditableTextInterface_new".}
proc fcQAccessibleValueInterface_currentValue(self: pointer): pointer {.importc: "QAccessibleValueInterface_currentValue".}
proc fcQAccessibleValueInterface_setCurrentValue(self: pointer, value: pointer): void {.importc: "QAccessibleValueInterface_setCurrentValue".}
proc fcQAccessibleValueInterface_maximumValue(self: pointer): pointer {.importc: "QAccessibleValueInterface_maximumValue".}
proc fcQAccessibleValueInterface_minimumValue(self: pointer): pointer {.importc: "QAccessibleValueInterface_minimumValue".}
proc fcQAccessibleValueInterface_minimumStepSize(self: pointer): pointer {.importc: "QAccessibleValueInterface_minimumStepSize".}
proc fcQAccessibleValueInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleValueInterface_vdata".}
proc fvdata_cQAccessibleValueInterface(self: pointer): pointer {.importc: "vdata_QAccessibleValueInterface".}

type cQAccessibleValueInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  currentValue*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  setCurrentValue*: proc(self: pointer, value: pointer): void {.cdecl, raises: [], gcsafe.}
  maximumValue*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  minimumValue*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  minimumStepSize*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleValueInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleValueInterface {.importc: "QAccessibleValueInterface_new".}
proc fcQAccessibleTableCellInterface_isSelected(self: pointer): bool {.importc: "QAccessibleTableCellInterface_isSelected".}
proc fcQAccessibleTableCellInterface_columnHeaderCells(self: pointer): struct_seaqt_array {.importc: "QAccessibleTableCellInterface_columnHeaderCells".}
proc fcQAccessibleTableCellInterface_rowHeaderCells(self: pointer): struct_seaqt_array {.importc: "QAccessibleTableCellInterface_rowHeaderCells".}
proc fcQAccessibleTableCellInterface_columnIndex(self: pointer): cint {.importc: "QAccessibleTableCellInterface_columnIndex".}
proc fcQAccessibleTableCellInterface_rowIndex(self: pointer): cint {.importc: "QAccessibleTableCellInterface_rowIndex".}
proc fcQAccessibleTableCellInterface_columnExtent(self: pointer): cint {.importc: "QAccessibleTableCellInterface_columnExtent".}
proc fcQAccessibleTableCellInterface_rowExtent(self: pointer): cint {.importc: "QAccessibleTableCellInterface_rowExtent".}
proc fcQAccessibleTableCellInterface_table(self: pointer): pointer {.importc: "QAccessibleTableCellInterface_table".}
proc fcQAccessibleTableCellInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTableCellInterface_vdata".}
proc fvdata_cQAccessibleTableCellInterface(self: pointer): pointer {.importc: "vdata_QAccessibleTableCellInterface".}

type cQAccessibleTableCellInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  isSelected*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  columnHeaderCells*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  rowHeaderCells*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  columnIndex*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  rowIndex*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  columnExtent*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  rowExtent*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  table*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTableCellInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleTableCellInterface {.importc: "QAccessibleTableCellInterface_new".}
proc fcQAccessibleTableInterface_caption(self: pointer): pointer {.importc: "QAccessibleTableInterface_caption".}
proc fcQAccessibleTableInterface_summary(self: pointer): pointer {.importc: "QAccessibleTableInterface_summary".}
proc fcQAccessibleTableInterface_cellAt(self: pointer, row: cint, column: cint): pointer {.importc: "QAccessibleTableInterface_cellAt".}
proc fcQAccessibleTableInterface_selectedCellCount(self: pointer): cint {.importc: "QAccessibleTableInterface_selectedCellCount".}
proc fcQAccessibleTableInterface_selectedCells(self: pointer): struct_seaqt_array {.importc: "QAccessibleTableInterface_selectedCells".}
proc fcQAccessibleTableInterface_columnDescription(self: pointer, column: cint): struct_seaqt_string {.importc: "QAccessibleTableInterface_columnDescription".}
proc fcQAccessibleTableInterface_rowDescription(self: pointer, row: cint): struct_seaqt_string {.importc: "QAccessibleTableInterface_rowDescription".}
proc fcQAccessibleTableInterface_selectedColumnCount(self: pointer): cint {.importc: "QAccessibleTableInterface_selectedColumnCount".}
proc fcQAccessibleTableInterface_selectedRowCount(self: pointer): cint {.importc: "QAccessibleTableInterface_selectedRowCount".}
proc fcQAccessibleTableInterface_columnCount(self: pointer): cint {.importc: "QAccessibleTableInterface_columnCount".}
proc fcQAccessibleTableInterface_rowCount(self: pointer): cint {.importc: "QAccessibleTableInterface_rowCount".}
proc fcQAccessibleTableInterface_selectedColumns(self: pointer): struct_seaqt_array {.importc: "QAccessibleTableInterface_selectedColumns".}
proc fcQAccessibleTableInterface_selectedRows(self: pointer): struct_seaqt_array {.importc: "QAccessibleTableInterface_selectedRows".}
proc fcQAccessibleTableInterface_isColumnSelected(self: pointer, column: cint): bool {.importc: "QAccessibleTableInterface_isColumnSelected".}
proc fcQAccessibleTableInterface_isRowSelected(self: pointer, row: cint): bool {.importc: "QAccessibleTableInterface_isRowSelected".}
proc fcQAccessibleTableInterface_selectRow(self: pointer, row: cint): bool {.importc: "QAccessibleTableInterface_selectRow".}
proc fcQAccessibleTableInterface_selectColumn(self: pointer, column: cint): bool {.importc: "QAccessibleTableInterface_selectColumn".}
proc fcQAccessibleTableInterface_unselectRow(self: pointer, row: cint): bool {.importc: "QAccessibleTableInterface_unselectRow".}
proc fcQAccessibleTableInterface_unselectColumn(self: pointer, column: cint): bool {.importc: "QAccessibleTableInterface_unselectColumn".}
proc fcQAccessibleTableInterface_modelChange(self: pointer, event: pointer): void {.importc: "QAccessibleTableInterface_modelChange".}
proc fcQAccessibleTableInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTableInterface_vdata".}
proc fvdata_cQAccessibleTableInterface(self: pointer): pointer {.importc: "vdata_QAccessibleTableInterface".}

type cQAccessibleTableInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  caption*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  summary*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  cellAt*: proc(self: pointer, row: cint, column: cint): pointer {.cdecl, raises: [], gcsafe.}
  selectedCellCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  selectedCells*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  columnDescription*: proc(self: pointer, column: cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  rowDescription*: proc(self: pointer, row: cint): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  selectedColumnCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  selectedRowCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  columnCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  rowCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  selectedColumns*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  selectedRows*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  isColumnSelected*: proc(self: pointer, column: cint): bool {.cdecl, raises: [], gcsafe.}
  isRowSelected*: proc(self: pointer, row: cint): bool {.cdecl, raises: [], gcsafe.}
  selectRow*: proc(self: pointer, row: cint): bool {.cdecl, raises: [], gcsafe.}
  selectColumn*: proc(self: pointer, column: cint): bool {.cdecl, raises: [], gcsafe.}
  unselectRow*: proc(self: pointer, row: cint): bool {.cdecl, raises: [], gcsafe.}
  unselectColumn*: proc(self: pointer, column: cint): bool {.cdecl, raises: [], gcsafe.}
  modelChange*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTableInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleTableInterface {.importc: "QAccessibleTableInterface_new".}
proc fcQAccessibleActionInterface_trSourceText(sourceText: cstring): struct_seaqt_string {.importc: "QAccessibleActionInterface_tr_sourceText".}
proc fcQAccessibleActionInterface_actionNames(self: pointer): struct_seaqt_array {.importc: "QAccessibleActionInterface_actionNames".}
proc fcQAccessibleActionInterface_localizedActionName(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAccessibleActionInterface_localizedActionName".}
proc fcQAccessibleActionInterface_localizedActionDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAccessibleActionInterface_localizedActionDescription".}
proc fcQAccessibleActionInterface_doAction(self: pointer, actionName: struct_seaqt_string): void {.importc: "QAccessibleActionInterface_doAction".}
proc fcQAccessibleActionInterface_keyBindingsForAction(self: pointer, actionName: struct_seaqt_string): struct_seaqt_array {.importc: "QAccessibleActionInterface_keyBindingsForAction".}
proc fcQAccessibleActionInterface_pressAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_pressAction".}
proc fcQAccessibleActionInterface_increaseAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_increaseAction".}
proc fcQAccessibleActionInterface_decreaseAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_decreaseAction".}
proc fcQAccessibleActionInterface_showMenuAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_showMenuAction".}
proc fcQAccessibleActionInterface_setFocusAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_setFocusAction".}
proc fcQAccessibleActionInterface_showOnScreenAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_showOnScreenAction".}
proc fcQAccessibleActionInterface_toggleAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_toggleAction".}
proc fcQAccessibleActionInterface_scrollLeftAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_scrollLeftAction".}
proc fcQAccessibleActionInterface_scrollRightAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_scrollRightAction".}
proc fcQAccessibleActionInterface_scrollUpAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_scrollUpAction".}
proc fcQAccessibleActionInterface_scrollDownAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_scrollDownAction".}
proc fcQAccessibleActionInterface_nextPageAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_nextPageAction".}
proc fcQAccessibleActionInterface_previousPageAction(): struct_seaqt_string {.importc: "QAccessibleActionInterface_previousPageAction".}
proc fcQAccessibleActionInterface_trSourceTextDisambiguation(sourceText: cstring, disambiguation: cstring): struct_seaqt_string {.importc: "QAccessibleActionInterface_tr_sourceText_disambiguation".}
proc fcQAccessibleActionInterface_trSourceTextDisambiguationN(sourceText: cstring, disambiguation: cstring, n: cint): struct_seaqt_string {.importc: "QAccessibleActionInterface_tr_sourceText_disambiguation_n".}
proc fcQAccessibleActionInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleActionInterface_vdata".}
proc fvdata_cQAccessibleActionInterface(self: pointer): pointer {.importc: "vdata_QAccessibleActionInterface".}

type cQAccessibleActionInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  actionNames*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  localizedActionName*: proc(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  localizedActionDescription*: proc(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  doAction*: proc(self: pointer, actionName: struct_seaqt_string): void {.cdecl, raises: [], gcsafe.}
  keyBindingsForAction*: proc(self: pointer, actionName: struct_seaqt_string): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleActionInterface_virtualbase_localizedActionName(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAccessibleActionInterface_virtualbase_localizedActionName".}
proc fcQAccessibleActionInterface_virtualbase_localizedActionDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAccessibleActionInterface_virtualbase_localizedActionDescription".}
proc fcQAccessibleActionInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleActionInterface {.importc: "QAccessibleActionInterface_new".}
proc fcQAccessibleImageInterface_imageDescription(self: pointer): struct_seaqt_string {.importc: "QAccessibleImageInterface_imageDescription".}
proc fcQAccessibleImageInterface_imageSize(self: pointer): pointer {.importc: "QAccessibleImageInterface_imageSize".}
proc fcQAccessibleImageInterface_imagePosition(self: pointer): pointer {.importc: "QAccessibleImageInterface_imagePosition".}
proc fcQAccessibleImageInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleImageInterface_vdata".}
proc fvdata_cQAccessibleImageInterface(self: pointer): pointer {.importc: "vdata_QAccessibleImageInterface".}

type cQAccessibleImageInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  imageDescription*: proc(self: pointer): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  imageSize*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  imagePosition*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleImageInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleImageInterface {.importc: "QAccessibleImageInterface_new".}
proc fcQAccessibleHyperlinkInterface_anchor(self: pointer): struct_seaqt_string {.importc: "QAccessibleHyperlinkInterface_anchor".}
proc fcQAccessibleHyperlinkInterface_anchorTarget(self: pointer): struct_seaqt_string {.importc: "QAccessibleHyperlinkInterface_anchorTarget".}
proc fcQAccessibleHyperlinkInterface_startIndex(self: pointer): cint {.importc: "QAccessibleHyperlinkInterface_startIndex".}
proc fcQAccessibleHyperlinkInterface_endIndex(self: pointer): cint {.importc: "QAccessibleHyperlinkInterface_endIndex".}
proc fcQAccessibleHyperlinkInterface_isValid(self: pointer): bool {.importc: "QAccessibleHyperlinkInterface_isValid".}
proc fcQAccessibleHyperlinkInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleHyperlinkInterface_vdata".}
proc fvdata_cQAccessibleHyperlinkInterface(self: pointer): pointer {.importc: "vdata_QAccessibleHyperlinkInterface".}

type cQAccessibleHyperlinkInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  anchor*: proc(self: pointer): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  anchorTarget*: proc(self: pointer): struct_seaqt_string {.cdecl, raises: [], gcsafe.}
  startIndex*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  endIndex*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  isValid*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleHyperlinkInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleHyperlinkInterface {.importc: "QAccessibleHyperlinkInterface_new".}
proc fcQAccessibleSelectionInterface_selectedItemCount(self: pointer): cint {.importc: "QAccessibleSelectionInterface_selectedItemCount".}
proc fcQAccessibleSelectionInterface_selectedItems(self: pointer): struct_seaqt_array {.importc: "QAccessibleSelectionInterface_selectedItems".}
proc fcQAccessibleSelectionInterface_selectedItem(self: pointer, selectionIndex: cint): pointer {.importc: "QAccessibleSelectionInterface_selectedItem".}
proc fcQAccessibleSelectionInterface_isSelected(self: pointer, childItem: pointer): bool {.importc: "QAccessibleSelectionInterface_isSelected".}
proc fcQAccessibleSelectionInterface_select(self: pointer, childItem: pointer): bool {.importc: "QAccessibleSelectionInterface_select".}
proc fcQAccessibleSelectionInterface_unselect(self: pointer, childItem: pointer): bool {.importc: "QAccessibleSelectionInterface_unselect".}
proc fcQAccessibleSelectionInterface_selectAll(self: pointer): bool {.importc: "QAccessibleSelectionInterface_selectAll".}
proc fcQAccessibleSelectionInterface_clear(self: pointer): bool {.importc: "QAccessibleSelectionInterface_clear".}
proc fcQAccessibleSelectionInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleSelectionInterface_vdata".}
proc fvdata_cQAccessibleSelectionInterface(self: pointer): pointer {.importc: "vdata_QAccessibleSelectionInterface".}

type cQAccessibleSelectionInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  selectedItemCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  selectedItems*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  selectedItem*: proc(self: pointer, selectionIndex: cint): pointer {.cdecl, raises: [], gcsafe.}
  isSelected*: proc(self: pointer, childItem: pointer): bool {.cdecl, raises: [], gcsafe.}
  select*: proc(self: pointer, childItem: pointer): bool {.cdecl, raises: [], gcsafe.}
  unselect*: proc(self: pointer, childItem: pointer): bool {.cdecl, raises: [], gcsafe.}
  selectAll*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  clear*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleSelectionInterface_virtualbase_selectedItem(self: pointer, selectionIndex: cint): pointer {.importc: "QAccessibleSelectionInterface_virtualbase_selectedItem".}
proc fcQAccessibleSelectionInterface_virtualbase_isSelected(self: pointer, childItem: pointer): bool {.importc: "QAccessibleSelectionInterface_virtualbase_isSelected".}
proc fcQAccessibleSelectionInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleSelectionInterface {.importc: "QAccessibleSelectionInterface_new".}
proc fcQAccessibleAttributesInterface_attributeKeys(self: pointer): struct_seaqt_array {.importc: "QAccessibleAttributesInterface_attributeKeys".}
proc fcQAccessibleAttributesInterface_attributeValue(self: pointer, key: cint): pointer {.importc: "QAccessibleAttributesInterface_attributeValue".}
proc fcQAccessibleAttributesInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleAttributesInterface_vdata".}
proc fvdata_cQAccessibleAttributesInterface(self: pointer): pointer {.importc: "vdata_QAccessibleAttributesInterface".}

type cQAccessibleAttributesInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  attributeKeys*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  attributeValue*: proc(self: pointer, key: cint): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleAttributesInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleAttributesInterface {.importc: "QAccessibleAttributesInterface_new".}
proc fcQAccessibleViewportInterface_contentSize(self: pointer): pointer {.importc: "QAccessibleViewportInterface_contentSize".}
proc fcQAccessibleViewportInterface_position(self: pointer): pointer {.importc: "QAccessibleViewportInterface_position".}
proc fcQAccessibleViewportInterface_viewportSize(self: pointer): pointer {.importc: "QAccessibleViewportInterface_viewportSize".}
proc fcQAccessibleViewportInterface_isIndexed(self: pointer): bool {.importc: "QAccessibleViewportInterface_isIndexed".}
proc fcQAccessibleViewportInterface_setPosition(self: pointer, position: pointer): void {.importc: "QAccessibleViewportInterface_setPosition".}
proc fcQAccessibleViewportInterface_vdata(self: pointer): ptr pointer {.importc: "QAccessibleViewportInterface_vdata".}
proc fvdata_cQAccessibleViewportInterface(self: pointer): pointer {.importc: "vdata_QAccessibleViewportInterface".}

type cQAccessibleViewportInterfaceVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  contentSize*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  position*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  viewportSize*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  isIndexed*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  setPosition*: proc(self: pointer, position: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleViewportInterface_new(vtbl: pointer, vdata: csize_t): ptr cQAccessibleViewportInterface {.importc: "QAccessibleViewportInterface_new".}
proc fcQAccessibleEvent_typeX(self: pointer): cint {.importc: "QAccessibleEvent_type".}
proc fcQAccessibleEvent_objectX(self: pointer): pointer {.importc: "QAccessibleEvent_object".}
proc fcQAccessibleEvent_uniqueId(self: pointer): cuint {.importc: "QAccessibleEvent_uniqueId".}
proc fcQAccessibleEvent_setChild(self: pointer, chld: cint): void {.importc: "QAccessibleEvent_setChild".}
proc fcQAccessibleEvent_child(self: pointer): cint {.importc: "QAccessibleEvent_child".}
proc fcQAccessibleEvent_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleEvent_accessibleInterface".}
proc fcQAccessibleEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleEvent_vdata".}
proc fvdata_cQAccessibleEvent(self: pointer): pointer {.importc: "vdata_QAccessibleEvent".}

type cQAccessibleEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, typ: cint): ptr cQAccessibleEvent {.importc: "QAccessibleEvent_new_obj_typ".}
proc fcQAccessibleEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, typ: cint): ptr cQAccessibleEvent {.importc: "QAccessibleEvent_new_iface_typ".}
proc fcQAccessibleStateChangeEvent_changedStates(self: pointer): pointer {.importc: "QAccessibleStateChangeEvent_changedStates".}
proc fcQAccessibleStateChangeEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleStateChangeEvent_vdata".}
proc fvdata_cQAccessibleStateChangeEvent(self: pointer): pointer {.importc: "vdata_QAccessibleStateChangeEvent".}

type cQAccessibleStateChangeEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleStateChangeEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleStateChangeEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleStateChangeEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, state: pointer): ptr cQAccessibleStateChangeEvent {.importc: "QAccessibleStateChangeEvent_new_obj_state".}
proc fcQAccessibleStateChangeEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, state: pointer): ptr cQAccessibleStateChangeEvent {.importc: "QAccessibleStateChangeEvent_new_iface_state".}
proc fcQAccessibleTextCursorEvent_setCursorPosition(self: pointer, position: cint): void {.importc: "QAccessibleTextCursorEvent_setCursorPosition".}
proc fcQAccessibleTextCursorEvent_cursorPosition(self: pointer): cint {.importc: "QAccessibleTextCursorEvent_cursorPosition".}
proc fcQAccessibleTextCursorEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextCursorEvent_vdata".}
proc fvdata_cQAccessibleTextCursorEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTextCursorEvent".}

type cQAccessibleTextCursorEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextCursorEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTextCursorEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTextCursorEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, cursorPos: cint): ptr cQAccessibleTextCursorEvent {.importc: "QAccessibleTextCursorEvent_new_obj_cursorPos".}
proc fcQAccessibleTextCursorEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, cursorPos: cint): ptr cQAccessibleTextCursorEvent {.importc: "QAccessibleTextCursorEvent_new_iface_cursorPos".}
proc fcQAccessibleTextSelectionEvent_setSelection(self: pointer, start: cint, endVal: cint): void {.importc: "QAccessibleTextSelectionEvent_setSelection".}
proc fcQAccessibleTextSelectionEvent_selectionStart(self: pointer): cint {.importc: "QAccessibleTextSelectionEvent_selectionStart".}
proc fcQAccessibleTextSelectionEvent_selectionEnd(self: pointer): cint {.importc: "QAccessibleTextSelectionEvent_selectionEnd".}
proc fcQAccessibleTextSelectionEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextSelectionEvent_vdata".}
proc fvdata_cQAccessibleTextSelectionEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTextSelectionEvent".}

type cQAccessibleTextSelectionEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextSelectionEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTextSelectionEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTextSelectionEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, start: cint, endVal: cint): ptr cQAccessibleTextSelectionEvent {.importc: "QAccessibleTextSelectionEvent_new_obj_start_end".}
proc fcQAccessibleTextSelectionEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, start: cint, endVal: cint): ptr cQAccessibleTextSelectionEvent {.importc: "QAccessibleTextSelectionEvent_new_iface_start_end".}
proc fcQAccessibleTextInsertEvent_textInserted(self: pointer): struct_seaqt_string {.importc: "QAccessibleTextInsertEvent_textInserted".}
proc fcQAccessibleTextInsertEvent_changePosition(self: pointer): cint {.importc: "QAccessibleTextInsertEvent_changePosition".}
proc fcQAccessibleTextInsertEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextInsertEvent_vdata".}
proc fvdata_cQAccessibleTextInsertEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTextInsertEvent".}

type cQAccessibleTextInsertEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextInsertEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTextInsertEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTextInsertEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, position: cint, text: struct_seaqt_string): ptr cQAccessibleTextInsertEvent {.importc: "QAccessibleTextInsertEvent_new_obj_position_text".}
proc fcQAccessibleTextInsertEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, position: cint, text: struct_seaqt_string): ptr cQAccessibleTextInsertEvent {.importc: "QAccessibleTextInsertEvent_new_iface_position_text".}
proc fcQAccessibleTextRemoveEvent_textRemoved(self: pointer): struct_seaqt_string {.importc: "QAccessibleTextRemoveEvent_textRemoved".}
proc fcQAccessibleTextRemoveEvent_changePosition(self: pointer): cint {.importc: "QAccessibleTextRemoveEvent_changePosition".}
proc fcQAccessibleTextRemoveEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextRemoveEvent_vdata".}
proc fvdata_cQAccessibleTextRemoveEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTextRemoveEvent".}

type cQAccessibleTextRemoveEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextRemoveEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTextRemoveEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTextRemoveEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, position: cint, text: struct_seaqt_string): ptr cQAccessibleTextRemoveEvent {.importc: "QAccessibleTextRemoveEvent_new_obj_position_text".}
proc fcQAccessibleTextRemoveEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, position: cint, text: struct_seaqt_string): ptr cQAccessibleTextRemoveEvent {.importc: "QAccessibleTextRemoveEvent_new_iface_position_text".}
proc fcQAccessibleTextUpdateEvent_textRemoved(self: pointer): struct_seaqt_string {.importc: "QAccessibleTextUpdateEvent_textRemoved".}
proc fcQAccessibleTextUpdateEvent_textInserted(self: pointer): struct_seaqt_string {.importc: "QAccessibleTextUpdateEvent_textInserted".}
proc fcQAccessibleTextUpdateEvent_changePosition(self: pointer): cint {.importc: "QAccessibleTextUpdateEvent_changePosition".}
proc fcQAccessibleTextUpdateEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTextUpdateEvent_vdata".}
proc fvdata_cQAccessibleTextUpdateEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTextUpdateEvent".}

type cQAccessibleTextUpdateEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTextUpdateEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTextUpdateEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTextUpdateEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, position: cint, oldText: struct_seaqt_string, text: struct_seaqt_string): ptr cQAccessibleTextUpdateEvent {.importc: "QAccessibleTextUpdateEvent_new_obj_position_oldText_text".}
proc fcQAccessibleTextUpdateEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, position: cint, oldText: struct_seaqt_string, text: struct_seaqt_string): ptr cQAccessibleTextUpdateEvent {.importc: "QAccessibleTextUpdateEvent_new_iface_position_oldText_text".}
proc fcQAccessibleValueChangeEvent_setValue(self: pointer, val: pointer): void {.importc: "QAccessibleValueChangeEvent_setValue".}
proc fcQAccessibleValueChangeEvent_value(self: pointer): pointer {.importc: "QAccessibleValueChangeEvent_value".}
proc fcQAccessibleValueChangeEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleValueChangeEvent_vdata".}
proc fvdata_cQAccessibleValueChangeEvent(self: pointer): pointer {.importc: "vdata_QAccessibleValueChangeEvent".}

type cQAccessibleValueChangeEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleValueChangeEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleValueChangeEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleValueChangeEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, val: pointer): ptr cQAccessibleValueChangeEvent {.importc: "QAccessibleValueChangeEvent_new_obj_val".}
proc fcQAccessibleValueChangeEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, val: pointer): ptr cQAccessibleValueChangeEvent {.importc: "QAccessibleValueChangeEvent_new_iface_val".}
proc fcQAccessibleTableModelChangeEvent_setModelChangeType(self: pointer, changeType: cint): void {.importc: "QAccessibleTableModelChangeEvent_setModelChangeType".}
proc fcQAccessibleTableModelChangeEvent_modelChangeType(self: pointer): cint {.importc: "QAccessibleTableModelChangeEvent_modelChangeType".}
proc fcQAccessibleTableModelChangeEvent_setFirstRow(self: pointer, row: cint): void {.importc: "QAccessibleTableModelChangeEvent_setFirstRow".}
proc fcQAccessibleTableModelChangeEvent_setFirstColumn(self: pointer, col: cint): void {.importc: "QAccessibleTableModelChangeEvent_setFirstColumn".}
proc fcQAccessibleTableModelChangeEvent_setLastRow(self: pointer, row: cint): void {.importc: "QAccessibleTableModelChangeEvent_setLastRow".}
proc fcQAccessibleTableModelChangeEvent_setLastColumn(self: pointer, col: cint): void {.importc: "QAccessibleTableModelChangeEvent_setLastColumn".}
proc fcQAccessibleTableModelChangeEvent_firstRow(self: pointer): cint {.importc: "QAccessibleTableModelChangeEvent_firstRow".}
proc fcQAccessibleTableModelChangeEvent_firstColumn(self: pointer): cint {.importc: "QAccessibleTableModelChangeEvent_firstColumn".}
proc fcQAccessibleTableModelChangeEvent_lastRow(self: pointer): cint {.importc: "QAccessibleTableModelChangeEvent_lastRow".}
proc fcQAccessibleTableModelChangeEvent_lastColumn(self: pointer): cint {.importc: "QAccessibleTableModelChangeEvent_lastColumn".}
proc fcQAccessibleTableModelChangeEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleTableModelChangeEvent_vdata".}
proc fvdata_cQAccessibleTableModelChangeEvent(self: pointer): pointer {.importc: "vdata_QAccessibleTableModelChangeEvent".}

type cQAccessibleTableModelChangeEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleTableModelChangeEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleTableModelChangeEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleTableModelChangeEvent_new(vtbl: pointer, vdata: csize_t, obj: pointer, changeType: cint): ptr cQAccessibleTableModelChangeEvent {.importc: "QAccessibleTableModelChangeEvent_new_obj_changeType".}
proc fcQAccessibleTableModelChangeEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, changeType: cint): ptr cQAccessibleTableModelChangeEvent {.importc: "QAccessibleTableModelChangeEvent_new_iface_changeType".}
proc fcQAccessibleAnnouncementEvent_message(self: pointer): struct_seaqt_string {.importc: "QAccessibleAnnouncementEvent_message".}
proc fcQAccessibleAnnouncementEvent_politeness(self: pointer): cint {.importc: "QAccessibleAnnouncementEvent_politeness".}
proc fcQAccessibleAnnouncementEvent_setPoliteness(self: pointer, politeness: cint): void {.importc: "QAccessibleAnnouncementEvent_setPoliteness".}
proc fcQAccessibleAnnouncementEvent_vdata(self: pointer): ptr pointer {.importc: "QAccessibleAnnouncementEvent_vdata".}
proc fvdata_cQAccessibleAnnouncementEvent(self: pointer): pointer {.importc: "vdata_QAccessibleAnnouncementEvent".}

type cQAccessibleAnnouncementEventVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  accessibleInterface*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
proc fcQAccessibleAnnouncementEvent_virtualbase_accessibleInterface(self: pointer): pointer {.importc: "QAccessibleAnnouncementEvent_virtualbase_accessibleInterface".}
proc fcQAccessibleAnnouncementEvent_new(vtbl: pointer, vdata: csize_t, objectVal: pointer, message: struct_seaqt_string): ptr cQAccessibleAnnouncementEvent {.importc: "QAccessibleAnnouncementEvent_new_object_message".}
proc fcQAccessibleAnnouncementEvent_new2(vtbl: pointer, vdata: csize_t, iface: pointer, message: struct_seaqt_string): ptr cQAccessibleAnnouncementEvent {.importc: "QAccessibleAnnouncementEvent_new_iface_message".}

proc isValid*(self: gen_qaccessible_types.QAccessibleInterface): bool =
  fcQAccessibleInterface_isValid(self.h)

proc objectX*(self: gen_qaccessible_types.QAccessibleInterface): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAccessibleInterface_objectX(self.h), owned: false)

proc window*(self: gen_qaccessible_types.QAccessibleInterface): gen_qwindow_types.QWindow =
  gen_qwindow_types.QWindow(h: fcQAccessibleInterface_window(self.h), owned: false)

proc focusChild*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleInterface_focusChild(self.h), owned: false)

proc childAt*(self: gen_qaccessible_types.QAccessibleInterface, x: cint, y: cint): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleInterface_childAt(self.h, x, y), owned: false)

proc parent*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleInterface_parent(self.h), owned: false)

proc child*(self: gen_qaccessible_types.QAccessibleInterface, index: cint): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleInterface_child(self.h, index), owned: false)

proc childCount*(self: gen_qaccessible_types.QAccessibleInterface): cint =
  fcQAccessibleInterface_childCount(self.h)

proc indexOfChild*(self: gen_qaccessible_types.QAccessibleInterface, param1: gen_qaccessible_types.QAccessibleInterface): cint =
  fcQAccessibleInterface_indexOfChild(self.h, param1.h)

proc text*(self: gen_qaccessible_types.QAccessibleInterface, t: cint): string =
  let v_ms = fcQAccessibleInterface_text(self.h, cint(t))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setText*(self: gen_qaccessible_types.QAccessibleInterface, t: cint, text: openArray[char]): void =
  fcQAccessibleInterface_setText(self.h, cint(t), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc rect*(self: gen_qaccessible_types.QAccessibleInterface): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQAccessibleInterface_rect(self.h), owned: true)

proc role*(self: gen_qaccessible_types.QAccessibleInterface): cint =
  cint(fcQAccessibleInterface_role(self.h))

proc state*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_base_types.QAccessibleState =
  gen_qaccessible_base_types.QAccessibleState(h: fcQAccessibleInterface_state(self.h), owned: true)

proc foregroundColor*(self: gen_qaccessible_types.QAccessibleInterface): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQAccessibleInterface_foregroundColor(self.h), owned: true)

proc backgroundColor*(self: gen_qaccessible_types.QAccessibleInterface): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQAccessibleInterface_backgroundColor(self.h), owned: true)

proc textInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleTextInterface =
  gen_qaccessible_types.QAccessibleTextInterface(h: fcQAccessibleInterface_textInterface(self.h), owned: false)

proc editableTextInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleEditableTextInterface =
  gen_qaccessible_types.QAccessibleEditableTextInterface(h: fcQAccessibleInterface_editableTextInterface(self.h), owned: false)

proc valueInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleValueInterface =
  gen_qaccessible_types.QAccessibleValueInterface(h: fcQAccessibleInterface_valueInterface(self.h), owned: false)

proc actionInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleActionInterface =
  gen_qaccessible_types.QAccessibleActionInterface(h: fcQAccessibleInterface_actionInterface(self.h), owned: false)

proc imageInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleImageInterface =
  gen_qaccessible_types.QAccessibleImageInterface(h: fcQAccessibleInterface_imageInterface(self.h), owned: false)

proc tableInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleTableInterface =
  gen_qaccessible_types.QAccessibleTableInterface(h: fcQAccessibleInterface_tableInterface(self.h), owned: false)

proc tableCellInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleTableCellInterface =
  gen_qaccessible_types.QAccessibleTableCellInterface(h: fcQAccessibleInterface_tableCellInterface(self.h), owned: false)

proc hyperlinkInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleHyperlinkInterface =
  gen_qaccessible_types.QAccessibleHyperlinkInterface(h: fcQAccessibleInterface_hyperlinkInterface(self.h), owned: false)

proc selectionInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleSelectionInterface =
  gen_qaccessible_types.QAccessibleSelectionInterface(h: fcQAccessibleInterface_selectionInterface(self.h), owned: false)

proc attributesInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleAttributesInterface =
  gen_qaccessible_types.QAccessibleAttributesInterface(h: fcQAccessibleInterface_attributesInterface(self.h), owned: false)

proc viewportInterface*(self: gen_qaccessible_types.QAccessibleInterface): gen_qaccessible_types.QAccessibleViewportInterface =
  gen_qaccessible_types.QAccessibleViewportInterface(h: fcQAccessibleInterface_viewportInterface(self.h), owned: false)

proc virtualHook*(self: gen_qaccessible_types.QAccessibleInterface, id: cint, data: pointer): void =
  fcQAccessibleInterface_virtualHook(self.h, id, data)

proc interfaceCast*(self: gen_qaccessible_types.QAccessibleInterface, param1: cint): pointer =
  fcQAccessibleInterface_interfaceCast(self.h, cint(param1))

proc selection*(self: gen_qaccessible_types.QAccessibleTextInterface, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void =
  fcQAccessibleTextInterface_selection(self.h, selectionIndex, startOffset, endOffset)

proc selectionCount*(self: gen_qaccessible_types.QAccessibleTextInterface): cint =
  fcQAccessibleTextInterface_selectionCount(self.h)

proc addSelection*(self: gen_qaccessible_types.QAccessibleTextInterface, startOffset: cint, endOffset: cint): void =
  fcQAccessibleTextInterface_addSelection(self.h, startOffset, endOffset)

proc removeSelection*(self: gen_qaccessible_types.QAccessibleTextInterface, selectionIndex: cint): void =
  fcQAccessibleTextInterface_removeSelection(self.h, selectionIndex)

proc setSelection*(self: gen_qaccessible_types.QAccessibleTextInterface, selectionIndex: cint, startOffset: cint, endOffset: cint): void =
  fcQAccessibleTextInterface_setSelection(self.h, selectionIndex, startOffset, endOffset)

proc cursorPosition*(self: gen_qaccessible_types.QAccessibleTextInterface): cint =
  fcQAccessibleTextInterface_cursorPosition(self.h)

proc setCursorPosition*(self: gen_qaccessible_types.QAccessibleTextInterface, position: cint): void =
  fcQAccessibleTextInterface_setCursorPosition(self.h, position)

proc text*(self: gen_qaccessible_types.QAccessibleTextInterface, startOffset: cint, endOffset: cint): string =
  let v_ms = fcQAccessibleTextInterface_text(self.h, startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc textBeforeOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_textBeforeOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc textAfterOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_textAfterOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc textAtOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_textAtOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc characterCount*(self: gen_qaccessible_types.QAccessibleTextInterface): cint =
  fcQAccessibleTextInterface_characterCount(self.h)

proc characterRect*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQAccessibleTextInterface_characterRect(self.h, offset), owned: true)

proc offsetAtPoint*(self: gen_qaccessible_types.QAccessibleTextInterface, point: gen_qpoint_types.QPoint): cint =
  fcQAccessibleTextInterface_offsetAtPoint(self.h, point.h)

proc scrollToSubstring*(self: gen_qaccessible_types.QAccessibleTextInterface, startIndex: cint, endIndex: cint): void =
  fcQAccessibleTextInterface_scrollToSubstring(self.h, startIndex, endIndex)

proc attributes*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_attributes(self.h, offset, startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

type QAccessibleTextInterfaceselectionProc* = proc(self: QAccessibleTextInterface, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfaceselectionCountProc* = proc(self: QAccessibleTextInterface): cint {.raises: [], gcsafe.}
type QAccessibleTextInterfaceaddSelectionProc* = proc(self: QAccessibleTextInterface, startOffset: cint, endOffset: cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfaceremoveSelectionProc* = proc(self: QAccessibleTextInterface, selectionIndex: cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfacesetSelectionProc* = proc(self: QAccessibleTextInterface, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfacecursorPositionProc* = proc(self: QAccessibleTextInterface): cint {.raises: [], gcsafe.}
type QAccessibleTextInterfacesetCursorPositionProc* = proc(self: QAccessibleTextInterface, position: cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfacetextProc* = proc(self: QAccessibleTextInterface, startOffset: cint, endOffset: cint): string {.raises: [], gcsafe.}
type QAccessibleTextInterfacetextBeforeOffsetProc* = proc(self: QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.raises: [], gcsafe.}
type QAccessibleTextInterfacetextAfterOffsetProc* = proc(self: QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.raises: [], gcsafe.}
type QAccessibleTextInterfacetextAtOffsetProc* = proc(self: QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.raises: [], gcsafe.}
type QAccessibleTextInterfacecharacterCountProc* = proc(self: QAccessibleTextInterface): cint {.raises: [], gcsafe.}
type QAccessibleTextInterfacecharacterRectProc* = proc(self: QAccessibleTextInterface, offset: cint): gen_qrect_types.QRect {.raises: [], gcsafe.}
type QAccessibleTextInterfaceoffsetAtPointProc* = proc(self: QAccessibleTextInterface, point: gen_qpoint_types.QPoint): cint {.raises: [], gcsafe.}
type QAccessibleTextInterfacescrollToSubstringProc* = proc(self: QAccessibleTextInterface, startIndex: cint, endIndex: cint): void {.raises: [], gcsafe.}
type QAccessibleTextInterfaceattributesProc* = proc(self: QAccessibleTextInterface, offset: cint, startOffset: ptr cint, endOffset: ptr cint): string {.raises: [], gcsafe.}

type QAccessibleTextInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextInterfaceVTable
  selection*: QAccessibleTextInterfaceselectionProc
  selectionCount*: QAccessibleTextInterfaceselectionCountProc
  addSelection*: QAccessibleTextInterfaceaddSelectionProc
  removeSelection*: QAccessibleTextInterfaceremoveSelectionProc
  setSelection*: QAccessibleTextInterfacesetSelectionProc
  cursorPosition*: QAccessibleTextInterfacecursorPositionProc
  setCursorPosition*: QAccessibleTextInterfacesetCursorPositionProc
  text*: QAccessibleTextInterfacetextProc
  textBeforeOffset*: QAccessibleTextInterfacetextBeforeOffsetProc
  textAfterOffset*: QAccessibleTextInterfacetextAfterOffsetProc
  textAtOffset*: QAccessibleTextInterfacetextAtOffsetProc
  characterCount*: QAccessibleTextInterfacecharacterCountProc
  characterRect*: QAccessibleTextInterfacecharacterRectProc
  offsetAtPoint*: QAccessibleTextInterfaceoffsetAtPointProc
  scrollToSubstring*: QAccessibleTextInterfacescrollToSubstringProc
  attributes*: QAccessibleTextInterfaceattributesProc

proc QAccessibleTextInterfacetextBeforeOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_virtualbase_textBeforeOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc QAccessibleTextInterfacetextAfterOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_virtualbase_textAfterOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc QAccessibleTextInterfacetextAtOffset*(self: gen_qaccessible_types.QAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string =
  let v_ms = fcQAccessibleTextInterface_virtualbase_textAtOffset(self.h, offset, cint(boundaryType), startOffset, endOffset)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret


proc fcQAccessibleTextInterface_vtable_callback_selection(self: pointer, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = selectionIndex
  let slotval2 = startOffset
  let slotval3 = endOffset
  vtbl[].selection(self, slotval1, slotval2, slotval3)

proc fcQAccessibleTextInterface_vtable_callback_selectionCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  var virtualReturn = vtbl[].selectionCount(self)
  virtualReturn

proc fcQAccessibleTextInterface_vtable_callback_addSelection(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = startOffset
  let slotval2 = endOffset
  vtbl[].addSelection(self, slotval1, slotval2)

proc fcQAccessibleTextInterface_vtable_callback_removeSelection(self: pointer, selectionIndex: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = selectionIndex
  vtbl[].removeSelection(self, slotval1)

proc fcQAccessibleTextInterface_vtable_callback_setSelection(self: pointer, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = selectionIndex
  let slotval2 = startOffset
  let slotval3 = endOffset
  vtbl[].setSelection(self, slotval1, slotval2, slotval3)

proc fcQAccessibleTextInterface_vtable_callback_cursorPosition(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  var virtualReturn = vtbl[].cursorPosition(self)
  virtualReturn

proc fcQAccessibleTextInterface_vtable_callback_setCursorPosition(self: pointer, position: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = position
  vtbl[].setCursorPosition(self, slotval1)

proc fcQAccessibleTextInterface_vtable_callback_text(self: pointer, startOffset: cint, endOffset: cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = startOffset
  let slotval2 = endOffset
  var virtualReturn = vtbl[].text(self, slotval1, slotval2)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_vtable_callback_textBeforeOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = vtbl[].textBeforeOffset(self, slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_vtable_callback_textAfterOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = vtbl[].textAfterOffset(self, slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_vtable_callback_textAtOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = vtbl[].textAtOffset(self, slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_vtable_callback_characterCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  var virtualReturn = vtbl[].characterCount(self)
  virtualReturn

proc fcQAccessibleTextInterface_vtable_callback_characterRect(self: pointer, offset: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = offset
  var virtualReturn = vtbl[].characterRect(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTextInterface_vtable_callback_offsetAtPoint(self: pointer, point: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: point, owned: false)
  var virtualReturn = vtbl[].offsetAtPoint(self, slotval1)
  virtualReturn

proc fcQAccessibleTextInterface_vtable_callback_scrollToSubstring(self: pointer, startIndex: cint, endIndex: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = startIndex
  let slotval2 = endIndex
  vtbl[].scrollToSubstring(self, slotval1, slotval2)

proc fcQAccessibleTextInterface_vtable_callback_attributes(self: pointer, offset: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
  let self = QAccessibleTextInterface(h: self)
  let slotval1 = offset
  let slotval2 = startOffset
  let slotval3 = endOffset
  var virtualReturn = vtbl[].attributes(self, slotval1, slotval2, slotval3)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

type VirtualQAccessibleTextInterface* {.inheritable.} = ref object of QAccessibleTextInterface
  vtbl*: cQAccessibleTextInterfaceVTable

method selection*(self: VirtualQAccessibleTextInterface, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.selection")
method selectionCount*(self: VirtualQAccessibleTextInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.selectionCount")
method addSelection*(self: VirtualQAccessibleTextInterface, startOffset: cint, endOffset: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.addSelection")
method removeSelection*(self: VirtualQAccessibleTextInterface, selectionIndex: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.removeSelection")
method setSelection*(self: VirtualQAccessibleTextInterface, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.setSelection")
method cursorPosition*(self: VirtualQAccessibleTextInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.cursorPosition")
method setCursorPosition*(self: VirtualQAccessibleTextInterface, position: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.setCursorPosition")
method text*(self: VirtualQAccessibleTextInterface, startOffset: cint, endOffset: cint): string {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.text")
method textBeforeOffset*(self: VirtualQAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.base.} =
  QAccessibleTextInterfacetextBeforeOffset(self[], offset, boundaryType, startOffset, endOffset)
method textAfterOffset*(self: VirtualQAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.base.} =
  QAccessibleTextInterfacetextAfterOffset(self[], offset, boundaryType, startOffset, endOffset)
method textAtOffset*(self: VirtualQAccessibleTextInterface, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): string {.base.} =
  QAccessibleTextInterfacetextAtOffset(self[], offset, boundaryType, startOffset, endOffset)
method characterCount*(self: VirtualQAccessibleTextInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.characterCount")
method characterRect*(self: VirtualQAccessibleTextInterface, offset: cint): gen_qrect_types.QRect {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.characterRect")
method offsetAtPoint*(self: VirtualQAccessibleTextInterface, point: gen_qpoint_types.QPoint): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.offsetAtPoint")
method scrollToSubstring*(self: VirtualQAccessibleTextInterface, startIndex: cint, endIndex: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.scrollToSubstring")
method attributes*(self: VirtualQAccessibleTextInterface, offset: cint, startOffset: ptr cint, endOffset: ptr cint): string {.base.} =
  raiseAssert("missing implementation of QAccessibleTextInterface.attributes")

proc fcQAccessibleTextInterface_method_callback_selection(self: pointer, selectionIndex: cint, startOffset: ptr cint, endOffset: ptr cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = selectionIndex
  let slotval2 = startOffset
  let slotval3 = endOffset
  inst.selection(slotval1, slotval2, slotval3)

proc fcQAccessibleTextInterface_method_callback_selectionCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  var virtualReturn = inst.selectionCount()
  virtualReturn

proc fcQAccessibleTextInterface_method_callback_addSelection(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = startOffset
  let slotval2 = endOffset
  inst.addSelection(slotval1, slotval2)

proc fcQAccessibleTextInterface_method_callback_removeSelection(self: pointer, selectionIndex: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = selectionIndex
  inst.removeSelection(slotval1)

proc fcQAccessibleTextInterface_method_callback_setSelection(self: pointer, selectionIndex: cint, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = selectionIndex
  let slotval2 = startOffset
  let slotval3 = endOffset
  inst.setSelection(slotval1, slotval2, slotval3)

proc fcQAccessibleTextInterface_method_callback_cursorPosition(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  var virtualReturn = inst.cursorPosition()
  virtualReturn

proc fcQAccessibleTextInterface_method_callback_setCursorPosition(self: pointer, position: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = position
  inst.setCursorPosition(slotval1)

proc fcQAccessibleTextInterface_method_callback_text(self: pointer, startOffset: cint, endOffset: cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = startOffset
  let slotval2 = endOffset
  var virtualReturn = inst.text(slotval1, slotval2)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_method_callback_textBeforeOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = inst.textBeforeOffset(slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_method_callback_textAfterOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = inst.textAfterOffset(slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_method_callback_textAtOffset(self: pointer, offset: cint, boundaryType: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = offset
  let slotval2 = cint(boundaryType)
  let slotval3 = startOffset
  let slotval4 = endOffset
  var virtualReturn = inst.textAtOffset(slotval1, slotval2, slotval3, slotval4)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTextInterface_method_callback_characterCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  var virtualReturn = inst.characterCount()
  virtualReturn

proc fcQAccessibleTextInterface_method_callback_characterRect(self: pointer, offset: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = offset
  var virtualReturn = inst.characterRect(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTextInterface_method_callback_offsetAtPoint(self: pointer, point: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: point, owned: false)
  var virtualReturn = inst.offsetAtPoint(slotval1)
  virtualReturn

proc fcQAccessibleTextInterface_method_callback_scrollToSubstring(self: pointer, startIndex: cint, endIndex: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = startIndex
  let slotval2 = endIndex
  inst.scrollToSubstring(slotval1, slotval2)

proc fcQAccessibleTextInterface_method_callback_attributes(self: pointer, offset: cint, startOffset: ptr cint, endOffset: ptr cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInterface](fcQAccessibleTextInterface_vdata(self)[])
  let slotval1 = offset
  let slotval2 = startOffset
  let slotval3 = endOffset
  var virtualReturn = inst.attributes(slotval1, slotval2, slotval3)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))


proc create*(T: type gen_qaccessible_types.QAccessibleTextInterface,
    vtbl: ref QAccessibleTextInterfaceVTable = nil): gen_qaccessible_types.QAccessibleTextInterface =
  let vtbl = if vtbl == nil: new QAccessibleTextInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextInterfaceVTable](fcQAccessibleTextInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].selection):
    vtbl[].vtbl.selection = fcQAccessibleTextInterface_vtable_callback_selection
  if not isNil(vtbl[].selectionCount):
    vtbl[].vtbl.selectionCount = fcQAccessibleTextInterface_vtable_callback_selectionCount
  if not isNil(vtbl[].addSelection):
    vtbl[].vtbl.addSelection = fcQAccessibleTextInterface_vtable_callback_addSelection
  if not isNil(vtbl[].removeSelection):
    vtbl[].vtbl.removeSelection = fcQAccessibleTextInterface_vtable_callback_removeSelection
  if not isNil(vtbl[].setSelection):
    vtbl[].vtbl.setSelection = fcQAccessibleTextInterface_vtable_callback_setSelection
  if not isNil(vtbl[].cursorPosition):
    vtbl[].vtbl.cursorPosition = fcQAccessibleTextInterface_vtable_callback_cursorPosition
  if not isNil(vtbl[].setCursorPosition):
    vtbl[].vtbl.setCursorPosition = fcQAccessibleTextInterface_vtable_callback_setCursorPosition
  if not isNil(vtbl[].text):
    vtbl[].vtbl.text = fcQAccessibleTextInterface_vtable_callback_text
  if not isNil(vtbl[].textBeforeOffset):
    vtbl[].vtbl.textBeforeOffset = fcQAccessibleTextInterface_vtable_callback_textBeforeOffset
  if not isNil(vtbl[].textAfterOffset):
    vtbl[].vtbl.textAfterOffset = fcQAccessibleTextInterface_vtable_callback_textAfterOffset
  if not isNil(vtbl[].textAtOffset):
    vtbl[].vtbl.textAtOffset = fcQAccessibleTextInterface_vtable_callback_textAtOffset
  if not isNil(vtbl[].characterCount):
    vtbl[].vtbl.characterCount = fcQAccessibleTextInterface_vtable_callback_characterCount
  if not isNil(vtbl[].characterRect):
    vtbl[].vtbl.characterRect = fcQAccessibleTextInterface_vtable_callback_characterRect
  if not isNil(vtbl[].offsetAtPoint):
    vtbl[].vtbl.offsetAtPoint = fcQAccessibleTextInterface_vtable_callback_offsetAtPoint
  if not isNil(vtbl[].scrollToSubstring):
    vtbl[].vtbl.scrollToSubstring = fcQAccessibleTextInterface_vtable_callback_scrollToSubstring
  if not isNil(vtbl[].attributes):
    vtbl[].vtbl.attributes = fcQAccessibleTextInterface_vtable_callback_attributes
  let tmp = gen_qaccessible_types.QAccessibleTextInterface(h: fcQAccessibleTextInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleTextInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextInterface_mvtbl = cQAccessibleTextInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextInterface()[])](self.fcQAccessibleTextInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  selection: fcQAccessibleTextInterface_method_callback_selection,
  selectionCount: fcQAccessibleTextInterface_method_callback_selectionCount,
  addSelection: fcQAccessibleTextInterface_method_callback_addSelection,
  removeSelection: fcQAccessibleTextInterface_method_callback_removeSelection,
  setSelection: fcQAccessibleTextInterface_method_callback_setSelection,
  cursorPosition: fcQAccessibleTextInterface_method_callback_cursorPosition,
  setCursorPosition: fcQAccessibleTextInterface_method_callback_setCursorPosition,
  text: fcQAccessibleTextInterface_method_callback_text,
  textBeforeOffset: fcQAccessibleTextInterface_method_callback_textBeforeOffset,
  textAfterOffset: fcQAccessibleTextInterface_method_callback_textAfterOffset,
  textAtOffset: fcQAccessibleTextInterface_method_callback_textAtOffset,
  characterCount: fcQAccessibleTextInterface_method_callback_characterCount,
  characterRect: fcQAccessibleTextInterface_method_callback_characterRect,
  offsetAtPoint: fcQAccessibleTextInterface_method_callback_offsetAtPoint,
  scrollToSubstring: fcQAccessibleTextInterface_method_callback_scrollToSubstring,
  attributes: fcQAccessibleTextInterface_method_callback_attributes,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextInterface,
    inst: VirtualQAccessibleTextInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextInterface_new(addr(cQAccessibleTextInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleTextInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc deleteText*(self: gen_qaccessible_types.QAccessibleEditableTextInterface, startOffset: cint, endOffset: cint): void =
  fcQAccessibleEditableTextInterface_deleteText(self.h, startOffset, endOffset)

proc insertText*(self: gen_qaccessible_types.QAccessibleEditableTextInterface, offset: cint, text: openArray[char]): void =
  fcQAccessibleEditableTextInterface_insertText(self.h, offset, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc replaceText*(self: gen_qaccessible_types.QAccessibleEditableTextInterface, startOffset: cint, endOffset: cint, text: openArray[char]): void =
  fcQAccessibleEditableTextInterface_replaceText(self.h, startOffset, endOffset, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

type QAccessibleEditableTextInterfacedeleteTextProc* = proc(self: QAccessibleEditableTextInterface, startOffset: cint, endOffset: cint): void {.raises: [], gcsafe.}
type QAccessibleEditableTextInterfaceinsertTextProc* = proc(self: QAccessibleEditableTextInterface, offset: cint, text: openArray[char]): void {.raises: [], gcsafe.}
type QAccessibleEditableTextInterfacereplaceTextProc* = proc(self: QAccessibleEditableTextInterface, startOffset: cint, endOffset: cint, text: openArray[char]): void {.raises: [], gcsafe.}

type QAccessibleEditableTextInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleEditableTextInterfaceVTable
  deleteText*: QAccessibleEditableTextInterfacedeleteTextProc
  insertText*: QAccessibleEditableTextInterfaceinsertTextProc
  replaceText*: QAccessibleEditableTextInterfacereplaceTextProc


proc fcQAccessibleEditableTextInterface_vtable_callback_deleteText(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleEditableTextInterfaceVTable](fcQAccessibleEditableTextInterface_vdata(self)[])
  let self = QAccessibleEditableTextInterface(h: self)
  let slotval1 = startOffset
  let slotval2 = endOffset
  vtbl[].deleteText(self, slotval1, slotval2)

proc fcQAccessibleEditableTextInterface_vtable_callback_insertText(self: pointer, offset: cint, text: struct_seaqt_string): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleEditableTextInterfaceVTable](fcQAccessibleEditableTextInterface_vdata(self)[])
  let self = QAccessibleEditableTextInterface(h: self)
  let slotval1 = offset
  let vtext_ms = text
  let vtextx_ret = string.fromBytes(vtext_ms)
  c_free(vtext_ms.data)
  let slotval2 = vtextx_ret
  vtbl[].insertText(self, slotval1, slotval2)

proc fcQAccessibleEditableTextInterface_vtable_callback_replaceText(self: pointer, startOffset: cint, endOffset: cint, text: struct_seaqt_string): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleEditableTextInterfaceVTable](fcQAccessibleEditableTextInterface_vdata(self)[])
  let self = QAccessibleEditableTextInterface(h: self)
  let slotval1 = startOffset
  let slotval2 = endOffset
  let vtext_ms = text
  let vtextx_ret = string.fromBytes(vtext_ms)
  c_free(vtext_ms.data)
  let slotval3 = vtextx_ret
  vtbl[].replaceText(self, slotval1, slotval2, slotval3)

type VirtualQAccessibleEditableTextInterface* {.inheritable.} = ref object of QAccessibleEditableTextInterface
  vtbl*: cQAccessibleEditableTextInterfaceVTable

method deleteText*(self: VirtualQAccessibleEditableTextInterface, startOffset: cint, endOffset: cint): void {.base.} =
  raiseAssert("missing implementation of QAccessibleEditableTextInterface.deleteText")
method insertText*(self: VirtualQAccessibleEditableTextInterface, offset: cint, text: openArray[char]): void {.base.} =
  raiseAssert("missing implementation of QAccessibleEditableTextInterface.insertText")
method replaceText*(self: VirtualQAccessibleEditableTextInterface, startOffset: cint, endOffset: cint, text: openArray[char]): void {.base.} =
  raiseAssert("missing implementation of QAccessibleEditableTextInterface.replaceText")

proc fcQAccessibleEditableTextInterface_method_callback_deleteText(self: pointer, startOffset: cint, endOffset: cint): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleEditableTextInterface](fcQAccessibleEditableTextInterface_vdata(self)[])
  let slotval1 = startOffset
  let slotval2 = endOffset
  inst.deleteText(slotval1, slotval2)

proc fcQAccessibleEditableTextInterface_method_callback_insertText(self: pointer, offset: cint, text: struct_seaqt_string): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleEditableTextInterface](fcQAccessibleEditableTextInterface_vdata(self)[])
  let slotval1 = offset
  let vtext_ms = text
  let vtextx_ret = string.fromBytes(vtext_ms)
  c_free(vtext_ms.data)
  let slotval2 = vtextx_ret
  inst.insertText(slotval1, slotval2)

proc fcQAccessibleEditableTextInterface_method_callback_replaceText(self: pointer, startOffset: cint, endOffset: cint, text: struct_seaqt_string): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleEditableTextInterface](fcQAccessibleEditableTextInterface_vdata(self)[])
  let slotval1 = startOffset
  let slotval2 = endOffset
  let vtext_ms = text
  let vtextx_ret = string.fromBytes(vtext_ms)
  c_free(vtext_ms.data)
  let slotval3 = vtextx_ret
  inst.replaceText(slotval1, slotval2, slotval3)


proc create*(T: type gen_qaccessible_types.QAccessibleEditableTextInterface,
    vtbl: ref QAccessibleEditableTextInterfaceVTable = nil): gen_qaccessible_types.QAccessibleEditableTextInterface =
  let vtbl = if vtbl == nil: new QAccessibleEditableTextInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleEditableTextInterfaceVTable](fcQAccessibleEditableTextInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].deleteText):
    vtbl[].vtbl.deleteText = fcQAccessibleEditableTextInterface_vtable_callback_deleteText
  if not isNil(vtbl[].insertText):
    vtbl[].vtbl.insertText = fcQAccessibleEditableTextInterface_vtable_callback_insertText
  if not isNil(vtbl[].replaceText):
    vtbl[].vtbl.replaceText = fcQAccessibleEditableTextInterface_vtable_callback_replaceText
  let tmp = gen_qaccessible_types.QAccessibleEditableTextInterface(h: fcQAccessibleEditableTextInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleEditableTextInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleEditableTextInterface_mvtbl = cQAccessibleEditableTextInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleEditableTextInterface()[])](self.fcQAccessibleEditableTextInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  deleteText: fcQAccessibleEditableTextInterface_method_callback_deleteText,
  insertText: fcQAccessibleEditableTextInterface_method_callback_insertText,
  replaceText: fcQAccessibleEditableTextInterface_method_callback_replaceText,
)
proc create*(T: type gen_qaccessible_types.QAccessibleEditableTextInterface,
    inst: VirtualQAccessibleEditableTextInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleEditableTextInterface_new(addr(cQAccessibleEditableTextInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleEditableTextInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc currentValue*(self: gen_qaccessible_types.QAccessibleValueInterface): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleValueInterface_currentValue(self.h), owned: true)

proc setCurrentValue*(self: gen_qaccessible_types.QAccessibleValueInterface, value: gen_qvariant_types.QVariant): void =
  fcQAccessibleValueInterface_setCurrentValue(self.h, value.h)

proc maximumValue*(self: gen_qaccessible_types.QAccessibleValueInterface): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleValueInterface_maximumValue(self.h), owned: true)

proc minimumValue*(self: gen_qaccessible_types.QAccessibleValueInterface): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleValueInterface_minimumValue(self.h), owned: true)

proc minimumStepSize*(self: gen_qaccessible_types.QAccessibleValueInterface): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleValueInterface_minimumStepSize(self.h), owned: true)

type QAccessibleValueInterfacecurrentValueProc* = proc(self: QAccessibleValueInterface): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QAccessibleValueInterfacesetCurrentValueProc* = proc(self: QAccessibleValueInterface, value: gen_qvariant_types.QVariant): void {.raises: [], gcsafe.}
type QAccessibleValueInterfacemaximumValueProc* = proc(self: QAccessibleValueInterface): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QAccessibleValueInterfaceminimumValueProc* = proc(self: QAccessibleValueInterface): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QAccessibleValueInterfaceminimumStepSizeProc* = proc(self: QAccessibleValueInterface): gen_qvariant_types.QVariant {.raises: [], gcsafe.}

type QAccessibleValueInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleValueInterfaceVTable
  currentValue*: QAccessibleValueInterfacecurrentValueProc
  setCurrentValue*: QAccessibleValueInterfacesetCurrentValueProc
  maximumValue*: QAccessibleValueInterfacemaximumValueProc
  minimumValue*: QAccessibleValueInterfaceminimumValueProc
  minimumStepSize*: QAccessibleValueInterfaceminimumStepSizeProc


proc fcQAccessibleValueInterface_vtable_callback_currentValue(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
  let self = QAccessibleValueInterface(h: self)
  var virtualReturn = vtbl[].currentValue(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_vtable_callback_setCurrentValue(self: pointer, value: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
  let self = QAccessibleValueInterface(h: self)
  let slotval1 = gen_qvariant_types.QVariant(h: value, owned: false)
  vtbl[].setCurrentValue(self, slotval1)

proc fcQAccessibleValueInterface_vtable_callback_maximumValue(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
  let self = QAccessibleValueInterface(h: self)
  var virtualReturn = vtbl[].maximumValue(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_vtable_callback_minimumValue(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
  let self = QAccessibleValueInterface(h: self)
  var virtualReturn = vtbl[].minimumValue(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_vtable_callback_minimumStepSize(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
  let self = QAccessibleValueInterface(h: self)
  var virtualReturn = vtbl[].minimumStepSize(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleValueInterface* {.inheritable.} = ref object of QAccessibleValueInterface
  vtbl*: cQAccessibleValueInterfaceVTable

method currentValue*(self: VirtualQAccessibleValueInterface): gen_qvariant_types.QVariant {.base.} =
  raiseAssert("missing implementation of QAccessibleValueInterface.currentValue")
method setCurrentValue*(self: VirtualQAccessibleValueInterface, value: gen_qvariant_types.QVariant): void {.base.} =
  raiseAssert("missing implementation of QAccessibleValueInterface.setCurrentValue")
method maximumValue*(self: VirtualQAccessibleValueInterface): gen_qvariant_types.QVariant {.base.} =
  raiseAssert("missing implementation of QAccessibleValueInterface.maximumValue")
method minimumValue*(self: VirtualQAccessibleValueInterface): gen_qvariant_types.QVariant {.base.} =
  raiseAssert("missing implementation of QAccessibleValueInterface.minimumValue")
method minimumStepSize*(self: VirtualQAccessibleValueInterface): gen_qvariant_types.QVariant {.base.} =
  raiseAssert("missing implementation of QAccessibleValueInterface.minimumStepSize")

proc fcQAccessibleValueInterface_method_callback_currentValue(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueInterface](fcQAccessibleValueInterface_vdata(self)[])
  var virtualReturn = inst.currentValue()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_method_callback_setCurrentValue(self: pointer, value: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueInterface](fcQAccessibleValueInterface_vdata(self)[])
  let slotval1 = gen_qvariant_types.QVariant(h: value, owned: false)
  inst.setCurrentValue(slotval1)

proc fcQAccessibleValueInterface_method_callback_maximumValue(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueInterface](fcQAccessibleValueInterface_vdata(self)[])
  var virtualReturn = inst.maximumValue()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_method_callback_minimumValue(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueInterface](fcQAccessibleValueInterface_vdata(self)[])
  var virtualReturn = inst.minimumValue()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleValueInterface_method_callback_minimumStepSize(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueInterface](fcQAccessibleValueInterface_vdata(self)[])
  var virtualReturn = inst.minimumStepSize()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleValueInterface,
    vtbl: ref QAccessibleValueInterfaceVTable = nil): gen_qaccessible_types.QAccessibleValueInterface =
  let vtbl = if vtbl == nil: new QAccessibleValueInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleValueInterfaceVTable](fcQAccessibleValueInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].currentValue):
    vtbl[].vtbl.currentValue = fcQAccessibleValueInterface_vtable_callback_currentValue
  if not isNil(vtbl[].setCurrentValue):
    vtbl[].vtbl.setCurrentValue = fcQAccessibleValueInterface_vtable_callback_setCurrentValue
  if not isNil(vtbl[].maximumValue):
    vtbl[].vtbl.maximumValue = fcQAccessibleValueInterface_vtable_callback_maximumValue
  if not isNil(vtbl[].minimumValue):
    vtbl[].vtbl.minimumValue = fcQAccessibleValueInterface_vtable_callback_minimumValue
  if not isNil(vtbl[].minimumStepSize):
    vtbl[].vtbl.minimumStepSize = fcQAccessibleValueInterface_vtable_callback_minimumStepSize
  let tmp = gen_qaccessible_types.QAccessibleValueInterface(h: fcQAccessibleValueInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleValueInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleValueInterface_mvtbl = cQAccessibleValueInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleValueInterface()[])](self.fcQAccessibleValueInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  currentValue: fcQAccessibleValueInterface_method_callback_currentValue,
  setCurrentValue: fcQAccessibleValueInterface_method_callback_setCurrentValue,
  maximumValue: fcQAccessibleValueInterface_method_callback_maximumValue,
  minimumValue: fcQAccessibleValueInterface_method_callback_minimumValue,
  minimumStepSize: fcQAccessibleValueInterface_method_callback_minimumStepSize,
)
proc create*(T: type gen_qaccessible_types.QAccessibleValueInterface,
    inst: VirtualQAccessibleValueInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleValueInterface_new(addr(cQAccessibleValueInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleValueInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc isSelected*(self: gen_qaccessible_types.QAccessibleTableCellInterface): bool =
  fcQAccessibleTableCellInterface_isSelected(self.h)

proc columnHeaderCells*(self: gen_qaccessible_types.QAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] =
  var v_ma = fcQAccessibleTableCellInterface_columnHeaderCells(self.h)
  var vx_ret = newSeq[gen_qaccessible_types.QAccessibleInterface](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qaccessible_types.QAccessibleInterface(h: v_outCast[i], owned: false)
  c_free(v_ma.data)
  vx_ret

proc rowHeaderCells*(self: gen_qaccessible_types.QAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] =
  var v_ma = fcQAccessibleTableCellInterface_rowHeaderCells(self.h)
  var vx_ret = newSeq[gen_qaccessible_types.QAccessibleInterface](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qaccessible_types.QAccessibleInterface(h: v_outCast[i], owned: false)
  c_free(v_ma.data)
  vx_ret

proc columnIndex*(self: gen_qaccessible_types.QAccessibleTableCellInterface): cint =
  fcQAccessibleTableCellInterface_columnIndex(self.h)

proc rowIndex*(self: gen_qaccessible_types.QAccessibleTableCellInterface): cint =
  fcQAccessibleTableCellInterface_rowIndex(self.h)

proc columnExtent*(self: gen_qaccessible_types.QAccessibleTableCellInterface): cint =
  fcQAccessibleTableCellInterface_columnExtent(self.h)

proc rowExtent*(self: gen_qaccessible_types.QAccessibleTableCellInterface): cint =
  fcQAccessibleTableCellInterface_rowExtent(self.h)

proc table*(self: gen_qaccessible_types.QAccessibleTableCellInterface): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTableCellInterface_table(self.h), owned: false)

type QAccessibleTableCellInterfaceisSelectedProc* = proc(self: QAccessibleTableCellInterface): bool {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacecolumnHeaderCellsProc* = proc(self: QAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacerowHeaderCellsProc* = proc(self: QAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacecolumnIndexProc* = proc(self: QAccessibleTableCellInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacerowIndexProc* = proc(self: QAccessibleTableCellInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacecolumnExtentProc* = proc(self: QAccessibleTableCellInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacerowExtentProc* = proc(self: QAccessibleTableCellInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableCellInterfacetableProc* = proc(self: QAccessibleTableCellInterface): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTableCellInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTableCellInterfaceVTable
  isSelected*: QAccessibleTableCellInterfaceisSelectedProc
  columnHeaderCells*: QAccessibleTableCellInterfacecolumnHeaderCellsProc
  rowHeaderCells*: QAccessibleTableCellInterfacerowHeaderCellsProc
  columnIndex*: QAccessibleTableCellInterfacecolumnIndexProc
  rowIndex*: QAccessibleTableCellInterfacerowIndexProc
  columnExtent*: QAccessibleTableCellInterfacecolumnExtentProc
  rowExtent*: QAccessibleTableCellInterfacerowExtentProc
  table*: QAccessibleTableCellInterfacetableProc


proc fcQAccessibleTableCellInterface_vtable_callback_isSelected(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].isSelected(self)
  virtualReturn

proc fcQAccessibleTableCellInterface_vtable_callback_columnHeaderCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].columnHeaderCells(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableCellInterface_vtable_callback_rowHeaderCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].rowHeaderCells(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableCellInterface_vtable_callback_columnIndex(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].columnIndex(self)
  virtualReturn

proc fcQAccessibleTableCellInterface_vtable_callback_rowIndex(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].rowIndex(self)
  virtualReturn

proc fcQAccessibleTableCellInterface_vtable_callback_columnExtent(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].columnExtent(self)
  virtualReturn

proc fcQAccessibleTableCellInterface_vtable_callback_rowExtent(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].rowExtent(self)
  virtualReturn

proc fcQAccessibleTableCellInterface_vtable_callback_table(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
  let self = QAccessibleTableCellInterface(h: self)
  var virtualReturn = vtbl[].table(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTableCellInterface* {.inheritable.} = ref object of QAccessibleTableCellInterface
  vtbl*: cQAccessibleTableCellInterfaceVTable

method isSelected*(self: VirtualQAccessibleTableCellInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.isSelected")
method columnHeaderCells*(self: VirtualQAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.columnHeaderCells")
method rowHeaderCells*(self: VirtualQAccessibleTableCellInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.rowHeaderCells")
method columnIndex*(self: VirtualQAccessibleTableCellInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.columnIndex")
method rowIndex*(self: VirtualQAccessibleTableCellInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.rowIndex")
method columnExtent*(self: VirtualQAccessibleTableCellInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.columnExtent")
method rowExtent*(self: VirtualQAccessibleTableCellInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.rowExtent")
method table*(self: VirtualQAccessibleTableCellInterface): gen_qaccessible_types.QAccessibleInterface {.base.} =
  raiseAssert("missing implementation of QAccessibleTableCellInterface.table")

proc fcQAccessibleTableCellInterface_method_callback_isSelected(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.isSelected()
  virtualReturn

proc fcQAccessibleTableCellInterface_method_callback_columnHeaderCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.columnHeaderCells()
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableCellInterface_method_callback_rowHeaderCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.rowHeaderCells()
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableCellInterface_method_callback_columnIndex(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.columnIndex()
  virtualReturn

proc fcQAccessibleTableCellInterface_method_callback_rowIndex(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.rowIndex()
  virtualReturn

proc fcQAccessibleTableCellInterface_method_callback_columnExtent(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.columnExtent()
  virtualReturn

proc fcQAccessibleTableCellInterface_method_callback_rowExtent(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.rowExtent()
  virtualReturn

proc fcQAccessibleTableCellInterface_method_callback_table(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableCellInterface](fcQAccessibleTableCellInterface_vdata(self)[])
  var virtualReturn = inst.table()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTableCellInterface,
    vtbl: ref QAccessibleTableCellInterfaceVTable = nil): gen_qaccessible_types.QAccessibleTableCellInterface =
  let vtbl = if vtbl == nil: new QAccessibleTableCellInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTableCellInterfaceVTable](fcQAccessibleTableCellInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].isSelected):
    vtbl[].vtbl.isSelected = fcQAccessibleTableCellInterface_vtable_callback_isSelected
  if not isNil(vtbl[].columnHeaderCells):
    vtbl[].vtbl.columnHeaderCells = fcQAccessibleTableCellInterface_vtable_callback_columnHeaderCells
  if not isNil(vtbl[].rowHeaderCells):
    vtbl[].vtbl.rowHeaderCells = fcQAccessibleTableCellInterface_vtable_callback_rowHeaderCells
  if not isNil(vtbl[].columnIndex):
    vtbl[].vtbl.columnIndex = fcQAccessibleTableCellInterface_vtable_callback_columnIndex
  if not isNil(vtbl[].rowIndex):
    vtbl[].vtbl.rowIndex = fcQAccessibleTableCellInterface_vtable_callback_rowIndex
  if not isNil(vtbl[].columnExtent):
    vtbl[].vtbl.columnExtent = fcQAccessibleTableCellInterface_vtable_callback_columnExtent
  if not isNil(vtbl[].rowExtent):
    vtbl[].vtbl.rowExtent = fcQAccessibleTableCellInterface_vtable_callback_rowExtent
  if not isNil(vtbl[].table):
    vtbl[].vtbl.table = fcQAccessibleTableCellInterface_vtable_callback_table
  let tmp = gen_qaccessible_types.QAccessibleTableCellInterface(h: fcQAccessibleTableCellInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleTableCellInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTableCellInterface_mvtbl = cQAccessibleTableCellInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTableCellInterface()[])](self.fcQAccessibleTableCellInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  isSelected: fcQAccessibleTableCellInterface_method_callback_isSelected,
  columnHeaderCells: fcQAccessibleTableCellInterface_method_callback_columnHeaderCells,
  rowHeaderCells: fcQAccessibleTableCellInterface_method_callback_rowHeaderCells,
  columnIndex: fcQAccessibleTableCellInterface_method_callback_columnIndex,
  rowIndex: fcQAccessibleTableCellInterface_method_callback_rowIndex,
  columnExtent: fcQAccessibleTableCellInterface_method_callback_columnExtent,
  rowExtent: fcQAccessibleTableCellInterface_method_callback_rowExtent,
  table: fcQAccessibleTableCellInterface_method_callback_table,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTableCellInterface,
    inst: VirtualQAccessibleTableCellInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTableCellInterface_new(addr(cQAccessibleTableCellInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleTableCellInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc caption*(self: gen_qaccessible_types.QAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTableInterface_caption(self.h), owned: false)

proc summary*(self: gen_qaccessible_types.QAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTableInterface_summary(self.h), owned: false)

proc cellAt*(self: gen_qaccessible_types.QAccessibleTableInterface, row: cint, column: cint): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTableInterface_cellAt(self.h, row, column), owned: false)

proc selectedCellCount*(self: gen_qaccessible_types.QAccessibleTableInterface): cint =
  fcQAccessibleTableInterface_selectedCellCount(self.h)

proc selectedCells*(self: gen_qaccessible_types.QAccessibleTableInterface): seq[gen_qaccessible_types.QAccessibleInterface] =
  var v_ma = fcQAccessibleTableInterface_selectedCells(self.h)
  var vx_ret = newSeq[gen_qaccessible_types.QAccessibleInterface](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qaccessible_types.QAccessibleInterface(h: v_outCast[i], owned: false)
  c_free(v_ma.data)
  vx_ret

proc columnDescription*(self: gen_qaccessible_types.QAccessibleTableInterface, column: cint): string =
  let v_ms = fcQAccessibleTableInterface_columnDescription(self.h, column)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc rowDescription*(self: gen_qaccessible_types.QAccessibleTableInterface, row: cint): string =
  let v_ms = fcQAccessibleTableInterface_rowDescription(self.h, row)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc selectedColumnCount*(self: gen_qaccessible_types.QAccessibleTableInterface): cint =
  fcQAccessibleTableInterface_selectedColumnCount(self.h)

proc selectedRowCount*(self: gen_qaccessible_types.QAccessibleTableInterface): cint =
  fcQAccessibleTableInterface_selectedRowCount(self.h)

proc columnCount*(self: gen_qaccessible_types.QAccessibleTableInterface): cint =
  fcQAccessibleTableInterface_columnCount(self.h)

proc rowCount*(self: gen_qaccessible_types.QAccessibleTableInterface): cint =
  fcQAccessibleTableInterface_rowCount(self.h)

proc selectedColumns*(self: gen_qaccessible_types.QAccessibleTableInterface): seq[cint] =
  var v_ma = fcQAccessibleTableInterface_selectedColumns(self.h)
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc selectedRows*(self: gen_qaccessible_types.QAccessibleTableInterface): seq[cint] =
  var v_ma = fcQAccessibleTableInterface_selectedRows(self.h)
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc isColumnSelected*(self: gen_qaccessible_types.QAccessibleTableInterface, column: cint): bool =
  fcQAccessibleTableInterface_isColumnSelected(self.h, column)

proc isRowSelected*(self: gen_qaccessible_types.QAccessibleTableInterface, row: cint): bool =
  fcQAccessibleTableInterface_isRowSelected(self.h, row)

proc selectRow*(self: gen_qaccessible_types.QAccessibleTableInterface, row: cint): bool =
  fcQAccessibleTableInterface_selectRow(self.h, row)

proc selectColumn*(self: gen_qaccessible_types.QAccessibleTableInterface, column: cint): bool =
  fcQAccessibleTableInterface_selectColumn(self.h, column)

proc unselectRow*(self: gen_qaccessible_types.QAccessibleTableInterface, row: cint): bool =
  fcQAccessibleTableInterface_unselectRow(self.h, row)

proc unselectColumn*(self: gen_qaccessible_types.QAccessibleTableInterface, column: cint): bool =
  fcQAccessibleTableInterface_unselectColumn(self.h, column)

proc modelChange*(self: gen_qaccessible_types.QAccessibleTableInterface, event: gen_qaccessible_types.QAccessibleTableModelChangeEvent): void =
  fcQAccessibleTableInterface_modelChange(self.h, event.h)

type QAccessibleTableInterfacecaptionProc* = proc(self: QAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}
type QAccessibleTableInterfacesummaryProc* = proc(self: QAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}
type QAccessibleTableInterfacecellAtProc* = proc(self: QAccessibleTableInterface, row: cint, column: cint): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedCellCountProc* = proc(self: QAccessibleTableInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedCellsProc* = proc(self: QAccessibleTableInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.raises: [], gcsafe.}
type QAccessibleTableInterfacecolumnDescriptionProc* = proc(self: QAccessibleTableInterface, column: cint): string {.raises: [], gcsafe.}
type QAccessibleTableInterfacerowDescriptionProc* = proc(self: QAccessibleTableInterface, row: cint): string {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedColumnCountProc* = proc(self: QAccessibleTableInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedRowCountProc* = proc(self: QAccessibleTableInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableInterfacecolumnCountProc* = proc(self: QAccessibleTableInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableInterfacerowCountProc* = proc(self: QAccessibleTableInterface): cint {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedColumnsProc* = proc(self: QAccessibleTableInterface): seq[cint] {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectedRowsProc* = proc(self: QAccessibleTableInterface): seq[cint] {.raises: [], gcsafe.}
type QAccessibleTableInterfaceisColumnSelectedProc* = proc(self: QAccessibleTableInterface, column: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfaceisRowSelectedProc* = proc(self: QAccessibleTableInterface, row: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectRowProc* = proc(self: QAccessibleTableInterface, row: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfaceselectColumnProc* = proc(self: QAccessibleTableInterface, column: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfaceunselectRowProc* = proc(self: QAccessibleTableInterface, row: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfaceunselectColumnProc* = proc(self: QAccessibleTableInterface, column: cint): bool {.raises: [], gcsafe.}
type QAccessibleTableInterfacemodelChangeProc* = proc(self: QAccessibleTableInterface, event: gen_qaccessible_types.QAccessibleTableModelChangeEvent): void {.raises: [], gcsafe.}

type QAccessibleTableInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTableInterfaceVTable
  caption*: QAccessibleTableInterfacecaptionProc
  summary*: QAccessibleTableInterfacesummaryProc
  cellAt*: QAccessibleTableInterfacecellAtProc
  selectedCellCount*: QAccessibleTableInterfaceselectedCellCountProc
  selectedCells*: QAccessibleTableInterfaceselectedCellsProc
  columnDescription*: QAccessibleTableInterfacecolumnDescriptionProc
  rowDescription*: QAccessibleTableInterfacerowDescriptionProc
  selectedColumnCount*: QAccessibleTableInterfaceselectedColumnCountProc
  selectedRowCount*: QAccessibleTableInterfaceselectedRowCountProc
  columnCount*: QAccessibleTableInterfacecolumnCountProc
  rowCount*: QAccessibleTableInterfacerowCountProc
  selectedColumns*: QAccessibleTableInterfaceselectedColumnsProc
  selectedRows*: QAccessibleTableInterfaceselectedRowsProc
  isColumnSelected*: QAccessibleTableInterfaceisColumnSelectedProc
  isRowSelected*: QAccessibleTableInterfaceisRowSelectedProc
  selectRow*: QAccessibleTableInterfaceselectRowProc
  selectColumn*: QAccessibleTableInterfaceselectColumnProc
  unselectRow*: QAccessibleTableInterfaceunselectRowProc
  unselectColumn*: QAccessibleTableInterfaceunselectColumnProc
  modelChange*: QAccessibleTableInterfacemodelChangeProc


proc fcQAccessibleTableInterface_vtable_callback_caption(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].caption(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_vtable_callback_summary(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].summary(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_vtable_callback_cellAt(self: pointer, row: cint, column: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = row
  let slotval2 = column
  var virtualReturn = vtbl[].cellAt(self, slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_vtable_callback_selectedCellCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedCellCount(self)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_selectedCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedCells(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_vtable_callback_columnDescription(self: pointer, column: cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = column
  var virtualReturn = vtbl[].columnDescription(self, slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTableInterface_vtable_callback_rowDescription(self: pointer, row: cint): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = row
  var virtualReturn = vtbl[].rowDescription(self, slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTableInterface_vtable_callback_selectedColumnCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedColumnCount(self)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_selectedRowCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedRowCount(self)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_columnCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].columnCount(self)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_rowCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].rowCount(self)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_selectedColumns(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedColumns(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = virtualReturn[i]

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_vtable_callback_selectedRows(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  var virtualReturn = vtbl[].selectedRows(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = virtualReturn[i]

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_vtable_callback_isColumnSelected(self: pointer, column: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = column
  var virtualReturn = vtbl[].isColumnSelected(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_isRowSelected(self: pointer, row: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = row
  var virtualReturn = vtbl[].isRowSelected(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_selectRow(self: pointer, row: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = row
  var virtualReturn = vtbl[].selectRow(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_selectColumn(self: pointer, column: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = column
  var virtualReturn = vtbl[].selectColumn(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_unselectRow(self: pointer, row: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = row
  var virtualReturn = vtbl[].unselectRow(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_unselectColumn(self: pointer, column: cint): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = column
  var virtualReturn = vtbl[].unselectColumn(self, slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_vtable_callback_modelChange(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
  let self = QAccessibleTableInterface(h: self)
  let slotval1 = gen_qaccessible_types.QAccessibleTableModelChangeEvent(h: event, owned: false)
  vtbl[].modelChange(self, slotval1)

type VirtualQAccessibleTableInterface* {.inheritable.} = ref object of QAccessibleTableInterface
  vtbl*: cQAccessibleTableInterfaceVTable

method caption*(self: VirtualQAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.caption")
method summary*(self: VirtualQAccessibleTableInterface): gen_qaccessible_types.QAccessibleInterface {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.summary")
method cellAt*(self: VirtualQAccessibleTableInterface, row: cint, column: cint): gen_qaccessible_types.QAccessibleInterface {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.cellAt")
method selectedCellCount*(self: VirtualQAccessibleTableInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedCellCount")
method selectedCells*(self: VirtualQAccessibleTableInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedCells")
method columnDescription*(self: VirtualQAccessibleTableInterface, column: cint): string {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.columnDescription")
method rowDescription*(self: VirtualQAccessibleTableInterface, row: cint): string {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.rowDescription")
method selectedColumnCount*(self: VirtualQAccessibleTableInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedColumnCount")
method selectedRowCount*(self: VirtualQAccessibleTableInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedRowCount")
method columnCount*(self: VirtualQAccessibleTableInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.columnCount")
method rowCount*(self: VirtualQAccessibleTableInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.rowCount")
method selectedColumns*(self: VirtualQAccessibleTableInterface): seq[cint] {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedColumns")
method selectedRows*(self: VirtualQAccessibleTableInterface): seq[cint] {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectedRows")
method isColumnSelected*(self: VirtualQAccessibleTableInterface, column: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.isColumnSelected")
method isRowSelected*(self: VirtualQAccessibleTableInterface, row: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.isRowSelected")
method selectRow*(self: VirtualQAccessibleTableInterface, row: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectRow")
method selectColumn*(self: VirtualQAccessibleTableInterface, column: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.selectColumn")
method unselectRow*(self: VirtualQAccessibleTableInterface, row: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.unselectRow")
method unselectColumn*(self: VirtualQAccessibleTableInterface, column: cint): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.unselectColumn")
method modelChange*(self: VirtualQAccessibleTableInterface, event: gen_qaccessible_types.QAccessibleTableModelChangeEvent): void {.base.} =
  raiseAssert("missing implementation of QAccessibleTableInterface.modelChange")

proc fcQAccessibleTableInterface_method_callback_caption(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.caption()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_method_callback_summary(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.summary()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_method_callback_cellAt(self: pointer, row: cint, column: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = row
  let slotval2 = column
  var virtualReturn = inst.cellAt(slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleTableInterface_method_callback_selectedCellCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedCellCount()
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_selectedCells(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedCells()
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_method_callback_columnDescription(self: pointer, column: cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = column
  var virtualReturn = inst.columnDescription(slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTableInterface_method_callback_rowDescription(self: pointer, row: cint): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = row
  var virtualReturn = inst.rowDescription(slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleTableInterface_method_callback_selectedColumnCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedColumnCount()
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_selectedRowCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedRowCount()
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_columnCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.columnCount()
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_rowCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.rowCount()
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_selectedColumns(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedColumns()
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = virtualReturn[i]

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_method_callback_selectedRows(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  var virtualReturn = inst.selectedRows()
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = virtualReturn[i]

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleTableInterface_method_callback_isColumnSelected(self: pointer, column: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = column
  var virtualReturn = inst.isColumnSelected(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_isRowSelected(self: pointer, row: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = row
  var virtualReturn = inst.isRowSelected(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_selectRow(self: pointer, row: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = row
  var virtualReturn = inst.selectRow(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_selectColumn(self: pointer, column: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = column
  var virtualReturn = inst.selectColumn(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_unselectRow(self: pointer, row: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = row
  var virtualReturn = inst.unselectRow(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_unselectColumn(self: pointer, column: cint): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = column
  var virtualReturn = inst.unselectColumn(slotval1)
  virtualReturn

proc fcQAccessibleTableInterface_method_callback_modelChange(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableInterface](fcQAccessibleTableInterface_vdata(self)[])
  let slotval1 = gen_qaccessible_types.QAccessibleTableModelChangeEvent(h: event, owned: false)
  inst.modelChange(slotval1)


proc create*(T: type gen_qaccessible_types.QAccessibleTableInterface,
    vtbl: ref QAccessibleTableInterfaceVTable = nil): gen_qaccessible_types.QAccessibleTableInterface =
  let vtbl = if vtbl == nil: new QAccessibleTableInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTableInterfaceVTable](fcQAccessibleTableInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].caption):
    vtbl[].vtbl.caption = fcQAccessibleTableInterface_vtable_callback_caption
  if not isNil(vtbl[].summary):
    vtbl[].vtbl.summary = fcQAccessibleTableInterface_vtable_callback_summary
  if not isNil(vtbl[].cellAt):
    vtbl[].vtbl.cellAt = fcQAccessibleTableInterface_vtable_callback_cellAt
  if not isNil(vtbl[].selectedCellCount):
    vtbl[].vtbl.selectedCellCount = fcQAccessibleTableInterface_vtable_callback_selectedCellCount
  if not isNil(vtbl[].selectedCells):
    vtbl[].vtbl.selectedCells = fcQAccessibleTableInterface_vtable_callback_selectedCells
  if not isNil(vtbl[].columnDescription):
    vtbl[].vtbl.columnDescription = fcQAccessibleTableInterface_vtable_callback_columnDescription
  if not isNil(vtbl[].rowDescription):
    vtbl[].vtbl.rowDescription = fcQAccessibleTableInterface_vtable_callback_rowDescription
  if not isNil(vtbl[].selectedColumnCount):
    vtbl[].vtbl.selectedColumnCount = fcQAccessibleTableInterface_vtable_callback_selectedColumnCount
  if not isNil(vtbl[].selectedRowCount):
    vtbl[].vtbl.selectedRowCount = fcQAccessibleTableInterface_vtable_callback_selectedRowCount
  if not isNil(vtbl[].columnCount):
    vtbl[].vtbl.columnCount = fcQAccessibleTableInterface_vtable_callback_columnCount
  if not isNil(vtbl[].rowCount):
    vtbl[].vtbl.rowCount = fcQAccessibleTableInterface_vtable_callback_rowCount
  if not isNil(vtbl[].selectedColumns):
    vtbl[].vtbl.selectedColumns = fcQAccessibleTableInterface_vtable_callback_selectedColumns
  if not isNil(vtbl[].selectedRows):
    vtbl[].vtbl.selectedRows = fcQAccessibleTableInterface_vtable_callback_selectedRows
  if not isNil(vtbl[].isColumnSelected):
    vtbl[].vtbl.isColumnSelected = fcQAccessibleTableInterface_vtable_callback_isColumnSelected
  if not isNil(vtbl[].isRowSelected):
    vtbl[].vtbl.isRowSelected = fcQAccessibleTableInterface_vtable_callback_isRowSelected
  if not isNil(vtbl[].selectRow):
    vtbl[].vtbl.selectRow = fcQAccessibleTableInterface_vtable_callback_selectRow
  if not isNil(vtbl[].selectColumn):
    vtbl[].vtbl.selectColumn = fcQAccessibleTableInterface_vtable_callback_selectColumn
  if not isNil(vtbl[].unselectRow):
    vtbl[].vtbl.unselectRow = fcQAccessibleTableInterface_vtable_callback_unselectRow
  if not isNil(vtbl[].unselectColumn):
    vtbl[].vtbl.unselectColumn = fcQAccessibleTableInterface_vtable_callback_unselectColumn
  if not isNil(vtbl[].modelChange):
    vtbl[].vtbl.modelChange = fcQAccessibleTableInterface_vtable_callback_modelChange
  let tmp = gen_qaccessible_types.QAccessibleTableInterface(h: fcQAccessibleTableInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleTableInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTableInterface_mvtbl = cQAccessibleTableInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTableInterface()[])](self.fcQAccessibleTableInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  caption: fcQAccessibleTableInterface_method_callback_caption,
  summary: fcQAccessibleTableInterface_method_callback_summary,
  cellAt: fcQAccessibleTableInterface_method_callback_cellAt,
  selectedCellCount: fcQAccessibleTableInterface_method_callback_selectedCellCount,
  selectedCells: fcQAccessibleTableInterface_method_callback_selectedCells,
  columnDescription: fcQAccessibleTableInterface_method_callback_columnDescription,
  rowDescription: fcQAccessibleTableInterface_method_callback_rowDescription,
  selectedColumnCount: fcQAccessibleTableInterface_method_callback_selectedColumnCount,
  selectedRowCount: fcQAccessibleTableInterface_method_callback_selectedRowCount,
  columnCount: fcQAccessibleTableInterface_method_callback_columnCount,
  rowCount: fcQAccessibleTableInterface_method_callback_rowCount,
  selectedColumns: fcQAccessibleTableInterface_method_callback_selectedColumns,
  selectedRows: fcQAccessibleTableInterface_method_callback_selectedRows,
  isColumnSelected: fcQAccessibleTableInterface_method_callback_isColumnSelected,
  isRowSelected: fcQAccessibleTableInterface_method_callback_isRowSelected,
  selectRow: fcQAccessibleTableInterface_method_callback_selectRow,
  selectColumn: fcQAccessibleTableInterface_method_callback_selectColumn,
  unselectRow: fcQAccessibleTableInterface_method_callback_unselectRow,
  unselectColumn: fcQAccessibleTableInterface_method_callback_unselectColumn,
  modelChange: fcQAccessibleTableInterface_method_callback_modelChange,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTableInterface,
    inst: VirtualQAccessibleTableInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTableInterface_new(addr(cQAccessibleTableInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleTableInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc tr*(_: type gen_qaccessible_types.QAccessibleActionInterface, sourceText: cstring): string =
  let v_ms = fcQAccessibleActionInterface_trSourceText(sourceText)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc actionNames*(self: gen_qaccessible_types.QAccessibleActionInterface): seq[string] =
  var v_ma = fcQAccessibleActionInterface_actionNames(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc localizedActionName*(self: gen_qaccessible_types.QAccessibleActionInterface, name: openArray[char]): string =
  let v_ms = fcQAccessibleActionInterface_localizedActionName(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc localizedActionDescription*(self: gen_qaccessible_types.QAccessibleActionInterface, name: openArray[char]): string =
  let v_ms = fcQAccessibleActionInterface_localizedActionDescription(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc doAction*(self: gen_qaccessible_types.QAccessibleActionInterface, actionName: openArray[char]): void =
  fcQAccessibleActionInterface_doAction(self.h, struct_seaqt_string(data: if len(actionName) > 0: addr actionName[0] else: nil, len: csize_t(len(actionName))))

proc keyBindingsForAction*(self: gen_qaccessible_types.QAccessibleActionInterface, actionName: openArray[char]): seq[string] =
  var v_ma = fcQAccessibleActionInterface_keyBindingsForAction(self.h, struct_seaqt_string(data: if len(actionName) > 0: addr actionName[0] else: nil, len: csize_t(len(actionName))))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc pressAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_pressAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc increaseAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_increaseAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc decreaseAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_decreaseAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc showMenuAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_showMenuAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setFocusAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_setFocusAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc showOnScreenAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_showOnScreenAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toggleAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_toggleAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc scrollLeftAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_scrollLeftAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc scrollRightAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_scrollRightAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc scrollUpAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_scrollUpAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc scrollDownAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_scrollDownAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc nextPageAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_nextPageAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc previousPageAction*(_: type gen_qaccessible_types.QAccessibleActionInterface): string =
  let v_ms = fcQAccessibleActionInterface_previousPageAction()
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qaccessible_types.QAccessibleActionInterface, sourceText: cstring, disambiguation: cstring): string =
  let v_ms = fcQAccessibleActionInterface_trSourceTextDisambiguation(sourceText, disambiguation)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qaccessible_types.QAccessibleActionInterface, sourceText: cstring, disambiguation: cstring, n: cint): string =
  let v_ms = fcQAccessibleActionInterface_trSourceTextDisambiguationN(sourceText, disambiguation, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

type QAccessibleActionInterfaceactionNamesProc* = proc(self: QAccessibleActionInterface): seq[string] {.raises: [], gcsafe.}
type QAccessibleActionInterfacelocalizedActionNameProc* = proc(self: QAccessibleActionInterface, name: openArray[char]): string {.raises: [], gcsafe.}
type QAccessibleActionInterfacelocalizedActionDescriptionProc* = proc(self: QAccessibleActionInterface, name: openArray[char]): string {.raises: [], gcsafe.}
type QAccessibleActionInterfacedoActionProc* = proc(self: QAccessibleActionInterface, actionName: openArray[char]): void {.raises: [], gcsafe.}
type QAccessibleActionInterfacekeyBindingsForActionProc* = proc(self: QAccessibleActionInterface, actionName: openArray[char]): seq[string] {.raises: [], gcsafe.}

type QAccessibleActionInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleActionInterfaceVTable
  actionNames*: QAccessibleActionInterfaceactionNamesProc
  localizedActionName*: QAccessibleActionInterfacelocalizedActionNameProc
  localizedActionDescription*: QAccessibleActionInterfacelocalizedActionDescriptionProc
  doAction*: QAccessibleActionInterfacedoActionProc
  keyBindingsForAction*: QAccessibleActionInterfacekeyBindingsForActionProc

proc QAccessibleActionInterfacelocalizedActionName*(self: gen_qaccessible_types.QAccessibleActionInterface, name: openArray[char]): string =
  let v_ms = fcQAccessibleActionInterface_virtualbase_localizedActionName(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc QAccessibleActionInterfacelocalizedActionDescription*(self: gen_qaccessible_types.QAccessibleActionInterface, name: openArray[char]): string =
  let v_ms = fcQAccessibleActionInterface_virtualbase_localizedActionDescription(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret


proc fcQAccessibleActionInterface_vtable_callback_actionNames(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
  let self = QAccessibleActionInterface(h: self)
  var virtualReturn = vtbl[].actionNames(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(struct_seaqt_string) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    var virtualReturn_i_copy = if len(virtualReturn[i]) > 0: c_malloc(csize_t(len(virtualReturn[i]))) else: nil
    if len(virtualReturn[i]) > 0: copyMem(virtualReturn_i_copy, addr virtualReturn[i][0], csize_t(len(virtualReturn[i])))
    virtualReturn_CArray[i] = struct_seaqt_string(data: virtualReturn_i_copy, len: csize_t(len(virtualReturn[i])))

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleActionInterface_vtable_callback_localizedActionName(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
  let self = QAccessibleActionInterface(h: self)
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret
  var virtualReturn = vtbl[].localizedActionName(self, slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleActionInterface_vtable_callback_localizedActionDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
  let self = QAccessibleActionInterface(h: self)
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret
  var virtualReturn = vtbl[].localizedActionDescription(self, slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleActionInterface_vtable_callback_doAction(self: pointer, actionName: struct_seaqt_string): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
  let self = QAccessibleActionInterface(h: self)
  let vactionName_ms = actionName
  let vactionNamex_ret = string.fromBytes(vactionName_ms)
  c_free(vactionName_ms.data)
  let slotval1 = vactionNamex_ret
  vtbl[].doAction(self, slotval1)

proc fcQAccessibleActionInterface_vtable_callback_keyBindingsForAction(self: pointer, actionName: struct_seaqt_string): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
  let self = QAccessibleActionInterface(h: self)
  let vactionName_ms = actionName
  let vactionNamex_ret = string.fromBytes(vactionName_ms)
  c_free(vactionName_ms.data)
  let slotval1 = vactionNamex_ret
  var virtualReturn = vtbl[].keyBindingsForAction(self, slotval1)
  var virtualReturn_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(struct_seaqt_string) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    var virtualReturn_i_copy = if len(virtualReturn[i]) > 0: c_malloc(csize_t(len(virtualReturn[i]))) else: nil
    if len(virtualReturn[i]) > 0: copyMem(virtualReturn_i_copy, addr virtualReturn[i][0], csize_t(len(virtualReturn[i])))
    virtualReturn_CArray[i] = struct_seaqt_string(data: virtualReturn_i_copy, len: csize_t(len(virtualReturn[i])))

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

type VirtualQAccessibleActionInterface* {.inheritable.} = ref object of QAccessibleActionInterface
  vtbl*: cQAccessibleActionInterfaceVTable

method actionNames*(self: VirtualQAccessibleActionInterface): seq[string] {.base.} =
  raiseAssert("missing implementation of QAccessibleActionInterface.actionNames")
method localizedActionName*(self: VirtualQAccessibleActionInterface, name: openArray[char]): string {.base.} =
  QAccessibleActionInterfacelocalizedActionName(self[], name)
method localizedActionDescription*(self: VirtualQAccessibleActionInterface, name: openArray[char]): string {.base.} =
  QAccessibleActionInterfacelocalizedActionDescription(self[], name)
method doAction*(self: VirtualQAccessibleActionInterface, actionName: openArray[char]): void {.base.} =
  raiseAssert("missing implementation of QAccessibleActionInterface.doAction")
method keyBindingsForAction*(self: VirtualQAccessibleActionInterface, actionName: openArray[char]): seq[string] {.base.} =
  raiseAssert("missing implementation of QAccessibleActionInterface.keyBindingsForAction")

proc fcQAccessibleActionInterface_method_callback_actionNames(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleActionInterface](fcQAccessibleActionInterface_vdata(self)[])
  var virtualReturn = inst.actionNames()
  var virtualReturn_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(struct_seaqt_string) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    var virtualReturn_i_copy = if len(virtualReturn[i]) > 0: c_malloc(csize_t(len(virtualReturn[i]))) else: nil
    if len(virtualReturn[i]) > 0: copyMem(virtualReturn_i_copy, addr virtualReturn[i][0], csize_t(len(virtualReturn[i])))
    virtualReturn_CArray[i] = struct_seaqt_string(data: virtualReturn_i_copy, len: csize_t(len(virtualReturn[i])))

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleActionInterface_method_callback_localizedActionName(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleActionInterface](fcQAccessibleActionInterface_vdata(self)[])
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret
  var virtualReturn = inst.localizedActionName(slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleActionInterface_method_callback_localizedActionDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleActionInterface](fcQAccessibleActionInterface_vdata(self)[])
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret
  var virtualReturn = inst.localizedActionDescription(slotval1)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleActionInterface_method_callback_doAction(self: pointer, actionName: struct_seaqt_string): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleActionInterface](fcQAccessibleActionInterface_vdata(self)[])
  let vactionName_ms = actionName
  let vactionNamex_ret = string.fromBytes(vactionName_ms)
  c_free(vactionName_ms.data)
  let slotval1 = vactionNamex_ret
  inst.doAction(slotval1)

proc fcQAccessibleActionInterface_method_callback_keyBindingsForAction(self: pointer, actionName: struct_seaqt_string): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleActionInterface](fcQAccessibleActionInterface_vdata(self)[])
  let vactionName_ms = actionName
  let vactionNamex_ret = string.fromBytes(vactionName_ms)
  c_free(vactionName_ms.data)
  let slotval1 = vactionNamex_ret
  var virtualReturn = inst.keyBindingsForAction(slotval1)
  var virtualReturn_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(struct_seaqt_string) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    var virtualReturn_i_copy = if len(virtualReturn[i]) > 0: c_malloc(csize_t(len(virtualReturn[i]))) else: nil
    if len(virtualReturn[i]) > 0: copyMem(virtualReturn_i_copy, addr virtualReturn[i][0], csize_t(len(virtualReturn[i])))
    virtualReturn_CArray[i] = struct_seaqt_string(data: virtualReturn_i_copy, len: csize_t(len(virtualReturn[i])))

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))


proc create*(T: type gen_qaccessible_types.QAccessibleActionInterface,
    vtbl: ref QAccessibleActionInterfaceVTable = nil): gen_qaccessible_types.QAccessibleActionInterface =
  let vtbl = if vtbl == nil: new QAccessibleActionInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleActionInterfaceVTable](fcQAccessibleActionInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].actionNames):
    vtbl[].vtbl.actionNames = fcQAccessibleActionInterface_vtable_callback_actionNames
  if not isNil(vtbl[].localizedActionName):
    vtbl[].vtbl.localizedActionName = fcQAccessibleActionInterface_vtable_callback_localizedActionName
  if not isNil(vtbl[].localizedActionDescription):
    vtbl[].vtbl.localizedActionDescription = fcQAccessibleActionInterface_vtable_callback_localizedActionDescription
  if not isNil(vtbl[].doAction):
    vtbl[].vtbl.doAction = fcQAccessibleActionInterface_vtable_callback_doAction
  if not isNil(vtbl[].keyBindingsForAction):
    vtbl[].vtbl.keyBindingsForAction = fcQAccessibleActionInterface_vtable_callback_keyBindingsForAction
  let tmp = gen_qaccessible_types.QAccessibleActionInterface(h: fcQAccessibleActionInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleActionInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleActionInterface_mvtbl = cQAccessibleActionInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleActionInterface()[])](self.fcQAccessibleActionInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  actionNames: fcQAccessibleActionInterface_method_callback_actionNames,
  localizedActionName: fcQAccessibleActionInterface_method_callback_localizedActionName,
  localizedActionDescription: fcQAccessibleActionInterface_method_callback_localizedActionDescription,
  doAction: fcQAccessibleActionInterface_method_callback_doAction,
  keyBindingsForAction: fcQAccessibleActionInterface_method_callback_keyBindingsForAction,
)
proc create*(T: type gen_qaccessible_types.QAccessibleActionInterface,
    inst: VirtualQAccessibleActionInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleActionInterface_new(addr(cQAccessibleActionInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleActionInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc imageDescription*(self: gen_qaccessible_types.QAccessibleImageInterface): string =
  let v_ms = fcQAccessibleImageInterface_imageDescription(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc imageSize*(self: gen_qaccessible_types.QAccessibleImageInterface): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQAccessibleImageInterface_imageSize(self.h), owned: true)

proc imagePosition*(self: gen_qaccessible_types.QAccessibleImageInterface): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQAccessibleImageInterface_imagePosition(self.h), owned: true)

type QAccessibleImageInterfaceimageDescriptionProc* = proc(self: QAccessibleImageInterface): string {.raises: [], gcsafe.}
type QAccessibleImageInterfaceimageSizeProc* = proc(self: QAccessibleImageInterface): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QAccessibleImageInterfaceimagePositionProc* = proc(self: QAccessibleImageInterface): gen_qpoint_types.QPoint {.raises: [], gcsafe.}

type QAccessibleImageInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleImageInterfaceVTable
  imageDescription*: QAccessibleImageInterfaceimageDescriptionProc
  imageSize*: QAccessibleImageInterfaceimageSizeProc
  imagePosition*: QAccessibleImageInterfaceimagePositionProc


proc fcQAccessibleImageInterface_vtable_callback_imageDescription(self: pointer): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleImageInterfaceVTable](fcQAccessibleImageInterface_vdata(self)[])
  let self = QAccessibleImageInterface(h: self)
  var virtualReturn = vtbl[].imageDescription(self)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleImageInterface_vtable_callback_imageSize(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleImageInterfaceVTable](fcQAccessibleImageInterface_vdata(self)[])
  let self = QAccessibleImageInterface(h: self)
  var virtualReturn = vtbl[].imageSize(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleImageInterface_vtable_callback_imagePosition(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleImageInterfaceVTable](fcQAccessibleImageInterface_vdata(self)[])
  let self = QAccessibleImageInterface(h: self)
  var virtualReturn = vtbl[].imagePosition(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleImageInterface* {.inheritable.} = ref object of QAccessibleImageInterface
  vtbl*: cQAccessibleImageInterfaceVTable

method imageDescription*(self: VirtualQAccessibleImageInterface): string {.base.} =
  raiseAssert("missing implementation of QAccessibleImageInterface.imageDescription")
method imageSize*(self: VirtualQAccessibleImageInterface): gen_qsize_types.QSize {.base.} =
  raiseAssert("missing implementation of QAccessibleImageInterface.imageSize")
method imagePosition*(self: VirtualQAccessibleImageInterface): gen_qpoint_types.QPoint {.base.} =
  raiseAssert("missing implementation of QAccessibleImageInterface.imagePosition")

proc fcQAccessibleImageInterface_method_callback_imageDescription(self: pointer): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleImageInterface](fcQAccessibleImageInterface_vdata(self)[])
  var virtualReturn = inst.imageDescription()
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleImageInterface_method_callback_imageSize(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleImageInterface](fcQAccessibleImageInterface_vdata(self)[])
  var virtualReturn = inst.imageSize()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleImageInterface_method_callback_imagePosition(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleImageInterface](fcQAccessibleImageInterface_vdata(self)[])
  var virtualReturn = inst.imagePosition()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleImageInterface,
    vtbl: ref QAccessibleImageInterfaceVTable = nil): gen_qaccessible_types.QAccessibleImageInterface =
  let vtbl = if vtbl == nil: new QAccessibleImageInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleImageInterfaceVTable](fcQAccessibleImageInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].imageDescription):
    vtbl[].vtbl.imageDescription = fcQAccessibleImageInterface_vtable_callback_imageDescription
  if not isNil(vtbl[].imageSize):
    vtbl[].vtbl.imageSize = fcQAccessibleImageInterface_vtable_callback_imageSize
  if not isNil(vtbl[].imagePosition):
    vtbl[].vtbl.imagePosition = fcQAccessibleImageInterface_vtable_callback_imagePosition
  let tmp = gen_qaccessible_types.QAccessibleImageInterface(h: fcQAccessibleImageInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleImageInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleImageInterface_mvtbl = cQAccessibleImageInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleImageInterface()[])](self.fcQAccessibleImageInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  imageDescription: fcQAccessibleImageInterface_method_callback_imageDescription,
  imageSize: fcQAccessibleImageInterface_method_callback_imageSize,
  imagePosition: fcQAccessibleImageInterface_method_callback_imagePosition,
)
proc create*(T: type gen_qaccessible_types.QAccessibleImageInterface,
    inst: VirtualQAccessibleImageInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleImageInterface_new(addr(cQAccessibleImageInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleImageInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc anchor*(self: gen_qaccessible_types.QAccessibleHyperlinkInterface): string =
  let v_ms = fcQAccessibleHyperlinkInterface_anchor(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc anchorTarget*(self: gen_qaccessible_types.QAccessibleHyperlinkInterface): string =
  let v_ms = fcQAccessibleHyperlinkInterface_anchorTarget(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc startIndex*(self: gen_qaccessible_types.QAccessibleHyperlinkInterface): cint =
  fcQAccessibleHyperlinkInterface_startIndex(self.h)

proc endIndex*(self: gen_qaccessible_types.QAccessibleHyperlinkInterface): cint =
  fcQAccessibleHyperlinkInterface_endIndex(self.h)

proc isValid*(self: gen_qaccessible_types.QAccessibleHyperlinkInterface): bool =
  fcQAccessibleHyperlinkInterface_isValid(self.h)

type QAccessibleHyperlinkInterfaceanchorProc* = proc(self: QAccessibleHyperlinkInterface): string {.raises: [], gcsafe.}
type QAccessibleHyperlinkInterfaceanchorTargetProc* = proc(self: QAccessibleHyperlinkInterface): string {.raises: [], gcsafe.}
type QAccessibleHyperlinkInterfacestartIndexProc* = proc(self: QAccessibleHyperlinkInterface): cint {.raises: [], gcsafe.}
type QAccessibleHyperlinkInterfaceendIndexProc* = proc(self: QAccessibleHyperlinkInterface): cint {.raises: [], gcsafe.}
type QAccessibleHyperlinkInterfaceisValidProc* = proc(self: QAccessibleHyperlinkInterface): bool {.raises: [], gcsafe.}

type QAccessibleHyperlinkInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleHyperlinkInterfaceVTable
  anchor*: QAccessibleHyperlinkInterfaceanchorProc
  anchorTarget*: QAccessibleHyperlinkInterfaceanchorTargetProc
  startIndex*: QAccessibleHyperlinkInterfacestartIndexProc
  endIndex*: QAccessibleHyperlinkInterfaceendIndexProc
  isValid*: QAccessibleHyperlinkInterfaceisValidProc


proc fcQAccessibleHyperlinkInterface_vtable_callback_anchor(self: pointer): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
  let self = QAccessibleHyperlinkInterface(h: self)
  var virtualReturn = vtbl[].anchor(self)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleHyperlinkInterface_vtable_callback_anchorTarget(self: pointer): struct_seaqt_string {.cdecl.} =
  let vtbl = cast[ptr QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
  let self = QAccessibleHyperlinkInterface(h: self)
  var virtualReturn = vtbl[].anchorTarget(self)
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleHyperlinkInterface_vtable_callback_startIndex(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
  let self = QAccessibleHyperlinkInterface(h: self)
  var virtualReturn = vtbl[].startIndex(self)
  virtualReturn

proc fcQAccessibleHyperlinkInterface_vtable_callback_endIndex(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
  let self = QAccessibleHyperlinkInterface(h: self)
  var virtualReturn = vtbl[].endIndex(self)
  virtualReturn

proc fcQAccessibleHyperlinkInterface_vtable_callback_isValid(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
  let self = QAccessibleHyperlinkInterface(h: self)
  var virtualReturn = vtbl[].isValid(self)
  virtualReturn

type VirtualQAccessibleHyperlinkInterface* {.inheritable.} = ref object of QAccessibleHyperlinkInterface
  vtbl*: cQAccessibleHyperlinkInterfaceVTable

method anchor*(self: VirtualQAccessibleHyperlinkInterface): string {.base.} =
  raiseAssert("missing implementation of QAccessibleHyperlinkInterface.anchor")
method anchorTarget*(self: VirtualQAccessibleHyperlinkInterface): string {.base.} =
  raiseAssert("missing implementation of QAccessibleHyperlinkInterface.anchorTarget")
method startIndex*(self: VirtualQAccessibleHyperlinkInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleHyperlinkInterface.startIndex")
method endIndex*(self: VirtualQAccessibleHyperlinkInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleHyperlinkInterface.endIndex")
method isValid*(self: VirtualQAccessibleHyperlinkInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleHyperlinkInterface.isValid")

proc fcQAccessibleHyperlinkInterface_method_callback_anchor(self: pointer): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleHyperlinkInterface](fcQAccessibleHyperlinkInterface_vdata(self)[])
  var virtualReturn = inst.anchor()
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleHyperlinkInterface_method_callback_anchorTarget(self: pointer): struct_seaqt_string {.cdecl.} =
  let inst = cast[VirtualQAccessibleHyperlinkInterface](fcQAccessibleHyperlinkInterface_vdata(self)[])
  var virtualReturn = inst.anchorTarget()
  var virtualReturn_copy = if len(virtualReturn) > 0: c_malloc(csize_t(len(virtualReturn))) else: nil
  if len(virtualReturn) > 0: copyMem(virtualReturn_copy, addr virtualReturn[0], csize_t(len(virtualReturn)))
  struct_seaqt_string(data: virtualReturn_copy, len: csize_t(len(virtualReturn)))

proc fcQAccessibleHyperlinkInterface_method_callback_startIndex(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleHyperlinkInterface](fcQAccessibleHyperlinkInterface_vdata(self)[])
  var virtualReturn = inst.startIndex()
  virtualReturn

proc fcQAccessibleHyperlinkInterface_method_callback_endIndex(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleHyperlinkInterface](fcQAccessibleHyperlinkInterface_vdata(self)[])
  var virtualReturn = inst.endIndex()
  virtualReturn

proc fcQAccessibleHyperlinkInterface_method_callback_isValid(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleHyperlinkInterface](fcQAccessibleHyperlinkInterface_vdata(self)[])
  var virtualReturn = inst.isValid()
  virtualReturn


proc create*(T: type gen_qaccessible_types.QAccessibleHyperlinkInterface,
    vtbl: ref QAccessibleHyperlinkInterfaceVTable = nil): gen_qaccessible_types.QAccessibleHyperlinkInterface =
  let vtbl = if vtbl == nil: new QAccessibleHyperlinkInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleHyperlinkInterfaceVTable](fcQAccessibleHyperlinkInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].anchor):
    vtbl[].vtbl.anchor = fcQAccessibleHyperlinkInterface_vtable_callback_anchor
  if not isNil(vtbl[].anchorTarget):
    vtbl[].vtbl.anchorTarget = fcQAccessibleHyperlinkInterface_vtable_callback_anchorTarget
  if not isNil(vtbl[].startIndex):
    vtbl[].vtbl.startIndex = fcQAccessibleHyperlinkInterface_vtable_callback_startIndex
  if not isNil(vtbl[].endIndex):
    vtbl[].vtbl.endIndex = fcQAccessibleHyperlinkInterface_vtable_callback_endIndex
  if not isNil(vtbl[].isValid):
    vtbl[].vtbl.isValid = fcQAccessibleHyperlinkInterface_vtable_callback_isValid
  let tmp = gen_qaccessible_types.QAccessibleHyperlinkInterface(h: fcQAccessibleHyperlinkInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleHyperlinkInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleHyperlinkInterface_mvtbl = cQAccessibleHyperlinkInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleHyperlinkInterface()[])](self.fcQAccessibleHyperlinkInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  anchor: fcQAccessibleHyperlinkInterface_method_callback_anchor,
  anchorTarget: fcQAccessibleHyperlinkInterface_method_callback_anchorTarget,
  startIndex: fcQAccessibleHyperlinkInterface_method_callback_startIndex,
  endIndex: fcQAccessibleHyperlinkInterface_method_callback_endIndex,
  isValid: fcQAccessibleHyperlinkInterface_method_callback_isValid,
)
proc create*(T: type gen_qaccessible_types.QAccessibleHyperlinkInterface,
    inst: VirtualQAccessibleHyperlinkInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleHyperlinkInterface_new(addr(cQAccessibleHyperlinkInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleHyperlinkInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc selectedItemCount*(self: gen_qaccessible_types.QAccessibleSelectionInterface): cint =
  fcQAccessibleSelectionInterface_selectedItemCount(self.h)

proc selectedItems*(self: gen_qaccessible_types.QAccessibleSelectionInterface): seq[gen_qaccessible_types.QAccessibleInterface] =
  var v_ma = fcQAccessibleSelectionInterface_selectedItems(self.h)
  var vx_ret = newSeq[gen_qaccessible_types.QAccessibleInterface](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qaccessible_types.QAccessibleInterface(h: v_outCast[i], owned: false)
  c_free(v_ma.data)
  vx_ret

proc selectedItem*(self: gen_qaccessible_types.QAccessibleSelectionInterface, selectionIndex: cint): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleSelectionInterface_selectedItem(self.h, selectionIndex), owned: false)

proc isSelected*(self: gen_qaccessible_types.QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool =
  fcQAccessibleSelectionInterface_isSelected(self.h, childItem.h)

proc select*(self: gen_qaccessible_types.QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool =
  fcQAccessibleSelectionInterface_select(self.h, childItem.h)

proc unselect*(self: gen_qaccessible_types.QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool =
  fcQAccessibleSelectionInterface_unselect(self.h, childItem.h)

proc selectAll*(self: gen_qaccessible_types.QAccessibleSelectionInterface): bool =
  fcQAccessibleSelectionInterface_selectAll(self.h)

proc clear*(self: gen_qaccessible_types.QAccessibleSelectionInterface): bool =
  fcQAccessibleSelectionInterface_clear(self.h)

type QAccessibleSelectionInterfaceselectedItemCountProc* = proc(self: QAccessibleSelectionInterface): cint {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceselectedItemsProc* = proc(self: QAccessibleSelectionInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceselectedItemProc* = proc(self: QAccessibleSelectionInterface, selectionIndex: cint): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceisSelectedProc* = proc(self: QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceselectProc* = proc(self: QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceunselectProc* = proc(self: QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceselectAllProc* = proc(self: QAccessibleSelectionInterface): bool {.raises: [], gcsafe.}
type QAccessibleSelectionInterfaceclearProc* = proc(self: QAccessibleSelectionInterface): bool {.raises: [], gcsafe.}

type QAccessibleSelectionInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleSelectionInterfaceVTable
  selectedItemCount*: QAccessibleSelectionInterfaceselectedItemCountProc
  selectedItems*: QAccessibleSelectionInterfaceselectedItemsProc
  selectedItem*: QAccessibleSelectionInterfaceselectedItemProc
  isSelected*: QAccessibleSelectionInterfaceisSelectedProc
  select*: QAccessibleSelectionInterfaceselectProc
  unselect*: QAccessibleSelectionInterfaceunselectProc
  selectAll*: QAccessibleSelectionInterfaceselectAllProc
  clear*: QAccessibleSelectionInterfaceclearProc

proc QAccessibleSelectionInterfaceselectedItem*(self: gen_qaccessible_types.QAccessibleSelectionInterface, selectionIndex: cint): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleSelectionInterface_virtualbase_selectedItem(self.h, selectionIndex), owned: false)

proc QAccessibleSelectionInterfaceisSelected*(self: gen_qaccessible_types.QAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool =
  fcQAccessibleSelectionInterface_virtualbase_isSelected(self.h, childItem.h)


proc fcQAccessibleSelectionInterface_vtable_callback_selectedItemCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  var virtualReturn = vtbl[].selectedItemCount(self)
  virtualReturn

proc fcQAccessibleSelectionInterface_vtable_callback_selectedItems(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  var virtualReturn = vtbl[].selectedItems(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleSelectionInterface_vtable_callback_selectedItem(self: pointer, selectionIndex: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  let slotval1 = selectionIndex
  var virtualReturn = vtbl[].selectedItem(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleSelectionInterface_vtable_callback_isSelected(self: pointer, childItem: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = vtbl[].isSelected(self, slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_vtable_callback_select(self: pointer, childItem: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = vtbl[].select(self, slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_vtable_callback_unselect(self: pointer, childItem: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = vtbl[].unselect(self, slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_vtable_callback_selectAll(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  var virtualReturn = vtbl[].selectAll(self)
  virtualReturn

proc fcQAccessibleSelectionInterface_vtable_callback_clear(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
  let self = QAccessibleSelectionInterface(h: self)
  var virtualReturn = vtbl[].clear(self)
  virtualReturn

type VirtualQAccessibleSelectionInterface* {.inheritable.} = ref object of QAccessibleSelectionInterface
  vtbl*: cQAccessibleSelectionInterfaceVTable

method selectedItemCount*(self: VirtualQAccessibleSelectionInterface): cint {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.selectedItemCount")
method selectedItems*(self: VirtualQAccessibleSelectionInterface): seq[gen_qaccessible_types.QAccessibleInterface] {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.selectedItems")
method selectedItem*(self: VirtualQAccessibleSelectionInterface, selectionIndex: cint): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleSelectionInterfaceselectedItem(self[], selectionIndex)
method isSelected*(self: VirtualQAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.base.} =
  QAccessibleSelectionInterfaceisSelected(self[], childItem)
method select*(self: VirtualQAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.select")
method unselect*(self: VirtualQAccessibleSelectionInterface, childItem: gen_qaccessible_types.QAccessibleInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.unselect")
method selectAll*(self: VirtualQAccessibleSelectionInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.selectAll")
method clear*(self: VirtualQAccessibleSelectionInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleSelectionInterface.clear")

proc fcQAccessibleSelectionInterface_method_callback_selectedItemCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  var virtualReturn = inst.selectedItemCount()
  virtualReturn

proc fcQAccessibleSelectionInterface_method_callback_selectedItems(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  var virtualReturn = inst.selectedItems()
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleSelectionInterface_method_callback_selectedItem(self: pointer, selectionIndex: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  let slotval1 = selectionIndex
  var virtualReturn = inst.selectedItem(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleSelectionInterface_method_callback_isSelected(self: pointer, childItem: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = inst.isSelected(slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_method_callback_select(self: pointer, childItem: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = inst.select(slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_method_callback_unselect(self: pointer, childItem: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  let slotval1 = gen_qaccessible_types.QAccessibleInterface(h: childItem, owned: false)
  var virtualReturn = inst.unselect(slotval1)
  virtualReturn

proc fcQAccessibleSelectionInterface_method_callback_selectAll(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  var virtualReturn = inst.selectAll()
  virtualReturn

proc fcQAccessibleSelectionInterface_method_callback_clear(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleSelectionInterface](fcQAccessibleSelectionInterface_vdata(self)[])
  var virtualReturn = inst.clear()
  virtualReturn


proc create*(T: type gen_qaccessible_types.QAccessibleSelectionInterface,
    vtbl: ref QAccessibleSelectionInterfaceVTable = nil): gen_qaccessible_types.QAccessibleSelectionInterface =
  let vtbl = if vtbl == nil: new QAccessibleSelectionInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleSelectionInterfaceVTable](fcQAccessibleSelectionInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].selectedItemCount):
    vtbl[].vtbl.selectedItemCount = fcQAccessibleSelectionInterface_vtable_callback_selectedItemCount
  if not isNil(vtbl[].selectedItems):
    vtbl[].vtbl.selectedItems = fcQAccessibleSelectionInterface_vtable_callback_selectedItems
  if not isNil(vtbl[].selectedItem):
    vtbl[].vtbl.selectedItem = fcQAccessibleSelectionInterface_vtable_callback_selectedItem
  if not isNil(vtbl[].isSelected):
    vtbl[].vtbl.isSelected = fcQAccessibleSelectionInterface_vtable_callback_isSelected
  if not isNil(vtbl[].select):
    vtbl[].vtbl.select = fcQAccessibleSelectionInterface_vtable_callback_select
  if not isNil(vtbl[].unselect):
    vtbl[].vtbl.unselect = fcQAccessibleSelectionInterface_vtable_callback_unselect
  if not isNil(vtbl[].selectAll):
    vtbl[].vtbl.selectAll = fcQAccessibleSelectionInterface_vtable_callback_selectAll
  if not isNil(vtbl[].clear):
    vtbl[].vtbl.clear = fcQAccessibleSelectionInterface_vtable_callback_clear
  let tmp = gen_qaccessible_types.QAccessibleSelectionInterface(h: fcQAccessibleSelectionInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleSelectionInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleSelectionInterface_mvtbl = cQAccessibleSelectionInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleSelectionInterface()[])](self.fcQAccessibleSelectionInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  selectedItemCount: fcQAccessibleSelectionInterface_method_callback_selectedItemCount,
  selectedItems: fcQAccessibleSelectionInterface_method_callback_selectedItems,
  selectedItem: fcQAccessibleSelectionInterface_method_callback_selectedItem,
  isSelected: fcQAccessibleSelectionInterface_method_callback_isSelected,
  select: fcQAccessibleSelectionInterface_method_callback_select,
  unselect: fcQAccessibleSelectionInterface_method_callback_unselect,
  selectAll: fcQAccessibleSelectionInterface_method_callback_selectAll,
  clear: fcQAccessibleSelectionInterface_method_callback_clear,
)
proc create*(T: type gen_qaccessible_types.QAccessibleSelectionInterface,
    inst: VirtualQAccessibleSelectionInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleSelectionInterface_new(addr(cQAccessibleSelectionInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleSelectionInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc attributeKeys*(self: gen_qaccessible_types.QAccessibleAttributesInterface): seq[cint] =
  var v_ma = fcQAccessibleAttributesInterface_attributeKeys(self.h)
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = cint(v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc attributeValue*(self: gen_qaccessible_types.QAccessibleAttributesInterface, key: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleAttributesInterface_attributeValue(self.h, cint(key)), owned: true)

type QAccessibleAttributesInterfaceattributeKeysProc* = proc(self: QAccessibleAttributesInterface): seq[cint] {.raises: [], gcsafe.}
type QAccessibleAttributesInterfaceattributeValueProc* = proc(self: QAccessibleAttributesInterface, key: cint): gen_qvariant_types.QVariant {.raises: [], gcsafe.}

type QAccessibleAttributesInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleAttributesInterfaceVTable
  attributeKeys*: QAccessibleAttributesInterfaceattributeKeysProc
  attributeValue*: QAccessibleAttributesInterfaceattributeValueProc


proc fcQAccessibleAttributesInterface_vtable_callback_attributeKeys(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QAccessibleAttributesInterfaceVTable](fcQAccessibleAttributesInterface_vdata(self)[])
  let self = QAccessibleAttributesInterface(h: self)
  var virtualReturn = vtbl[].attributeKeys(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = cint(virtualReturn[i])

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleAttributesInterface_vtable_callback_attributeValue(self: pointer, key: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleAttributesInterfaceVTable](fcQAccessibleAttributesInterface_vdata(self)[])
  let self = QAccessibleAttributesInterface(h: self)
  let slotval1 = cint(key)
  var virtualReturn = vtbl[].attributeValue(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleAttributesInterface* {.inheritable.} = ref object of QAccessibleAttributesInterface
  vtbl*: cQAccessibleAttributesInterfaceVTable

method attributeKeys*(self: VirtualQAccessibleAttributesInterface): seq[cint] {.base.} =
  raiseAssert("missing implementation of QAccessibleAttributesInterface.attributeKeys")
method attributeValue*(self: VirtualQAccessibleAttributesInterface, key: cint): gen_qvariant_types.QVariant {.base.} =
  raiseAssert("missing implementation of QAccessibleAttributesInterface.attributeValue")

proc fcQAccessibleAttributesInterface_method_callback_attributeKeys(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQAccessibleAttributesInterface](fcQAccessibleAttributesInterface_vdata(self)[])
  var virtualReturn = inst.attributeKeys()
  var virtualReturn_CArray = cast[ptr UncheckedArray[cint]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(cint) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn_CArray[i] = cint(virtualReturn[i])

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQAccessibleAttributesInterface_method_callback_attributeValue(self: pointer, key: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleAttributesInterface](fcQAccessibleAttributesInterface_vdata(self)[])
  let slotval1 = cint(key)
  var virtualReturn = inst.attributeValue(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleAttributesInterface,
    vtbl: ref QAccessibleAttributesInterfaceVTable = nil): gen_qaccessible_types.QAccessibleAttributesInterface =
  let vtbl = if vtbl == nil: new QAccessibleAttributesInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleAttributesInterfaceVTable](fcQAccessibleAttributesInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].attributeKeys):
    vtbl[].vtbl.attributeKeys = fcQAccessibleAttributesInterface_vtable_callback_attributeKeys
  if not isNil(vtbl[].attributeValue):
    vtbl[].vtbl.attributeValue = fcQAccessibleAttributesInterface_vtable_callback_attributeValue
  let tmp = gen_qaccessible_types.QAccessibleAttributesInterface(h: fcQAccessibleAttributesInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleAttributesInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleAttributesInterface_mvtbl = cQAccessibleAttributesInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleAttributesInterface()[])](self.fcQAccessibleAttributesInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  attributeKeys: fcQAccessibleAttributesInterface_method_callback_attributeKeys,
  attributeValue: fcQAccessibleAttributesInterface_method_callback_attributeValue,
)
proc create*(T: type gen_qaccessible_types.QAccessibleAttributesInterface,
    inst: VirtualQAccessibleAttributesInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleAttributesInterface_new(addr(cQAccessibleAttributesInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleAttributesInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc contentSize*(self: gen_qaccessible_types.QAccessibleViewportInterface): gen_qsize_types.QSizeF =
  gen_qsize_types.QSizeF(h: fcQAccessibleViewportInterface_contentSize(self.h), owned: true)

proc position*(self: gen_qaccessible_types.QAccessibleViewportInterface): gen_qpoint_types.QPointF =
  gen_qpoint_types.QPointF(h: fcQAccessibleViewportInterface_position(self.h), owned: true)

proc viewportSize*(self: gen_qaccessible_types.QAccessibleViewportInterface): gen_qsize_types.QSizeF =
  gen_qsize_types.QSizeF(h: fcQAccessibleViewportInterface_viewportSize(self.h), owned: true)

proc isIndexed*(self: gen_qaccessible_types.QAccessibleViewportInterface): bool =
  fcQAccessibleViewportInterface_isIndexed(self.h)

proc setPosition*(self: gen_qaccessible_types.QAccessibleViewportInterface, position: gen_qpoint_types.QPointF): void =
  fcQAccessibleViewportInterface_setPosition(self.h, position.h)

type QAccessibleViewportInterfacecontentSizeProc* = proc(self: QAccessibleViewportInterface): gen_qsize_types.QSizeF {.raises: [], gcsafe.}
type QAccessibleViewportInterfacepositionProc* = proc(self: QAccessibleViewportInterface): gen_qpoint_types.QPointF {.raises: [], gcsafe.}
type QAccessibleViewportInterfaceviewportSizeProc* = proc(self: QAccessibleViewportInterface): gen_qsize_types.QSizeF {.raises: [], gcsafe.}
type QAccessibleViewportInterfaceisIndexedProc* = proc(self: QAccessibleViewportInterface): bool {.raises: [], gcsafe.}
type QAccessibleViewportInterfacesetPositionProc* = proc(self: QAccessibleViewportInterface, position: gen_qpoint_types.QPointF): void {.raises: [], gcsafe.}

type QAccessibleViewportInterfaceVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleViewportInterfaceVTable
  contentSize*: QAccessibleViewportInterfacecontentSizeProc
  position*: QAccessibleViewportInterfacepositionProc
  viewportSize*: QAccessibleViewportInterfaceviewportSizeProc
  isIndexed*: QAccessibleViewportInterfaceisIndexedProc
  setPosition*: QAccessibleViewportInterfacesetPositionProc


proc fcQAccessibleViewportInterface_vtable_callback_contentSize(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
  let self = QAccessibleViewportInterface(h: self)
  var virtualReturn = vtbl[].contentSize(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_vtable_callback_position(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
  let self = QAccessibleViewportInterface(h: self)
  var virtualReturn = vtbl[].position(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_vtable_callback_viewportSize(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
  let self = QAccessibleViewportInterface(h: self)
  var virtualReturn = vtbl[].viewportSize(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_vtable_callback_isIndexed(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
  let self = QAccessibleViewportInterface(h: self)
  var virtualReturn = vtbl[].isIndexed(self)
  virtualReturn

proc fcQAccessibleViewportInterface_vtable_callback_setPosition(self: pointer, position: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
  let self = QAccessibleViewportInterface(h: self)
  let slotval1 = gen_qpoint_types.QPointF(h: position, owned: true)
  vtbl[].setPosition(self, slotval1)

type VirtualQAccessibleViewportInterface* {.inheritable.} = ref object of QAccessibleViewportInterface
  vtbl*: cQAccessibleViewportInterfaceVTable

method contentSize*(self: VirtualQAccessibleViewportInterface): gen_qsize_types.QSizeF {.base.} =
  raiseAssert("missing implementation of QAccessibleViewportInterface.contentSize")
method position*(self: VirtualQAccessibleViewportInterface): gen_qpoint_types.QPointF {.base.} =
  raiseAssert("missing implementation of QAccessibleViewportInterface.position")
method viewportSize*(self: VirtualQAccessibleViewportInterface): gen_qsize_types.QSizeF {.base.} =
  raiseAssert("missing implementation of QAccessibleViewportInterface.viewportSize")
method isIndexed*(self: VirtualQAccessibleViewportInterface): bool {.base.} =
  raiseAssert("missing implementation of QAccessibleViewportInterface.isIndexed")
method setPosition*(self: VirtualQAccessibleViewportInterface, position: gen_qpoint_types.QPointF): void {.base.} =
  raiseAssert("missing implementation of QAccessibleViewportInterface.setPosition")

proc fcQAccessibleViewportInterface_method_callback_contentSize(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleViewportInterface](fcQAccessibleViewportInterface_vdata(self)[])
  var virtualReturn = inst.contentSize()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_method_callback_position(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleViewportInterface](fcQAccessibleViewportInterface_vdata(self)[])
  var virtualReturn = inst.position()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_method_callback_viewportSize(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleViewportInterface](fcQAccessibleViewportInterface_vdata(self)[])
  var virtualReturn = inst.viewportSize()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAccessibleViewportInterface_method_callback_isIndexed(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAccessibleViewportInterface](fcQAccessibleViewportInterface_vdata(self)[])
  var virtualReturn = inst.isIndexed()
  virtualReturn

proc fcQAccessibleViewportInterface_method_callback_setPosition(self: pointer, position: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAccessibleViewportInterface](fcQAccessibleViewportInterface_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPointF(h: position, owned: true)
  inst.setPosition(slotval1)


proc create*(T: type gen_qaccessible_types.QAccessibleViewportInterface,
    vtbl: ref QAccessibleViewportInterfaceVTable = nil): gen_qaccessible_types.QAccessibleViewportInterface =
  let vtbl = if vtbl == nil: new QAccessibleViewportInterfaceVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleViewportInterfaceVTable](fcQAccessibleViewportInterface_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].contentSize):
    vtbl[].vtbl.contentSize = fcQAccessibleViewportInterface_vtable_callback_contentSize
  if not isNil(vtbl[].position):
    vtbl[].vtbl.position = fcQAccessibleViewportInterface_vtable_callback_position
  if not isNil(vtbl[].viewportSize):
    vtbl[].vtbl.viewportSize = fcQAccessibleViewportInterface_vtable_callback_viewportSize
  if not isNil(vtbl[].isIndexed):
    vtbl[].vtbl.isIndexed = fcQAccessibleViewportInterface_vtable_callback_isIndexed
  if not isNil(vtbl[].setPosition):
    vtbl[].vtbl.setPosition = fcQAccessibleViewportInterface_vtable_callback_setPosition
  let tmp = gen_qaccessible_types.QAccessibleViewportInterface(h: fcQAccessibleViewportInterface_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQAccessibleViewportInterface_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleViewportInterface_mvtbl = cQAccessibleViewportInterfaceVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleViewportInterface()[])](self.fcQAccessibleViewportInterface_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  contentSize: fcQAccessibleViewportInterface_method_callback_contentSize,
  position: fcQAccessibleViewportInterface_method_callback_position,
  viewportSize: fcQAccessibleViewportInterface_method_callback_viewportSize,
  isIndexed: fcQAccessibleViewportInterface_method_callback_isIndexed,
  setPosition: fcQAccessibleViewportInterface_method_callback_setPosition,
)
proc create*(T: type gen_qaccessible_types.QAccessibleViewportInterface,
    inst: VirtualQAccessibleViewportInterface) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleViewportInterface_new(addr(cQAccessibleViewportInterface_mvtbl), csize_t(sizeof(pointer)))
  fcQAccessibleViewportInterface_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc typeX*(self: gen_qaccessible_types.QAccessibleEvent): cint =
  cint(fcQAccessibleEvent_typeX(self.h))

proc objectX*(self: gen_qaccessible_types.QAccessibleEvent): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAccessibleEvent_objectX(self.h), owned: false)

proc uniqueId*(self: gen_qaccessible_types.QAccessibleEvent): cuint =
  fcQAccessibleEvent_uniqueId(self.h)

proc setChild*(self: gen_qaccessible_types.QAccessibleEvent, chld: cint): void =
  fcQAccessibleEvent_setChild(self.h, chld)

proc child*(self: gen_qaccessible_types.QAccessibleEvent): cint =
  fcQAccessibleEvent_child(self.h)

proc accessibleInterface*(self: gen_qaccessible_types.QAccessibleEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleEvent_accessibleInterface(self.h), owned: false)

type QAccessibleEventaccessibleInterfaceProc* = proc(self: QAccessibleEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleEventVTable
  accessibleInterface*: QAccessibleEventaccessibleInterfaceProc

proc QAccessibleEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleEventVTable](fcQAccessibleEvent_vdata(self)[])
  let self = QAccessibleEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleEvent* {.inheritable.} = ref object of QAccessibleEvent
  vtbl*: cQAccessibleEventVTable

method accessibleInterface*(self: VirtualQAccessibleEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleEventaccessibleInterface(self[])

proc fcQAccessibleEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleEvent](fcQAccessibleEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleEvent,
    obj: gen_qobject_types.QObject, typ: cint,
    vtbl: ref QAccessibleEventVTable = nil): gen_qaccessible_types.QAccessibleEvent =
  let vtbl = if vtbl == nil: new QAccessibleEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleEventVTable](fcQAccessibleEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleEvent(h: fcQAccessibleEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, cint(typ)), owned: true)
  fcQAccessibleEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, typ: cint,
    vtbl: ref QAccessibleEventVTable = nil): gen_qaccessible_types.QAccessibleEvent =
  let vtbl = if vtbl == nil: new QAccessibleEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleEventVTable](fcQAccessibleEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleEvent(h: fcQAccessibleEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, cint(typ)), owned: true)
  fcQAccessibleEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleEvent_mvtbl = cQAccessibleEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleEvent()[])](self.fcQAccessibleEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleEvent,
    obj: gen_qobject_types.QObject, typ: cint,
    inst: VirtualQAccessibleEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleEvent_new(addr(cQAccessibleEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, cint(typ))
  fcQAccessibleEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, typ: cint,
    inst: VirtualQAccessibleEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleEvent_new2(addr(cQAccessibleEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, cint(typ))
  fcQAccessibleEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc changedStates*(self: gen_qaccessible_types.QAccessibleStateChangeEvent): gen_qaccessible_base_types.QAccessibleState =
  gen_qaccessible_base_types.QAccessibleState(h: fcQAccessibleStateChangeEvent_changedStates(self.h), owned: true)

type QAccessibleStateChangeEventaccessibleInterfaceProc* = proc(self: QAccessibleStateChangeEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleStateChangeEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleStateChangeEventVTable
  accessibleInterface*: QAccessibleStateChangeEventaccessibleInterfaceProc

proc QAccessibleStateChangeEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleStateChangeEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleStateChangeEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleStateChangeEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleStateChangeEventVTable](fcQAccessibleStateChangeEvent_vdata(self)[])
  let self = QAccessibleStateChangeEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleStateChangeEvent* {.inheritable.} = ref object of QAccessibleStateChangeEvent
  vtbl*: cQAccessibleStateChangeEventVTable

method accessibleInterface*(self: VirtualQAccessibleStateChangeEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleStateChangeEventaccessibleInterface(self[])

proc fcQAccessibleStateChangeEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleStateChangeEvent](fcQAccessibleStateChangeEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleStateChangeEvent,
    obj: gen_qobject_types.QObject, state: gen_qaccessible_base_types.QAccessibleState,
    vtbl: ref QAccessibleStateChangeEventVTable = nil): gen_qaccessible_types.QAccessibleStateChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleStateChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleStateChangeEventVTable](fcQAccessibleStateChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleStateChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleStateChangeEvent(h: fcQAccessibleStateChangeEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, state.h), owned: true)
  fcQAccessibleStateChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleStateChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, state: gen_qaccessible_base_types.QAccessibleState,
    vtbl: ref QAccessibleStateChangeEventVTable = nil): gen_qaccessible_types.QAccessibleStateChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleStateChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleStateChangeEventVTable](fcQAccessibleStateChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleStateChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleStateChangeEvent(h: fcQAccessibleStateChangeEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, state.h), owned: true)
  fcQAccessibleStateChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleStateChangeEvent_mvtbl = cQAccessibleStateChangeEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleStateChangeEvent()[])](self.fcQAccessibleStateChangeEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleStateChangeEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleStateChangeEvent,
    obj: gen_qobject_types.QObject, state: gen_qaccessible_base_types.QAccessibleState,
    inst: VirtualQAccessibleStateChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleStateChangeEvent_new(addr(cQAccessibleStateChangeEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, state.h)
  fcQAccessibleStateChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleStateChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, state: gen_qaccessible_base_types.QAccessibleState,
    inst: VirtualQAccessibleStateChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleStateChangeEvent_new2(addr(cQAccessibleStateChangeEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, state.h)
  fcQAccessibleStateChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc setCursorPosition*(self: gen_qaccessible_types.QAccessibleTextCursorEvent, position: cint): void =
  fcQAccessibleTextCursorEvent_setCursorPosition(self.h, position)

proc cursorPosition*(self: gen_qaccessible_types.QAccessibleTextCursorEvent): cint =
  fcQAccessibleTextCursorEvent_cursorPosition(self.h)

type QAccessibleTextCursorEventaccessibleInterfaceProc* = proc(self: QAccessibleTextCursorEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTextCursorEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextCursorEventVTable
  accessibleInterface*: QAccessibleTextCursorEventaccessibleInterfaceProc

proc QAccessibleTextCursorEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTextCursorEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTextCursorEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTextCursorEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextCursorEventVTable](fcQAccessibleTextCursorEvent_vdata(self)[])
  let self = QAccessibleTextCursorEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTextCursorEvent* {.inheritable.} = ref object of QAccessibleTextCursorEvent
  vtbl*: cQAccessibleTextCursorEventVTable

method accessibleInterface*(self: VirtualQAccessibleTextCursorEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTextCursorEventaccessibleInterface(self[])

proc fcQAccessibleTextCursorEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextCursorEvent](fcQAccessibleTextCursorEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTextCursorEvent,
    obj: gen_qobject_types.QObject, cursorPos: cint,
    vtbl: ref QAccessibleTextCursorEventVTable = nil): gen_qaccessible_types.QAccessibleTextCursorEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextCursorEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextCursorEventVTable](fcQAccessibleTextCursorEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextCursorEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextCursorEvent(h: fcQAccessibleTextCursorEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, cursorPos), owned: true)
  fcQAccessibleTextCursorEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTextCursorEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, cursorPos: cint,
    vtbl: ref QAccessibleTextCursorEventVTable = nil): gen_qaccessible_types.QAccessibleTextCursorEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextCursorEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextCursorEventVTable](fcQAccessibleTextCursorEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextCursorEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextCursorEvent(h: fcQAccessibleTextCursorEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, cursorPos), owned: true)
  fcQAccessibleTextCursorEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextCursorEvent_mvtbl = cQAccessibleTextCursorEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextCursorEvent()[])](self.fcQAccessibleTextCursorEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTextCursorEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextCursorEvent,
    obj: gen_qobject_types.QObject, cursorPos: cint,
    inst: VirtualQAccessibleTextCursorEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextCursorEvent_new(addr(cQAccessibleTextCursorEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, cursorPos)
  fcQAccessibleTextCursorEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTextCursorEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, cursorPos: cint,
    inst: VirtualQAccessibleTextCursorEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextCursorEvent_new2(addr(cQAccessibleTextCursorEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, cursorPos)
  fcQAccessibleTextCursorEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc setSelection*(self: gen_qaccessible_types.QAccessibleTextSelectionEvent, start: cint, endVal: cint): void =
  fcQAccessibleTextSelectionEvent_setSelection(self.h, start, endVal)

proc selectionStart*(self: gen_qaccessible_types.QAccessibleTextSelectionEvent): cint =
  fcQAccessibleTextSelectionEvent_selectionStart(self.h)

proc selectionEnd*(self: gen_qaccessible_types.QAccessibleTextSelectionEvent): cint =
  fcQAccessibleTextSelectionEvent_selectionEnd(self.h)

type QAccessibleTextSelectionEventaccessibleInterfaceProc* = proc(self: QAccessibleTextSelectionEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTextSelectionEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextSelectionEventVTable
  accessibleInterface*: QAccessibleTextSelectionEventaccessibleInterfaceProc

proc QAccessibleTextSelectionEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTextSelectionEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTextSelectionEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTextSelectionEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextSelectionEventVTable](fcQAccessibleTextSelectionEvent_vdata(self)[])
  let self = QAccessibleTextSelectionEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTextSelectionEvent* {.inheritable.} = ref object of QAccessibleTextSelectionEvent
  vtbl*: cQAccessibleTextSelectionEventVTable

method accessibleInterface*(self: VirtualQAccessibleTextSelectionEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTextSelectionEventaccessibleInterface(self[])

proc fcQAccessibleTextSelectionEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextSelectionEvent](fcQAccessibleTextSelectionEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTextSelectionEvent,
    obj: gen_qobject_types.QObject, start: cint, endVal: cint,
    vtbl: ref QAccessibleTextSelectionEventVTable = nil): gen_qaccessible_types.QAccessibleTextSelectionEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextSelectionEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextSelectionEventVTable](fcQAccessibleTextSelectionEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextSelectionEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextSelectionEvent(h: fcQAccessibleTextSelectionEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, start, endVal), owned: true)
  fcQAccessibleTextSelectionEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTextSelectionEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, start: cint, endVal: cint,
    vtbl: ref QAccessibleTextSelectionEventVTable = nil): gen_qaccessible_types.QAccessibleTextSelectionEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextSelectionEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextSelectionEventVTable](fcQAccessibleTextSelectionEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextSelectionEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextSelectionEvent(h: fcQAccessibleTextSelectionEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, start, endVal), owned: true)
  fcQAccessibleTextSelectionEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextSelectionEvent_mvtbl = cQAccessibleTextSelectionEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextSelectionEvent()[])](self.fcQAccessibleTextSelectionEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTextSelectionEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextSelectionEvent,
    obj: gen_qobject_types.QObject, start: cint, endVal: cint,
    inst: VirtualQAccessibleTextSelectionEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextSelectionEvent_new(addr(cQAccessibleTextSelectionEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, start, endVal)
  fcQAccessibleTextSelectionEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTextSelectionEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, start: cint, endVal: cint,
    inst: VirtualQAccessibleTextSelectionEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextSelectionEvent_new2(addr(cQAccessibleTextSelectionEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, start, endVal)
  fcQAccessibleTextSelectionEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc textInserted*(self: gen_qaccessible_types.QAccessibleTextInsertEvent): string =
  let v_ms = fcQAccessibleTextInsertEvent_textInserted(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc changePosition*(self: gen_qaccessible_types.QAccessibleTextInsertEvent): cint =
  fcQAccessibleTextInsertEvent_changePosition(self.h)

type QAccessibleTextInsertEventaccessibleInterfaceProc* = proc(self: QAccessibleTextInsertEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTextInsertEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextInsertEventVTable
  accessibleInterface*: QAccessibleTextInsertEventaccessibleInterfaceProc

proc QAccessibleTextInsertEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTextInsertEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTextInsertEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTextInsertEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextInsertEventVTable](fcQAccessibleTextInsertEvent_vdata(self)[])
  let self = QAccessibleTextInsertEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTextInsertEvent* {.inheritable.} = ref object of QAccessibleTextInsertEvent
  vtbl*: cQAccessibleTextInsertEventVTable

method accessibleInterface*(self: VirtualQAccessibleTextInsertEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTextInsertEventaccessibleInterface(self[])

proc fcQAccessibleTextInsertEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextInsertEvent](fcQAccessibleTextInsertEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTextInsertEvent,
    obj: gen_qobject_types.QObject, position: cint, text: openArray[char],
    vtbl: ref QAccessibleTextInsertEventVTable = nil): gen_qaccessible_types.QAccessibleTextInsertEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextInsertEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextInsertEventVTable](fcQAccessibleTextInsertEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextInsertEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextInsertEvent(h: fcQAccessibleTextInsertEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextInsertEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTextInsertEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, text: openArray[char],
    vtbl: ref QAccessibleTextInsertEventVTable = nil): gen_qaccessible_types.QAccessibleTextInsertEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextInsertEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextInsertEventVTable](fcQAccessibleTextInsertEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextInsertEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextInsertEvent(h: fcQAccessibleTextInsertEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextInsertEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextInsertEvent_mvtbl = cQAccessibleTextInsertEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextInsertEvent()[])](self.fcQAccessibleTextInsertEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTextInsertEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextInsertEvent,
    obj: gen_qobject_types.QObject, position: cint, text: openArray[char],
    inst: VirtualQAccessibleTextInsertEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextInsertEvent_new(addr(cQAccessibleTextInsertEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextInsertEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTextInsertEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, text: openArray[char],
    inst: VirtualQAccessibleTextInsertEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextInsertEvent_new2(addr(cQAccessibleTextInsertEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextInsertEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc textRemoved*(self: gen_qaccessible_types.QAccessibleTextRemoveEvent): string =
  let v_ms = fcQAccessibleTextRemoveEvent_textRemoved(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc changePosition*(self: gen_qaccessible_types.QAccessibleTextRemoveEvent): cint =
  fcQAccessibleTextRemoveEvent_changePosition(self.h)

type QAccessibleTextRemoveEventaccessibleInterfaceProc* = proc(self: QAccessibleTextRemoveEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTextRemoveEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextRemoveEventVTable
  accessibleInterface*: QAccessibleTextRemoveEventaccessibleInterfaceProc

proc QAccessibleTextRemoveEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTextRemoveEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTextRemoveEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTextRemoveEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextRemoveEventVTable](fcQAccessibleTextRemoveEvent_vdata(self)[])
  let self = QAccessibleTextRemoveEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTextRemoveEvent* {.inheritable.} = ref object of QAccessibleTextRemoveEvent
  vtbl*: cQAccessibleTextRemoveEventVTable

method accessibleInterface*(self: VirtualQAccessibleTextRemoveEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTextRemoveEventaccessibleInterface(self[])

proc fcQAccessibleTextRemoveEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextRemoveEvent](fcQAccessibleTextRemoveEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTextRemoveEvent,
    obj: gen_qobject_types.QObject, position: cint, text: openArray[char],
    vtbl: ref QAccessibleTextRemoveEventVTable = nil): gen_qaccessible_types.QAccessibleTextRemoveEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextRemoveEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextRemoveEventVTable](fcQAccessibleTextRemoveEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextRemoveEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextRemoveEvent(h: fcQAccessibleTextRemoveEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextRemoveEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTextRemoveEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, text: openArray[char],
    vtbl: ref QAccessibleTextRemoveEventVTable = nil): gen_qaccessible_types.QAccessibleTextRemoveEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextRemoveEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextRemoveEventVTable](fcQAccessibleTextRemoveEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextRemoveEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextRemoveEvent(h: fcQAccessibleTextRemoveEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextRemoveEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextRemoveEvent_mvtbl = cQAccessibleTextRemoveEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextRemoveEvent()[])](self.fcQAccessibleTextRemoveEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTextRemoveEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextRemoveEvent,
    obj: gen_qobject_types.QObject, position: cint, text: openArray[char],
    inst: VirtualQAccessibleTextRemoveEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextRemoveEvent_new(addr(cQAccessibleTextRemoveEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextRemoveEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTextRemoveEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, text: openArray[char],
    inst: VirtualQAccessibleTextRemoveEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextRemoveEvent_new2(addr(cQAccessibleTextRemoveEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextRemoveEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc textRemoved*(self: gen_qaccessible_types.QAccessibleTextUpdateEvent): string =
  let v_ms = fcQAccessibleTextUpdateEvent_textRemoved(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc textInserted*(self: gen_qaccessible_types.QAccessibleTextUpdateEvent): string =
  let v_ms = fcQAccessibleTextUpdateEvent_textInserted(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc changePosition*(self: gen_qaccessible_types.QAccessibleTextUpdateEvent): cint =
  fcQAccessibleTextUpdateEvent_changePosition(self.h)

type QAccessibleTextUpdateEventaccessibleInterfaceProc* = proc(self: QAccessibleTextUpdateEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTextUpdateEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTextUpdateEventVTable
  accessibleInterface*: QAccessibleTextUpdateEventaccessibleInterfaceProc

proc QAccessibleTextUpdateEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTextUpdateEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTextUpdateEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTextUpdateEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTextUpdateEventVTable](fcQAccessibleTextUpdateEvent_vdata(self)[])
  let self = QAccessibleTextUpdateEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTextUpdateEvent* {.inheritable.} = ref object of QAccessibleTextUpdateEvent
  vtbl*: cQAccessibleTextUpdateEventVTable

method accessibleInterface*(self: VirtualQAccessibleTextUpdateEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTextUpdateEventaccessibleInterface(self[])

proc fcQAccessibleTextUpdateEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTextUpdateEvent](fcQAccessibleTextUpdateEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTextUpdateEvent,
    obj: gen_qobject_types.QObject, position: cint, oldText: openArray[char], text: openArray[char],
    vtbl: ref QAccessibleTextUpdateEventVTable = nil): gen_qaccessible_types.QAccessibleTextUpdateEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextUpdateEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextUpdateEventVTable](fcQAccessibleTextUpdateEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextUpdateEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextUpdateEvent(h: fcQAccessibleTextUpdateEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(oldText) > 0: addr oldText[0] else: nil, len: csize_t(len(oldText))), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextUpdateEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTextUpdateEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, oldText: openArray[char], text: openArray[char],
    vtbl: ref QAccessibleTextUpdateEventVTable = nil): gen_qaccessible_types.QAccessibleTextUpdateEvent =
  let vtbl = if vtbl == nil: new QAccessibleTextUpdateEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTextUpdateEventVTable](fcQAccessibleTextUpdateEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTextUpdateEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTextUpdateEvent(h: fcQAccessibleTextUpdateEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(oldText) > 0: addr oldText[0] else: nil, len: csize_t(len(oldText))), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQAccessibleTextUpdateEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTextUpdateEvent_mvtbl = cQAccessibleTextUpdateEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTextUpdateEvent()[])](self.fcQAccessibleTextUpdateEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTextUpdateEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTextUpdateEvent,
    obj: gen_qobject_types.QObject, position: cint, oldText: openArray[char], text: openArray[char],
    inst: VirtualQAccessibleTextUpdateEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextUpdateEvent_new(addr(cQAccessibleTextUpdateEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, position, struct_seaqt_string(data: if len(oldText) > 0: addr oldText[0] else: nil, len: csize_t(len(oldText))), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextUpdateEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTextUpdateEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, position: cint, oldText: openArray[char], text: openArray[char],
    inst: VirtualQAccessibleTextUpdateEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTextUpdateEvent_new2(addr(cQAccessibleTextUpdateEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, position, struct_seaqt_string(data: if len(oldText) > 0: addr oldText[0] else: nil, len: csize_t(len(oldText))), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQAccessibleTextUpdateEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc setValue*(self: gen_qaccessible_types.QAccessibleValueChangeEvent, val: gen_qvariant_types.QVariant): void =
  fcQAccessibleValueChangeEvent_setValue(self.h, val.h)

proc value*(self: gen_qaccessible_types.QAccessibleValueChangeEvent): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQAccessibleValueChangeEvent_value(self.h), owned: true)

type QAccessibleValueChangeEventaccessibleInterfaceProc* = proc(self: QAccessibleValueChangeEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleValueChangeEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleValueChangeEventVTable
  accessibleInterface*: QAccessibleValueChangeEventaccessibleInterfaceProc

proc QAccessibleValueChangeEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleValueChangeEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleValueChangeEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleValueChangeEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleValueChangeEventVTable](fcQAccessibleValueChangeEvent_vdata(self)[])
  let self = QAccessibleValueChangeEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleValueChangeEvent* {.inheritable.} = ref object of QAccessibleValueChangeEvent
  vtbl*: cQAccessibleValueChangeEventVTable

method accessibleInterface*(self: VirtualQAccessibleValueChangeEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleValueChangeEventaccessibleInterface(self[])

proc fcQAccessibleValueChangeEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleValueChangeEvent](fcQAccessibleValueChangeEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleValueChangeEvent,
    obj: gen_qobject_types.QObject, val: gen_qvariant_types.QVariant,
    vtbl: ref QAccessibleValueChangeEventVTable = nil): gen_qaccessible_types.QAccessibleValueChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleValueChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleValueChangeEventVTable](fcQAccessibleValueChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleValueChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleValueChangeEvent(h: fcQAccessibleValueChangeEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, val.h), owned: true)
  fcQAccessibleValueChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleValueChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, val: gen_qvariant_types.QVariant,
    vtbl: ref QAccessibleValueChangeEventVTable = nil): gen_qaccessible_types.QAccessibleValueChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleValueChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleValueChangeEventVTable](fcQAccessibleValueChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleValueChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleValueChangeEvent(h: fcQAccessibleValueChangeEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, val.h), owned: true)
  fcQAccessibleValueChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleValueChangeEvent_mvtbl = cQAccessibleValueChangeEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleValueChangeEvent()[])](self.fcQAccessibleValueChangeEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleValueChangeEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleValueChangeEvent,
    obj: gen_qobject_types.QObject, val: gen_qvariant_types.QVariant,
    inst: VirtualQAccessibleValueChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleValueChangeEvent_new(addr(cQAccessibleValueChangeEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, val.h)
  fcQAccessibleValueChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleValueChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, val: gen_qvariant_types.QVariant,
    inst: VirtualQAccessibleValueChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleValueChangeEvent_new2(addr(cQAccessibleValueChangeEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, val.h)
  fcQAccessibleValueChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc setModelChangeType*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent, changeType: cint): void =
  fcQAccessibleTableModelChangeEvent_setModelChangeType(self.h, cint(changeType))

proc modelChangeType*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): cint =
  cint(fcQAccessibleTableModelChangeEvent_modelChangeType(self.h))

proc setFirstRow*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent, row: cint): void =
  fcQAccessibleTableModelChangeEvent_setFirstRow(self.h, row)

proc setFirstColumn*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent, col: cint): void =
  fcQAccessibleTableModelChangeEvent_setFirstColumn(self.h, col)

proc setLastRow*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent, row: cint): void =
  fcQAccessibleTableModelChangeEvent_setLastRow(self.h, row)

proc setLastColumn*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent, col: cint): void =
  fcQAccessibleTableModelChangeEvent_setLastColumn(self.h, col)

proc firstRow*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): cint =
  fcQAccessibleTableModelChangeEvent_firstRow(self.h)

proc firstColumn*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): cint =
  fcQAccessibleTableModelChangeEvent_firstColumn(self.h)

proc lastRow*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): cint =
  fcQAccessibleTableModelChangeEvent_lastRow(self.h)

proc lastColumn*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): cint =
  fcQAccessibleTableModelChangeEvent_lastColumn(self.h)

type QAccessibleTableModelChangeEventaccessibleInterfaceProc* = proc(self: QAccessibleTableModelChangeEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleTableModelChangeEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleTableModelChangeEventVTable
  accessibleInterface*: QAccessibleTableModelChangeEventaccessibleInterfaceProc

proc QAccessibleTableModelChangeEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleTableModelChangeEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleTableModelChangeEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleTableModelChangeEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleTableModelChangeEventVTable](fcQAccessibleTableModelChangeEvent_vdata(self)[])
  let self = QAccessibleTableModelChangeEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleTableModelChangeEvent* {.inheritable.} = ref object of QAccessibleTableModelChangeEvent
  vtbl*: cQAccessibleTableModelChangeEventVTable

method accessibleInterface*(self: VirtualQAccessibleTableModelChangeEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleTableModelChangeEventaccessibleInterface(self[])

proc fcQAccessibleTableModelChangeEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleTableModelChangeEvent](fcQAccessibleTableModelChangeEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleTableModelChangeEvent,
    obj: gen_qobject_types.QObject, changeType: cint,
    vtbl: ref QAccessibleTableModelChangeEventVTable = nil): gen_qaccessible_types.QAccessibleTableModelChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleTableModelChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTableModelChangeEventVTable](fcQAccessibleTableModelChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTableModelChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTableModelChangeEvent(h: fcQAccessibleTableModelChangeEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), obj.h, cint(changeType)), owned: true)
  fcQAccessibleTableModelChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleTableModelChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, changeType: cint,
    vtbl: ref QAccessibleTableModelChangeEventVTable = nil): gen_qaccessible_types.QAccessibleTableModelChangeEvent =
  let vtbl = if vtbl == nil: new QAccessibleTableModelChangeEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleTableModelChangeEventVTable](fcQAccessibleTableModelChangeEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleTableModelChangeEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleTableModelChangeEvent(h: fcQAccessibleTableModelChangeEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, cint(changeType)), owned: true)
  fcQAccessibleTableModelChangeEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleTableModelChangeEvent_mvtbl = cQAccessibleTableModelChangeEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleTableModelChangeEvent()[])](self.fcQAccessibleTableModelChangeEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleTableModelChangeEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleTableModelChangeEvent,
    obj: gen_qobject_types.QObject, changeType: cint,
    inst: VirtualQAccessibleTableModelChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTableModelChangeEvent_new(addr(cQAccessibleTableModelChangeEvent_mvtbl), csize_t(sizeof(pointer)), obj.h, cint(changeType))
  fcQAccessibleTableModelChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleTableModelChangeEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, changeType: cint,
    inst: VirtualQAccessibleTableModelChangeEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleTableModelChangeEvent_new2(addr(cQAccessibleTableModelChangeEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, cint(changeType))
  fcQAccessibleTableModelChangeEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc message*(self: gen_qaccessible_types.QAccessibleAnnouncementEvent): string =
  let v_ms = fcQAccessibleAnnouncementEvent_message(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc politeness*(self: gen_qaccessible_types.QAccessibleAnnouncementEvent): cint =
  cint(fcQAccessibleAnnouncementEvent_politeness(self.h))

proc setPoliteness*(self: gen_qaccessible_types.QAccessibleAnnouncementEvent, politeness: cint): void =
  fcQAccessibleAnnouncementEvent_setPoliteness(self.h, cint(politeness))

type QAccessibleAnnouncementEventaccessibleInterfaceProc* = proc(self: QAccessibleAnnouncementEvent): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}

type QAccessibleAnnouncementEventVTable* {.inheritable, pure.} = object
  vtbl: cQAccessibleAnnouncementEventVTable
  accessibleInterface*: QAccessibleAnnouncementEventaccessibleInterfaceProc

proc QAccessibleAnnouncementEventaccessibleInterface*(self: gen_qaccessible_types.QAccessibleAnnouncementEvent): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQAccessibleAnnouncementEvent_virtualbase_accessibleInterface(self.h), owned: false)


proc fcQAccessibleAnnouncementEvent_vtable_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAccessibleAnnouncementEventVTable](fcQAccessibleAnnouncementEvent_vdata(self)[])
  let self = QAccessibleAnnouncementEvent(h: self)
  var virtualReturn = vtbl[].accessibleInterface(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQAccessibleAnnouncementEvent* {.inheritable.} = ref object of QAccessibleAnnouncementEvent
  vtbl*: cQAccessibleAnnouncementEventVTable

method accessibleInterface*(self: VirtualQAccessibleAnnouncementEvent): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QAccessibleAnnouncementEventaccessibleInterface(self[])

proc fcQAccessibleAnnouncementEvent_method_callback_accessibleInterface(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAccessibleAnnouncementEvent](fcQAccessibleAnnouncementEvent_vdata(self)[])
  var virtualReturn = inst.accessibleInterface()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qaccessible_types.QAccessibleAnnouncementEvent,
    objectVal: gen_qobject_types.QObject, message: openArray[char],
    vtbl: ref QAccessibleAnnouncementEventVTable = nil): gen_qaccessible_types.QAccessibleAnnouncementEvent =
  let vtbl = if vtbl == nil: new QAccessibleAnnouncementEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleAnnouncementEventVTable](fcQAccessibleAnnouncementEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleAnnouncementEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleAnnouncementEvent(h: fcQAccessibleAnnouncementEvent_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), objectVal.h, struct_seaqt_string(data: if len(message) > 0: addr message[0] else: nil, len: csize_t(len(message)))), owned: true)
  fcQAccessibleAnnouncementEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qaccessible_types.QAccessibleAnnouncementEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, message: openArray[char],
    vtbl: ref QAccessibleAnnouncementEventVTable = nil): gen_qaccessible_types.QAccessibleAnnouncementEvent =
  let vtbl = if vtbl == nil: new QAccessibleAnnouncementEventVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAccessibleAnnouncementEventVTable](fcQAccessibleAnnouncementEvent_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].accessibleInterface):
    vtbl[].vtbl.accessibleInterface = fcQAccessibleAnnouncementEvent_vtable_callback_accessibleInterface
  let tmp = gen_qaccessible_types.QAccessibleAnnouncementEvent(h: fcQAccessibleAnnouncementEvent_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), iface.h, struct_seaqt_string(data: if len(message) > 0: addr message[0] else: nil, len: csize_t(len(message)))), owned: true)
  fcQAccessibleAnnouncementEvent_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAccessibleAnnouncementEvent_mvtbl = cQAccessibleAnnouncementEventVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAccessibleAnnouncementEvent()[])](self.fcQAccessibleAnnouncementEvent_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  accessibleInterface: fcQAccessibleAnnouncementEvent_method_callback_accessibleInterface,
)
proc create*(T: type gen_qaccessible_types.QAccessibleAnnouncementEvent,
    objectVal: gen_qobject_types.QObject, message: openArray[char],
    inst: VirtualQAccessibleAnnouncementEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleAnnouncementEvent_new(addr(cQAccessibleAnnouncementEvent_mvtbl), csize_t(sizeof(pointer)), objectVal.h, struct_seaqt_string(data: if len(message) > 0: addr message[0] else: nil, len: csize_t(len(message))))
  fcQAccessibleAnnouncementEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qaccessible_types.QAccessibleAnnouncementEvent,
    iface: gen_qaccessible_types.QAccessibleInterface, message: openArray[char],
    inst: VirtualQAccessibleAnnouncementEvent) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAccessibleAnnouncementEvent_new2(addr(cQAccessibleAnnouncementEvent_mvtbl), csize_t(sizeof(pointer)), iface.h, struct_seaqt_string(data: if len(message) > 0: addr message[0] else: nil, len: csize_t(len(message))))
  fcQAccessibleAnnouncementEvent_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

