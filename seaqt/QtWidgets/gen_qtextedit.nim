import ./qtwidgets_pkg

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


type QTextEditLineWrapModeEnum* = distinct cint
template NoWrap*(_: type QTextEditLineWrapModeEnum): untyped = 0
template WidgetWidth*(_: type QTextEditLineWrapModeEnum): untyped = 1
template FixedPixelWidth*(_: type QTextEditLineWrapModeEnum): untyped = 2
template FixedColumnWidth*(_: type QTextEditLineWrapModeEnum): untyped = 3


type QTextEditAutoFormattingFlagEnum* = distinct cint
template AutoNone*(_: type QTextEditAutoFormattingFlagEnum): untyped = 0
template AutoBulletList*(_: type QTextEditAutoFormattingFlagEnum): untyped = 1
template AutoAll*(_: type QTextEditAutoFormattingFlagEnum): untyped = 4294967295


import ./gen_qtextedit_types
export gen_qtextedit_types

import
  ../QtCore/gen_qcoreevent_types,
  ../QtCore/gen_qmargins_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qmimedata_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qregexp_types,
  ../QtCore/gen_qregularexpression_types,
  ../QtCore/gen_qsize_types,
  ../QtCore/gen_qurl_types,
  ../QtCore/gen_qvariant_types,
  ../QtGui/gen_qcolor_types,
  ../QtGui/gen_qevent_types,
  ../QtGui/gen_qfont_types,
  ../QtGui/gen_qpagedpaintdevice_types,
  ../QtGui/gen_qpaintdevice_types,
  ../QtGui/gen_qpaintengine_types,
  ../QtGui/gen_qpainter_types,
  ../QtGui/gen_qtextcursor_types,
  ../QtGui/gen_qtextdocument_types,
  ../QtGui/gen_qtextformat_types,
  ./gen_qabstractscrollarea,
  ./gen_qmenu_types,
  ./gen_qstyleoption_types,
  ./gen_qwidget_types
export
  gen_qcoreevent_types,
  gen_qmargins_types,
  gen_qmetaobject_types,
  gen_qmimedata_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qregexp_types,
  gen_qregularexpression_types,
  gen_qsize_types,
  gen_qurl_types,
  gen_qvariant_types,
  gen_qcolor_types,
  gen_qevent_types,
  gen_qfont_types,
  gen_qpagedpaintdevice_types,
  gen_qpaintdevice_types,
  gen_qpaintengine_types,
  gen_qpainter_types,
  gen_qtextcursor_types,
  gen_qtextdocument_types,
  gen_qtextformat_types,
  gen_qabstractscrollarea,
  gen_qmenu_types,
  gen_qstyleoption_types,
  gen_qwidget_types

type cQTextEdit*{.exportc: "QTextEdit", incompleteStruct.} = object
type cQTextEditExtraSelection*{.exportc: "QTextEdit__ExtraSelection", incompleteStruct.} = object

proc fcQTextEdit_metaObject(self: pointer): pointer {.importc: "QTextEdit_metaObject".}
proc fcQTextEdit_metacast(self: pointer, param1: cstring): pointer {.importc: "QTextEdit_metacast".}
proc fcQTextEdit_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QTextEdit_metacall".}
proc fcQTextEdit_trS(s: cstring): struct_seaqt_string {.importc: "QTextEdit_tr_s".}
proc fcQTextEdit_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QTextEdit_trUtf8_s".}
proc fcQTextEdit_setDocument(self: pointer, document: pointer): void {.importc: "QTextEdit_setDocument".}
proc fcQTextEdit_document(self: pointer): pointer {.importc: "QTextEdit_document".}
proc fcQTextEdit_setPlaceholderText(self: pointer, placeholderText: struct_seaqt_string): void {.importc: "QTextEdit_setPlaceholderText".}
proc fcQTextEdit_placeholderText(self: pointer): struct_seaqt_string {.importc: "QTextEdit_placeholderText".}
proc fcQTextEdit_setTextCursor(self: pointer, cursor: pointer): void {.importc: "QTextEdit_setTextCursor".}
proc fcQTextEdit_textCursor(self: pointer): pointer {.importc: "QTextEdit_textCursor".}
proc fcQTextEdit_isReadOnly(self: pointer): bool {.importc: "QTextEdit_isReadOnly".}
proc fcQTextEdit_setReadOnly(self: pointer, ro: bool): void {.importc: "QTextEdit_setReadOnly".}
proc fcQTextEdit_setTextInteractionFlags(self: pointer, flags: cint): void {.importc: "QTextEdit_setTextInteractionFlags".}
proc fcQTextEdit_textInteractionFlags(self: pointer): cint {.importc: "QTextEdit_textInteractionFlags".}
proc fcQTextEdit_fontPointSize(self: pointer): float64 {.importc: "QTextEdit_fontPointSize".}
proc fcQTextEdit_fontFamily(self: pointer): struct_seaqt_string {.importc: "QTextEdit_fontFamily".}
proc fcQTextEdit_fontWeight(self: pointer): cint {.importc: "QTextEdit_fontWeight".}
proc fcQTextEdit_fontUnderline(self: pointer): bool {.importc: "QTextEdit_fontUnderline".}
proc fcQTextEdit_fontItalic(self: pointer): bool {.importc: "QTextEdit_fontItalic".}
proc fcQTextEdit_textColor(self: pointer): pointer {.importc: "QTextEdit_textColor".}
proc fcQTextEdit_textBackgroundColor(self: pointer): pointer {.importc: "QTextEdit_textBackgroundColor".}
proc fcQTextEdit_currentFont(self: pointer): pointer {.importc: "QTextEdit_currentFont".}
proc fcQTextEdit_alignment(self: pointer): cint {.importc: "QTextEdit_alignment".}
proc fcQTextEdit_mergeCurrentCharFormat(self: pointer, modifier: pointer): void {.importc: "QTextEdit_mergeCurrentCharFormat".}
proc fcQTextEdit_setCurrentCharFormat(self: pointer, format: pointer): void {.importc: "QTextEdit_setCurrentCharFormat".}
proc fcQTextEdit_currentCharFormat(self: pointer): pointer {.importc: "QTextEdit_currentCharFormat".}
proc fcQTextEdit_autoFormatting(self: pointer): cint {.importc: "QTextEdit_autoFormatting".}
proc fcQTextEdit_setAutoFormatting(self: pointer, features: cint): void {.importc: "QTextEdit_setAutoFormatting".}
proc fcQTextEdit_tabChangesFocus(self: pointer): bool {.importc: "QTextEdit_tabChangesFocus".}
proc fcQTextEdit_setTabChangesFocus(self: pointer, b: bool): void {.importc: "QTextEdit_setTabChangesFocus".}
proc fcQTextEdit_setDocumentTitle(self: pointer, title: struct_seaqt_string): void {.importc: "QTextEdit_setDocumentTitle".}
proc fcQTextEdit_documentTitle(self: pointer): struct_seaqt_string {.importc: "QTextEdit_documentTitle".}
proc fcQTextEdit_isUndoRedoEnabled(self: pointer): bool {.importc: "QTextEdit_isUndoRedoEnabled".}
proc fcQTextEdit_setUndoRedoEnabled(self: pointer, enable: bool): void {.importc: "QTextEdit_setUndoRedoEnabled".}
proc fcQTextEdit_lineWrapMode(self: pointer): cint {.importc: "QTextEdit_lineWrapMode".}
proc fcQTextEdit_setLineWrapMode(self: pointer, mode: cint): void {.importc: "QTextEdit_setLineWrapMode".}
proc fcQTextEdit_lineWrapColumnOrWidth(self: pointer): cint {.importc: "QTextEdit_lineWrapColumnOrWidth".}
proc fcQTextEdit_setLineWrapColumnOrWidth(self: pointer, w: cint): void {.importc: "QTextEdit_setLineWrapColumnOrWidth".}
proc fcQTextEdit_wordWrapMode(self: pointer): cint {.importc: "QTextEdit_wordWrapMode".}
proc fcQTextEdit_setWordWrapMode(self: pointer, policy: cint): void {.importc: "QTextEdit_setWordWrapMode".}
proc fcQTextEdit_find_QString(self: pointer, exp: struct_seaqt_string): bool {.importc: "QTextEdit_find_QString".}
proc fcQTextEdit_find_QRegExp(self: pointer, exp: pointer): bool {.importc: "QTextEdit_find_QRegExp".}
proc fcQTextEdit_find_QRegularExpression(self: pointer, exp: pointer): bool {.importc: "QTextEdit_find_QRegularExpression".}
proc fcQTextEdit_toPlainText(self: pointer): struct_seaqt_string {.importc: "QTextEdit_toPlainText".}
proc fcQTextEdit_toHtml(self: pointer): struct_seaqt_string {.importc: "QTextEdit_toHtml".}
proc fcQTextEdit_toMarkdown(self: pointer): struct_seaqt_string {.importc: "QTextEdit_toMarkdown".}
proc fcQTextEdit_ensureCursorVisible(self: pointer): void {.importc: "QTextEdit_ensureCursorVisible".}
proc fcQTextEdit_loadResource(self: pointer, typeVal: cint, name: pointer): pointer {.importc: "QTextEdit_loadResource".}
proc fcQTextEdit_createStandardContextMenu(self: pointer): pointer {.importc: "QTextEdit_createStandardContextMenu".}
proc fcQTextEdit_createStandardContextMenuPosition(self: pointer, position: pointer): pointer {.importc: "QTextEdit_createStandardContextMenu_position".}
proc fcQTextEdit_cursorForPosition(self: pointer, pos: pointer): pointer {.importc: "QTextEdit_cursorForPosition".}
proc fcQTextEdit_cursorRectCursor(self: pointer, cursor: pointer): pointer {.importc: "QTextEdit_cursorRect_cursor".}
proc fcQTextEdit_cursorRect(self: pointer): pointer {.importc: "QTextEdit_cursorRect".}
proc fcQTextEdit_anchorAt(self: pointer, pos: pointer): struct_seaqt_string {.importc: "QTextEdit_anchorAt".}
proc fcQTextEdit_overwriteMode(self: pointer): bool {.importc: "QTextEdit_overwriteMode".}
proc fcQTextEdit_setOverwriteMode(self: pointer, overwrite: bool): void {.importc: "QTextEdit_setOverwriteMode".}
proc fcQTextEdit_tabStopWidth(self: pointer): cint {.importc: "QTextEdit_tabStopWidth".}
proc fcQTextEdit_setTabStopWidth(self: pointer, width: cint): void {.importc: "QTextEdit_setTabStopWidth".}
proc fcQTextEdit_tabStopDistance(self: pointer): float64 {.importc: "QTextEdit_tabStopDistance".}
proc fcQTextEdit_setTabStopDistance(self: pointer, distance: float64): void {.importc: "QTextEdit_setTabStopDistance".}
proc fcQTextEdit_cursorWidth(self: pointer): cint {.importc: "QTextEdit_cursorWidth".}
proc fcQTextEdit_setCursorWidth(self: pointer, width: cint): void {.importc: "QTextEdit_setCursorWidth".}
proc fcQTextEdit_acceptRichText(self: pointer): bool {.importc: "QTextEdit_acceptRichText".}
proc fcQTextEdit_setAcceptRichText(self: pointer, accept: bool): void {.importc: "QTextEdit_setAcceptRichText".}
proc fcQTextEdit_setExtraSelections(self: pointer, selections: struct_seaqt_array): void {.importc: "QTextEdit_setExtraSelections".}
proc fcQTextEdit_extraSelections(self: pointer): struct_seaqt_array {.importc: "QTextEdit_extraSelections".}
proc fcQTextEdit_moveCursorOperation(self: pointer, operation: cint): void {.importc: "QTextEdit_moveCursor_operation".}
proc fcQTextEdit_canPaste(self: pointer): bool {.importc: "QTextEdit_canPaste".}
proc fcQTextEdit_print(self: pointer, printer: pointer): void {.importc: "QTextEdit_print".}
proc fcQTextEdit_inputMethodQueryProperty(self: pointer, property: cint): pointer {.importc: "QTextEdit_inputMethodQuery_property".}
proc fcQTextEdit_inputMethodQueryQueryArgument(self: pointer, query: cint, argument: pointer): pointer {.importc: "QTextEdit_inputMethodQuery_query_argument".}
proc fcQTextEdit_setFontPointSize(self: pointer, s: float64): void {.importc: "QTextEdit_setFontPointSize".}
proc fcQTextEdit_setFontFamily(self: pointer, fontFamily: struct_seaqt_string): void {.importc: "QTextEdit_setFontFamily".}
proc fcQTextEdit_setFontWeight(self: pointer, w: cint): void {.importc: "QTextEdit_setFontWeight".}
proc fcQTextEdit_setFontUnderline(self: pointer, b: bool): void {.importc: "QTextEdit_setFontUnderline".}
proc fcQTextEdit_setFontItalic(self: pointer, b: bool): void {.importc: "QTextEdit_setFontItalic".}
proc fcQTextEdit_setTextColor(self: pointer, c: pointer): void {.importc: "QTextEdit_setTextColor".}
proc fcQTextEdit_setTextBackgroundColor(self: pointer, c: pointer): void {.importc: "QTextEdit_setTextBackgroundColor".}
proc fcQTextEdit_setCurrentFont(self: pointer, f: pointer): void {.importc: "QTextEdit_setCurrentFont".}
proc fcQTextEdit_setAlignment(self: pointer, a: cint): void {.importc: "QTextEdit_setAlignment".}
proc fcQTextEdit_setPlainText(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_setPlainText".}
proc fcQTextEdit_setHtml(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_setHtml".}
proc fcQTextEdit_setMarkdown(self: pointer, markdown: struct_seaqt_string): void {.importc: "QTextEdit_setMarkdown".}
proc fcQTextEdit_setText(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_setText".}
proc fcQTextEdit_cut(self: pointer): void {.importc: "QTextEdit_cut".}
proc fcQTextEdit_copy(self: pointer): void {.importc: "QTextEdit_copy".}
proc fcQTextEdit_paste(self: pointer): void {.importc: "QTextEdit_paste".}
proc fcQTextEdit_undo(self: pointer): void {.importc: "QTextEdit_undo".}
proc fcQTextEdit_redo(self: pointer): void {.importc: "QTextEdit_redo".}
proc fcQTextEdit_clear(self: pointer): void {.importc: "QTextEdit_clear".}
proc fcQTextEdit_selectAll(self: pointer): void {.importc: "QTextEdit_selectAll".}
proc fcQTextEdit_insertPlainText(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_insertPlainText".}
proc fcQTextEdit_insertHtml(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_insertHtml".}
proc fcQTextEdit_append(self: pointer, text: struct_seaqt_string): void {.importc: "QTextEdit_append".}
proc fcQTextEdit_scrollToAnchor(self: pointer, name: struct_seaqt_string): void {.importc: "QTextEdit_scrollToAnchor".}
proc fcQTextEdit_zoomIn(self: pointer): void {.importc: "QTextEdit_zoomIn".}
proc fcQTextEdit_zoomOut(self: pointer): void {.importc: "QTextEdit_zoomOut".}
proc fcQTextEdit_textChanged(self: pointer): void {.importc: "QTextEdit_textChanged".}
proc fcQTextEdit_connect_textChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_textChanged".}
proc fcQTextEdit_undoAvailable(self: pointer, b: bool): void {.importc: "QTextEdit_undoAvailable".}
proc fcQTextEdit_connect_undoAvailable(self: pointer, slot: int, callback: proc (slot: int, b: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_undoAvailable".}
proc fcQTextEdit_redoAvailable(self: pointer, b: bool): void {.importc: "QTextEdit_redoAvailable".}
proc fcQTextEdit_connect_redoAvailable(self: pointer, slot: int, callback: proc (slot: int, b: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_redoAvailable".}
proc fcQTextEdit_currentCharFormatChanged(self: pointer, format: pointer): void {.importc: "QTextEdit_currentCharFormatChanged".}
proc fcQTextEdit_connect_currentCharFormatChanged(self: pointer, slot: int, callback: proc (slot: int, format: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_currentCharFormatChanged".}
proc fcQTextEdit_copyAvailable(self: pointer, b: bool): void {.importc: "QTextEdit_copyAvailable".}
proc fcQTextEdit_connect_copyAvailable(self: pointer, slot: int, callback: proc (slot: int, b: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_copyAvailable".}
proc fcQTextEdit_selectionChanged(self: pointer): void {.importc: "QTextEdit_selectionChanged".}
proc fcQTextEdit_connect_selectionChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_selectionChanged".}
proc fcQTextEdit_cursorPositionChanged(self: pointer): void {.importc: "QTextEdit_cursorPositionChanged".}
proc fcQTextEdit_connect_cursorPositionChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTextEdit_connect_cursorPositionChanged".}
proc fcQTextEdit_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QTextEdit_tr_s_c".}
proc fcQTextEdit_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QTextEdit_tr_s_c_n".}
proc fcQTextEdit_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QTextEdit_trUtf8_s_c".}
proc fcQTextEdit_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QTextEdit_trUtf8_s_c_n".}
proc fcQTextEdit_find_QString_QTextDocument_FindFlags(self: pointer, exp: struct_seaqt_string, options: cint): bool {.importc: "QTextEdit_find_QString_QTextDocument_FindFlags".}
proc fcQTextEdit_find_QRegExp_QTextDocument_FindFlags(self: pointer, exp: pointer, options: cint): bool {.importc: "QTextEdit_find_QRegExp_QTextDocument_FindFlags".}
proc fcQTextEdit_find_QRegularExpression_QTextDocument_FindFlags(self: pointer, exp: pointer, options: cint): bool {.importc: "QTextEdit_find_QRegularExpression_QTextDocument_FindFlags".}
proc fcQTextEdit_toMarkdownFeatures(self: pointer, features: cint): struct_seaqt_string {.importc: "QTextEdit_toMarkdown_features".}
proc fcQTextEdit_moveCursorOperationMode(self: pointer, operation: cint, mode: cint): void {.importc: "QTextEdit_moveCursor_operation_mode".}
proc fcQTextEdit_zoomInRange(self: pointer, range: cint): void {.importc: "QTextEdit_zoomIn_range".}
proc fcQTextEdit_zoomOutRange(self: pointer, range: cint): void {.importc: "QTextEdit_zoomOut_range".}
proc fcQTextEdit_vdata(self: pointer): ptr pointer {.importc: "QTextEdit_vdata".}
proc fvdata_cQTextEdit(self: pointer): pointer {.importc: "vdata_QTextEdit".}

type cQTextEditVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  metaObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  metacast*: proc(self: pointer, param1: cstring): pointer {.cdecl, raises: [], gcsafe.}
  metacall*: proc(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl, raises: [], gcsafe.}
  loadResource*: proc(self: pointer, typeVal: cint, name: pointer): pointer {.cdecl, raises: [], gcsafe.}
  inputMethodQueryProperty*: proc(self: pointer, property: cint): pointer {.cdecl, raises: [], gcsafe.}
  event*: proc(self: pointer, e: pointer): bool {.cdecl, raises: [], gcsafe.}
  timerEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  keyPressEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  keyReleaseEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  resizeEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  paintEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  mousePressEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseMoveEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseReleaseEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseDoubleClickEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  focusNextPrevChild*: proc(self: pointer, next: bool): bool {.cdecl, raises: [], gcsafe.}
  contextMenuEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  dragEnterEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  dragLeaveEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  dragMoveEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  dropEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  focusInEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  focusOutEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  showEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  changeEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  wheelEvent*: proc(self: pointer, e: pointer): void {.cdecl, raises: [], gcsafe.}
  createMimeDataFromSelection*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  canInsertFromMimeData*: proc(self: pointer, source: pointer): bool {.cdecl, raises: [], gcsafe.}
  insertFromMimeData*: proc(self: pointer, source: pointer): void {.cdecl, raises: [], gcsafe.}
  inputMethodEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  scrollContentsBy*: proc(self: pointer, dx: cint, dy: cint): void {.cdecl, raises: [], gcsafe.}
  doSetTextCursor*: proc(self: pointer, cursor: pointer): void {.cdecl, raises: [], gcsafe.}
  minimumSizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  sizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  setupViewport*: proc(self: pointer, viewport: pointer): void {.cdecl, raises: [], gcsafe.}
  eventFilter*: proc(self: pointer, param1: pointer, param2: pointer): bool {.cdecl, raises: [], gcsafe.}
  viewportEvent*: proc(self: pointer, param1: pointer): bool {.cdecl, raises: [], gcsafe.}
  viewportSizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  devType*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  setVisible*: proc(self: pointer, visible: bool): void {.cdecl, raises: [], gcsafe.}
  heightForWidth*: proc(self: pointer, param1: cint): cint {.cdecl, raises: [], gcsafe.}
  hasHeightForWidth*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  paintEngine*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  enterEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  leaveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  moveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  closeEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  tabletEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  actionEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  hideEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  nativeEvent*: proc(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr clong): bool {.cdecl, raises: [], gcsafe.}
  metric*: proc(self: pointer, param1: cint): cint {.cdecl, raises: [], gcsafe.}
  initPainter*: proc(self: pointer, painter: pointer): void {.cdecl, raises: [], gcsafe.}
  redirected*: proc(self: pointer, offset: pointer): pointer {.cdecl, raises: [], gcsafe.}
  sharedPainter*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  childEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  customEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  connectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
  disconnectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQTextEdit_virtualbase_metaObject(self: pointer): pointer {.importc: "QTextEdit_virtualbase_metaObject".}
proc fcQTextEdit_virtualbase_metacast(self: pointer, param1: cstring): pointer {.importc: "QTextEdit_virtualbase_metacast".}
proc fcQTextEdit_virtualbase_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QTextEdit_virtualbase_metacall".}
proc fcQTextEdit_virtualbase_loadResource(self: pointer, typeVal: cint, name: pointer): pointer {.importc: "QTextEdit_virtualbase_loadResource".}
proc fcQTextEdit_virtualbase_inputMethodQueryProperty(self: pointer, property: cint): pointer {.importc: "QTextEdit_virtualbase_inputMethodQuery_property".}
proc fcQTextEdit_virtualbase_event(self: pointer, e: pointer): bool {.importc: "QTextEdit_virtualbase_event".}
proc fcQTextEdit_virtualbase_timerEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_timerEvent".}
proc fcQTextEdit_virtualbase_keyPressEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_keyPressEvent".}
proc fcQTextEdit_virtualbase_keyReleaseEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_keyReleaseEvent".}
proc fcQTextEdit_virtualbase_resizeEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_resizeEvent".}
proc fcQTextEdit_virtualbase_paintEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_paintEvent".}
proc fcQTextEdit_virtualbase_mousePressEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_mousePressEvent".}
proc fcQTextEdit_virtualbase_mouseMoveEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_mouseMoveEvent".}
proc fcQTextEdit_virtualbase_mouseReleaseEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_mouseReleaseEvent".}
proc fcQTextEdit_virtualbase_mouseDoubleClickEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_mouseDoubleClickEvent".}
proc fcQTextEdit_virtualbase_focusNextPrevChild(self: pointer, next: bool): bool {.importc: "QTextEdit_virtualbase_focusNextPrevChild".}
proc fcQTextEdit_virtualbase_contextMenuEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_contextMenuEvent".}
proc fcQTextEdit_virtualbase_dragEnterEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_dragEnterEvent".}
proc fcQTextEdit_virtualbase_dragLeaveEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_dragLeaveEvent".}
proc fcQTextEdit_virtualbase_dragMoveEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_dragMoveEvent".}
proc fcQTextEdit_virtualbase_dropEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_dropEvent".}
proc fcQTextEdit_virtualbase_focusInEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_focusInEvent".}
proc fcQTextEdit_virtualbase_focusOutEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_focusOutEvent".}
proc fcQTextEdit_virtualbase_showEvent(self: pointer, param1: pointer): void {.importc: "QTextEdit_virtualbase_showEvent".}
proc fcQTextEdit_virtualbase_changeEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_changeEvent".}
proc fcQTextEdit_virtualbase_wheelEvent(self: pointer, e: pointer): void {.importc: "QTextEdit_virtualbase_wheelEvent".}
proc fcQTextEdit_virtualbase_createMimeDataFromSelection(self: pointer): pointer {.importc: "QTextEdit_virtualbase_createMimeDataFromSelection".}
proc fcQTextEdit_virtualbase_canInsertFromMimeData(self: pointer, source: pointer): bool {.importc: "QTextEdit_virtualbase_canInsertFromMimeData".}
proc fcQTextEdit_virtualbase_insertFromMimeData(self: pointer, source: pointer): void {.importc: "QTextEdit_virtualbase_insertFromMimeData".}
proc fcQTextEdit_virtualbase_inputMethodEvent(self: pointer, param1: pointer): void {.importc: "QTextEdit_virtualbase_inputMethodEvent".}
proc fcQTextEdit_virtualbase_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.importc: "QTextEdit_virtualbase_scrollContentsBy".}
proc fcQTextEdit_virtualbase_doSetTextCursor(self: pointer, cursor: pointer): void {.importc: "QTextEdit_virtualbase_doSetTextCursor".}
proc fcQTextEdit_virtualbase_minimumSizeHint(self: pointer): pointer {.importc: "QTextEdit_virtualbase_minimumSizeHint".}
proc fcQTextEdit_virtualbase_sizeHint(self: pointer): pointer {.importc: "QTextEdit_virtualbase_sizeHint".}
proc fcQTextEdit_virtualbase_setupViewport(self: pointer, viewport: pointer): void {.importc: "QTextEdit_virtualbase_setupViewport".}
proc fcQTextEdit_virtualbase_eventFilter(self: pointer, param1: pointer, param2: pointer): bool {.importc: "QTextEdit_virtualbase_eventFilter".}
proc fcQTextEdit_virtualbase_viewportEvent(self: pointer, param1: pointer): bool {.importc: "QTextEdit_virtualbase_viewportEvent".}
proc fcQTextEdit_virtualbase_viewportSizeHint(self: pointer): pointer {.importc: "QTextEdit_virtualbase_viewportSizeHint".}
proc fcQTextEdit_virtualbase_devType(self: pointer): cint {.importc: "QTextEdit_virtualbase_devType".}
proc fcQTextEdit_virtualbase_setVisible(self: pointer, visible: bool): void {.importc: "QTextEdit_virtualbase_setVisible".}
proc fcQTextEdit_virtualbase_heightForWidth(self: pointer, param1: cint): cint {.importc: "QTextEdit_virtualbase_heightForWidth".}
proc fcQTextEdit_virtualbase_hasHeightForWidth(self: pointer): bool {.importc: "QTextEdit_virtualbase_hasHeightForWidth".}
proc fcQTextEdit_virtualbase_paintEngine(self: pointer): pointer {.importc: "QTextEdit_virtualbase_paintEngine".}
proc fcQTextEdit_virtualbase_enterEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_enterEvent".}
proc fcQTextEdit_virtualbase_leaveEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_leaveEvent".}
proc fcQTextEdit_virtualbase_moveEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_moveEvent".}
proc fcQTextEdit_virtualbase_closeEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_closeEvent".}
proc fcQTextEdit_virtualbase_tabletEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_tabletEvent".}
proc fcQTextEdit_virtualbase_actionEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_actionEvent".}
proc fcQTextEdit_virtualbase_hideEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_hideEvent".}
proc fcQTextEdit_virtualbase_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr clong): bool {.importc: "QTextEdit_virtualbase_nativeEvent".}
proc fcQTextEdit_virtualbase_metric(self: pointer, param1: cint): cint {.importc: "QTextEdit_virtualbase_metric".}
proc fcQTextEdit_virtualbase_initPainter(self: pointer, painter: pointer): void {.importc: "QTextEdit_virtualbase_initPainter".}
proc fcQTextEdit_virtualbase_redirected(self: pointer, offset: pointer): pointer {.importc: "QTextEdit_virtualbase_redirected".}
proc fcQTextEdit_virtualbase_sharedPainter(self: pointer): pointer {.importc: "QTextEdit_virtualbase_sharedPainter".}
proc fcQTextEdit_virtualbase_childEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_childEvent".}
proc fcQTextEdit_virtualbase_customEvent(self: pointer, event: pointer): void {.importc: "QTextEdit_virtualbase_customEvent".}
proc fcQTextEdit_virtualbase_connectNotify(self: pointer, signal: pointer): void {.importc: "QTextEdit_virtualbase_connectNotify".}
proc fcQTextEdit_virtualbase_disconnectNotify(self: pointer, signal: pointer): void {.importc: "QTextEdit_virtualbase_disconnectNotify".}
proc fcQTextEdit_protectedbase_zoomInF(self: pointer, range: float32): void {.importc: "QTextEdit_protectedbase_zoomInF".}
proc fcQTextEdit_protectedbase_setViewportMargins_left_top_right_bottom(self: pointer, left: cint, top: cint, right: cint, bottom: cint): void {.importc: "QTextEdit_protectedbase_setViewportMargins_left_top_right_bottom".}
proc fcQTextEdit_protectedbase_viewportMargins(self: pointer): pointer {.importc: "QTextEdit_protectedbase_viewportMargins".}
proc fcQTextEdit_protectedbase_drawFrame(self: pointer, param1: pointer): void {.importc: "QTextEdit_protectedbase_drawFrame".}
proc fcQTextEdit_protectedbase_initStyleOption(self: pointer, option: pointer): void {.importc: "QTextEdit_protectedbase_initStyleOption".}
proc fcQTextEdit_protectedbase_updateMicroFocus(self: pointer): void {.importc: "QTextEdit_protectedbase_updateMicroFocus".}
proc fcQTextEdit_protectedbase_create(self: pointer): void {.importc: "QTextEdit_protectedbase_create".}
proc fcQTextEdit_protectedbase_destroy(self: pointer): void {.importc: "QTextEdit_protectedbase_destroy".}
proc fcQTextEdit_protectedbase_focusNextChild(self: pointer): bool {.importc: "QTextEdit_protectedbase_focusNextChild".}
proc fcQTextEdit_protectedbase_focusPreviousChild(self: pointer): bool {.importc: "QTextEdit_protectedbase_focusPreviousChild".}
proc fcQTextEdit_protectedbase_sender(self: pointer): pointer {.importc: "QTextEdit_protectedbase_sender".}
proc fcQTextEdit_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QTextEdit_protectedbase_senderSignalIndex".}
proc fcQTextEdit_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QTextEdit_protectedbase_receivers".}
proc fcQTextEdit_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QTextEdit_protectedbase_isSignalConnected".}
proc fcQTextEdit_new(vtbl: pointer, vdata: csize_t): ptr cQTextEdit {.importc: "QTextEdit_new".}
proc fcQTextEdit_new2(vtbl: pointer, vdata: csize_t, text: struct_seaqt_string): ptr cQTextEdit {.importc: "QTextEdit_new_text".}
proc fcQTextEdit_new3(vtbl: pointer, vdata: csize_t, parent: pointer): ptr cQTextEdit {.importc: "QTextEdit_new_parent".}
proc fcQTextEdit_new4(vtbl: pointer, vdata: csize_t, text: struct_seaqt_string, parent: pointer): ptr cQTextEdit {.importc: "QTextEdit_new_text_parent".}
proc fcQTextEdit_staticMetaObject(): pointer {.importc: "QTextEdit_staticMetaObject".}
proc fcQTextEditExtraSelection_cursor(self: pointer): pointer {.importc: "QTextEdit__ExtraSelection_cursor".}
proc fcQTextEditExtraSelection_setCursor(self: pointer, cursor: pointer): void {.importc: "QTextEdit__ExtraSelection_setCursor".}
proc fcQTextEditExtraSelection_format(self: pointer): pointer {.importc: "QTextEdit__ExtraSelection_format".}
proc fcQTextEditExtraSelection_setFormat(self: pointer, format: pointer): void {.importc: "QTextEdit__ExtraSelection_setFormat".}
proc fcQTextEditExtraSelection_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QTextEdit__ExtraSelection_operatorAssign".}
proc fcQTextEditExtraSelection_new(fromVal: pointer): ptr cQTextEditExtraSelection {.importc: "QTextEdit__ExtraSelection_new_from".}
proc fcQTextEditExtraSelection_new2(): ptr cQTextEditExtraSelection {.importc: "QTextEdit__ExtraSelection_new".}

proc metaObject*(self: gen_qtextedit_types.QTextEdit): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTextEdit_metaObject(self.h), owned: false)

proc metacast*(self: gen_qtextedit_types.QTextEdit, param1: cstring): pointer =
  fcQTextEdit_metacast(self.h, param1)

proc metacall*(self: gen_qtextedit_types.QTextEdit, param1: cint, param2: cint, param3: pointer): cint =
  fcQTextEdit_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qtextedit_types.QTextEdit, s: cstring): string =
  let v_ms = fcQTextEdit_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qtextedit_types.QTextEdit, s: cstring): string =
  let v_ms = fcQTextEdit_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setDocument*(self: gen_qtextedit_types.QTextEdit, document: gen_qtextdocument_types.QTextDocument): void =
  fcQTextEdit_setDocument(self.h, document.h)

proc document*(self: gen_qtextedit_types.QTextEdit): gen_qtextdocument_types.QTextDocument =
  gen_qtextdocument_types.QTextDocument(h: fcQTextEdit_document(self.h), owned: false)

proc setPlaceholderText*(self: gen_qtextedit_types.QTextEdit, placeholderText: openArray[char]): void =
  fcQTextEdit_setPlaceholderText(self.h, struct_seaqt_string(data: if len(placeholderText) > 0: addr placeholderText[0] else: nil, len: csize_t(len(placeholderText))))

proc placeholderText*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_placeholderText(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setTextCursor*(self: gen_qtextedit_types.QTextEdit, cursor: gen_qtextcursor_types.QTextCursor): void =
  fcQTextEdit_setTextCursor(self.h, cursor.h)

proc textCursor*(self: gen_qtextedit_types.QTextEdit): gen_qtextcursor_types.QTextCursor =
  gen_qtextcursor_types.QTextCursor(h: fcQTextEdit_textCursor(self.h), owned: true)

proc isReadOnly*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_isReadOnly(self.h)

proc setReadOnly*(self: gen_qtextedit_types.QTextEdit, ro: bool): void =
  fcQTextEdit_setReadOnly(self.h, ro)

proc setTextInteractionFlags*(self: gen_qtextedit_types.QTextEdit, flags: cint): void =
  fcQTextEdit_setTextInteractionFlags(self.h, cint(flags))

proc textInteractionFlags*(self: gen_qtextedit_types.QTextEdit): cint =
  cint(fcQTextEdit_textInteractionFlags(self.h))

proc fontPointSize*(self: gen_qtextedit_types.QTextEdit): float64 =
  fcQTextEdit_fontPointSize(self.h)

proc fontFamily*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_fontFamily(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc fontWeight*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_fontWeight(self.h)

proc fontUnderline*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_fontUnderline(self.h)

proc fontItalic*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_fontItalic(self.h)

proc textColor*(self: gen_qtextedit_types.QTextEdit): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQTextEdit_textColor(self.h), owned: true)

proc textBackgroundColor*(self: gen_qtextedit_types.QTextEdit): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQTextEdit_textBackgroundColor(self.h), owned: true)

proc currentFont*(self: gen_qtextedit_types.QTextEdit): gen_qfont_types.QFont =
  gen_qfont_types.QFont(h: fcQTextEdit_currentFont(self.h), owned: true)

proc alignment*(self: gen_qtextedit_types.QTextEdit): cint =
  cint(fcQTextEdit_alignment(self.h))

proc mergeCurrentCharFormat*(self: gen_qtextedit_types.QTextEdit, modifier: gen_qtextformat_types.QTextCharFormat): void =
  fcQTextEdit_mergeCurrentCharFormat(self.h, modifier.h)

proc setCurrentCharFormat*(self: gen_qtextedit_types.QTextEdit, format: gen_qtextformat_types.QTextCharFormat): void =
  fcQTextEdit_setCurrentCharFormat(self.h, format.h)

proc currentCharFormat*(self: gen_qtextedit_types.QTextEdit): gen_qtextformat_types.QTextCharFormat =
  gen_qtextformat_types.QTextCharFormat(h: fcQTextEdit_currentCharFormat(self.h), owned: true)

proc autoFormatting*(self: gen_qtextedit_types.QTextEdit): cint =
  cint(fcQTextEdit_autoFormatting(self.h))

proc setAutoFormatting*(self: gen_qtextedit_types.QTextEdit, features: cint): void =
  fcQTextEdit_setAutoFormatting(self.h, cint(features))

proc tabChangesFocus*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_tabChangesFocus(self.h)

proc setTabChangesFocus*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_setTabChangesFocus(self.h, b)

proc setDocumentTitle*(self: gen_qtextedit_types.QTextEdit, title: openArray[char]): void =
  fcQTextEdit_setDocumentTitle(self.h, struct_seaqt_string(data: if len(title) > 0: addr title[0] else: nil, len: csize_t(len(title))))

proc documentTitle*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_documentTitle(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isUndoRedoEnabled*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_isUndoRedoEnabled(self.h)

proc setUndoRedoEnabled*(self: gen_qtextedit_types.QTextEdit, enable: bool): void =
  fcQTextEdit_setUndoRedoEnabled(self.h, enable)

proc lineWrapMode*(self: gen_qtextedit_types.QTextEdit): cint =
  cint(fcQTextEdit_lineWrapMode(self.h))

proc setLineWrapMode*(self: gen_qtextedit_types.QTextEdit, mode: cint): void =
  fcQTextEdit_setLineWrapMode(self.h, cint(mode))

proc lineWrapColumnOrWidth*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_lineWrapColumnOrWidth(self.h)

proc setLineWrapColumnOrWidth*(self: gen_qtextedit_types.QTextEdit, w: cint): void =
  fcQTextEdit_setLineWrapColumnOrWidth(self.h, w)

proc wordWrapMode*(self: gen_qtextedit_types.QTextEdit): cint =
  cint(fcQTextEdit_wordWrapMode(self.h))

proc setWordWrapMode*(self: gen_qtextedit_types.QTextEdit, policy: cint): void =
  fcQTextEdit_setWordWrapMode(self.h, cint(policy))

proc find*(self: gen_qtextedit_types.QTextEdit, exp: openArray[char]): bool =
  fcQTextEdit_find_QString(self.h, struct_seaqt_string(data: if len(exp) > 0: addr exp[0] else: nil, len: csize_t(len(exp))))

proc find*(self: gen_qtextedit_types.QTextEdit, exp: gen_qregexp_types.QRegExp): bool =
  fcQTextEdit_find_QRegExp(self.h, exp.h)

proc find*(self: gen_qtextedit_types.QTextEdit, exp: gen_qregularexpression_types.QRegularExpression): bool =
  fcQTextEdit_find_QRegularExpression(self.h, exp.h)

proc toPlainText*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_toPlainText(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toHtml*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_toHtml(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toMarkdown*(self: gen_qtextedit_types.QTextEdit): string =
  let v_ms = fcQTextEdit_toMarkdown(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc ensureCursorVisible*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_ensureCursorVisible(self.h)

proc loadResource*(self: gen_qtextedit_types.QTextEdit, typeVal: cint, name: gen_qurl_types.QUrl): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTextEdit_loadResource(self.h, typeVal, name.h), owned: true)

proc createStandardContextMenu*(self: gen_qtextedit_types.QTextEdit): gen_qmenu_types.QMenu =
  gen_qmenu_types.QMenu(h: fcQTextEdit_createStandardContextMenu(self.h), owned: false)

proc createStandardContextMenu*(self: gen_qtextedit_types.QTextEdit, position: gen_qpoint_types.QPoint): gen_qmenu_types.QMenu =
  gen_qmenu_types.QMenu(h: fcQTextEdit_createStandardContextMenuPosition(self.h, position.h), owned: false)

proc cursorForPosition*(self: gen_qtextedit_types.QTextEdit, pos: gen_qpoint_types.QPoint): gen_qtextcursor_types.QTextCursor =
  gen_qtextcursor_types.QTextCursor(h: fcQTextEdit_cursorForPosition(self.h, pos.h), owned: true)

proc cursorRect*(self: gen_qtextedit_types.QTextEdit, cursor: gen_qtextcursor_types.QTextCursor): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQTextEdit_cursorRectCursor(self.h, cursor.h), owned: true)

proc cursorRect*(self: gen_qtextedit_types.QTextEdit): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQTextEdit_cursorRect(self.h), owned: true)

proc anchorAt*(self: gen_qtextedit_types.QTextEdit, pos: gen_qpoint_types.QPoint): string =
  let v_ms = fcQTextEdit_anchorAt(self.h, pos.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc overwriteMode*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_overwriteMode(self.h)

proc setOverwriteMode*(self: gen_qtextedit_types.QTextEdit, overwrite: bool): void =
  fcQTextEdit_setOverwriteMode(self.h, overwrite)

proc tabStopWidth*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_tabStopWidth(self.h)

proc setTabStopWidth*(self: gen_qtextedit_types.QTextEdit, width: cint): void =
  fcQTextEdit_setTabStopWidth(self.h, width)

proc tabStopDistance*(self: gen_qtextedit_types.QTextEdit): float64 =
  fcQTextEdit_tabStopDistance(self.h)

proc setTabStopDistance*(self: gen_qtextedit_types.QTextEdit, distance: float64): void =
  fcQTextEdit_setTabStopDistance(self.h, distance)

proc cursorWidth*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_cursorWidth(self.h)

proc setCursorWidth*(self: gen_qtextedit_types.QTextEdit, width: cint): void =
  fcQTextEdit_setCursorWidth(self.h, width)

proc acceptRichText*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_acceptRichText(self.h)

proc setAcceptRichText*(self: gen_qtextedit_types.QTextEdit, accept: bool): void =
  fcQTextEdit_setAcceptRichText(self.h, accept)

proc setExtraSelections*(self: gen_qtextedit_types.QTextEdit, selections: openArray[gen_qtextedit_types.QTextEditExtraSelection]): void =
  var selections_CArray = newSeq[pointer](len(selections))
  for i in 0..<len(selections):
    selections_CArray[i] = selections[i].h

  fcQTextEdit_setExtraSelections(self.h, struct_seaqt_array(len: csize_t(len(selections)), data: if len(selections) == 0: nil else: addr(selections_CArray[0])))

proc extraSelections*(self: gen_qtextedit_types.QTextEdit): seq[gen_qtextedit_types.QTextEditExtraSelection] =
  var v_ma = fcQTextEdit_extraSelections(self.h)
  var vx_ret = newSeq[gen_qtextedit_types.QTextEditExtraSelection](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qtextedit_types.QTextEditExtraSelection(h: v_outCast[i], owned: true)
  c_free(v_ma.data)
  vx_ret

proc moveCursor*(self: gen_qtextedit_types.QTextEdit, operation: cint): void =
  fcQTextEdit_moveCursorOperation(self.h, cint(operation))

proc canPaste*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_canPaste(self.h)

proc print*(self: gen_qtextedit_types.QTextEdit, printer: gen_qpagedpaintdevice_types.QPagedPaintDevice): void =
  fcQTextEdit_print(self.h, printer.h)

proc inputMethodQuery*(self: gen_qtextedit_types.QTextEdit, property: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTextEdit_inputMethodQueryProperty(self.h, cint(property)), owned: true)

proc inputMethodQuery*(self: gen_qtextedit_types.QTextEdit, query: cint, argument: gen_qvariant_types.QVariant): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTextEdit_inputMethodQueryQueryArgument(self.h, cint(query), argument.h), owned: true)

proc setFontPointSize*(self: gen_qtextedit_types.QTextEdit, s: float64): void =
  fcQTextEdit_setFontPointSize(self.h, s)

proc setFontFamily*(self: gen_qtextedit_types.QTextEdit, fontFamily: openArray[char]): void =
  fcQTextEdit_setFontFamily(self.h, struct_seaqt_string(data: if len(fontFamily) > 0: addr fontFamily[0] else: nil, len: csize_t(len(fontFamily))))

proc setFontWeight*(self: gen_qtextedit_types.QTextEdit, w: cint): void =
  fcQTextEdit_setFontWeight(self.h, w)

proc setFontUnderline*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_setFontUnderline(self.h, b)

proc setFontItalic*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_setFontItalic(self.h, b)

proc setTextColor*(self: gen_qtextedit_types.QTextEdit, c: gen_qcolor_types.QColor): void =
  fcQTextEdit_setTextColor(self.h, c.h)

proc setTextBackgroundColor*(self: gen_qtextedit_types.QTextEdit, c: gen_qcolor_types.QColor): void =
  fcQTextEdit_setTextBackgroundColor(self.h, c.h)

proc setCurrentFont*(self: gen_qtextedit_types.QTextEdit, f: gen_qfont_types.QFont): void =
  fcQTextEdit_setCurrentFont(self.h, f.h)

proc setAlignment*(self: gen_qtextedit_types.QTextEdit, a: cint): void =
  fcQTextEdit_setAlignment(self.h, cint(a))

proc setPlainText*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_setPlainText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc setHtml*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_setHtml(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc setMarkdown*(self: gen_qtextedit_types.QTextEdit, markdown: openArray[char]): void =
  fcQTextEdit_setMarkdown(self.h, struct_seaqt_string(data: if len(markdown) > 0: addr markdown[0] else: nil, len: csize_t(len(markdown))))

proc setText*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_setText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc cut*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_cut(self.h)

proc copy*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_copy(self.h)

proc paste*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_paste(self.h)

proc undo*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_undo(self.h)

proc redo*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_redo(self.h)

proc clear*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_clear(self.h)

proc selectAll*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_selectAll(self.h)

proc insertPlainText*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_insertPlainText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc insertHtml*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_insertHtml(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc append*(self: gen_qtextedit_types.QTextEdit, text: openArray[char]): void =
  fcQTextEdit_append(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc scrollToAnchor*(self: gen_qtextedit_types.QTextEdit, name: openArray[char]): void =
  fcQTextEdit_scrollToAnchor(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc zoomIn*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_zoomIn(self.h)

proc zoomOut*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_zoomOut(self.h)

proc textChanged*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_textChanged(self.h)

type QTextEdittextChangedSlot* = proc()
proc fcQTextEdit_slot_callback_textChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QTextEdittextChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQTextEdit_slot_callback_textChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEdittextChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onTextChanged*(self: gen_qtextedit_types.QTextEdit, slot: QTextEdittextChangedSlot) =
  var tmp = new QTextEdittextChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_textChanged(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_textChanged, fcQTextEdit_slot_callback_textChanged_release)

proc undoAvailable*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_undoAvailable(self.h, b)

type QTextEditundoAvailableSlot* = proc(b: bool)
proc fcQTextEdit_slot_callback_undoAvailable(slot: int, b: bool) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditundoAvailableSlot](cast[pointer](slot))
  let slotval1 = b

  nimfunc[](slotval1)

proc fcQTextEdit_slot_callback_undoAvailable_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditundoAvailableSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUndoAvailable*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditundoAvailableSlot) =
  var tmp = new QTextEditundoAvailableSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_undoAvailable(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_undoAvailable, fcQTextEdit_slot_callback_undoAvailable_release)

proc redoAvailable*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_redoAvailable(self.h, b)

type QTextEditredoAvailableSlot* = proc(b: bool)
proc fcQTextEdit_slot_callback_redoAvailable(slot: int, b: bool) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditredoAvailableSlot](cast[pointer](slot))
  let slotval1 = b

  nimfunc[](slotval1)

proc fcQTextEdit_slot_callback_redoAvailable_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditredoAvailableSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRedoAvailable*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditredoAvailableSlot) =
  var tmp = new QTextEditredoAvailableSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_redoAvailable(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_redoAvailable, fcQTextEdit_slot_callback_redoAvailable_release)

proc currentCharFormatChanged*(self: gen_qtextedit_types.QTextEdit, format: gen_qtextformat_types.QTextCharFormat): void =
  fcQTextEdit_currentCharFormatChanged(self.h, format.h)

type QTextEditcurrentCharFormatChangedSlot* = proc(format: gen_qtextformat_types.QTextCharFormat)
proc fcQTextEdit_slot_callback_currentCharFormatChanged(slot: int, format: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditcurrentCharFormatChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qtextformat_types.QTextCharFormat(h: format, owned: false)

  nimfunc[](slotval1)

proc fcQTextEdit_slot_callback_currentCharFormatChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditcurrentCharFormatChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCurrentCharFormatChanged*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditcurrentCharFormatChangedSlot) =
  var tmp = new QTextEditcurrentCharFormatChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_currentCharFormatChanged(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_currentCharFormatChanged, fcQTextEdit_slot_callback_currentCharFormatChanged_release)

proc copyAvailable*(self: gen_qtextedit_types.QTextEdit, b: bool): void =
  fcQTextEdit_copyAvailable(self.h, b)

type QTextEditcopyAvailableSlot* = proc(b: bool)
proc fcQTextEdit_slot_callback_copyAvailable(slot: int, b: bool) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditcopyAvailableSlot](cast[pointer](slot))
  let slotval1 = b

  nimfunc[](slotval1)

proc fcQTextEdit_slot_callback_copyAvailable_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditcopyAvailableSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCopyAvailable*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditcopyAvailableSlot) =
  var tmp = new QTextEditcopyAvailableSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_copyAvailable(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_copyAvailable, fcQTextEdit_slot_callback_copyAvailable_release)

proc selectionChanged*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_selectionChanged(self.h)

type QTextEditselectionChangedSlot* = proc()
proc fcQTextEdit_slot_callback_selectionChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditselectionChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQTextEdit_slot_callback_selectionChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditselectionChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onSelectionChanged*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditselectionChangedSlot) =
  var tmp = new QTextEditselectionChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_selectionChanged(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_selectionChanged, fcQTextEdit_slot_callback_selectionChanged_release)

proc cursorPositionChanged*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_cursorPositionChanged(self.h)

type QTextEditcursorPositionChangedSlot* = proc()
proc fcQTextEdit_slot_callback_cursorPositionChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QTextEditcursorPositionChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQTextEdit_slot_callback_cursorPositionChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTextEditcursorPositionChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCursorPositionChanged*(self: gen_qtextedit_types.QTextEdit, slot: QTextEditcursorPositionChangedSlot) =
  var tmp = new QTextEditcursorPositionChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTextEdit_connect_cursorPositionChanged(self.h, cast[int](addr tmp[]), fcQTextEdit_slot_callback_cursorPositionChanged, fcQTextEdit_slot_callback_cursorPositionChanged_release)

proc tr*(_: type gen_qtextedit_types.QTextEdit, s: cstring, c: cstring): string =
  let v_ms = fcQTextEdit_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qtextedit_types.QTextEdit, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQTextEdit_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qtextedit_types.QTextEdit, s: cstring, c: cstring): string =
  let v_ms = fcQTextEdit_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qtextedit_types.QTextEdit, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQTextEdit_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc find*(self: gen_qtextedit_types.QTextEdit, exp: openArray[char], options: cint): bool =
  fcQTextEdit_find_QString_QTextDocument_FindFlags(self.h, struct_seaqt_string(data: if len(exp) > 0: addr exp[0] else: nil, len: csize_t(len(exp))), cint(options))

proc find*(self: gen_qtextedit_types.QTextEdit, exp: gen_qregexp_types.QRegExp, options: cint): bool =
  fcQTextEdit_find_QRegExp_QTextDocument_FindFlags(self.h, exp.h, cint(options))

proc find*(self: gen_qtextedit_types.QTextEdit, exp: gen_qregularexpression_types.QRegularExpression, options: cint): bool =
  fcQTextEdit_find_QRegularExpression_QTextDocument_FindFlags(self.h, exp.h, cint(options))

proc toMarkdown*(self: gen_qtextedit_types.QTextEdit, features: cint): string =
  let v_ms = fcQTextEdit_toMarkdownFeatures(self.h, cint(features))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc moveCursor*(self: gen_qtextedit_types.QTextEdit, operation: cint, mode: cint): void =
  fcQTextEdit_moveCursorOperationMode(self.h, cint(operation), cint(mode))

proc zoomIn*(self: gen_qtextedit_types.QTextEdit, range: cint): void =
  fcQTextEdit_zoomInRange(self.h, range)

proc zoomOut*(self: gen_qtextedit_types.QTextEdit, range: cint): void =
  fcQTextEdit_zoomOutRange(self.h, range)

type QTextEditmetaObjectProc* = proc(self: QTextEdit): gen_qobjectdefs_types.QMetaObject {.raises: [], gcsafe.}
type QTextEditmetacastProc* = proc(self: QTextEdit, param1: cstring): pointer {.raises: [], gcsafe.}
type QTextEditmetacallProc* = proc(self: QTextEdit, param1: cint, param2: cint, param3: pointer): cint {.raises: [], gcsafe.}
type QTextEditloadResourceProc* = proc(self: QTextEdit, typeVal: cint, name: gen_qurl_types.QUrl): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QTextEditinputMethodQueryPropertyProc* = proc(self: QTextEdit, property: cint): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QTextEditeventProc* = proc(self: QTextEdit, e: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTextEdittimerEventProc* = proc(self: QTextEdit, e: gen_qcoreevent_types.QTimerEvent): void {.raises: [], gcsafe.}
type QTextEditkeyPressEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QTextEditkeyReleaseEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QTextEditresizeEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QResizeEvent): void {.raises: [], gcsafe.}
type QTextEditpaintEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QPaintEvent): void {.raises: [], gcsafe.}
type QTextEditmousePressEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTextEditmouseMoveEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTextEditmouseReleaseEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTextEditmouseDoubleClickEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTextEditfocusNextPrevChildProc* = proc(self: QTextEdit, next: bool): bool {.raises: [], gcsafe.}
type QTextEditcontextMenuEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QContextMenuEvent): void {.raises: [], gcsafe.}
type QTextEditdragEnterEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QDragEnterEvent): void {.raises: [], gcsafe.}
type QTextEditdragLeaveEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QDragLeaveEvent): void {.raises: [], gcsafe.}
type QTextEditdragMoveEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QDragMoveEvent): void {.raises: [], gcsafe.}
type QTextEditdropEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QDropEvent): void {.raises: [], gcsafe.}
type QTextEditfocusInEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QTextEditfocusOutEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QTextEditshowEventProc* = proc(self: QTextEdit, param1: gen_qevent_types.QShowEvent): void {.raises: [], gcsafe.}
type QTextEditchangeEventProc* = proc(self: QTextEdit, e: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTextEditwheelEventProc* = proc(self: QTextEdit, e: gen_qevent_types.QWheelEvent): void {.raises: [], gcsafe.}
type QTextEditcreateMimeDataFromSelectionProc* = proc(self: QTextEdit): gen_qmimedata_types.QMimeData {.raises: [], gcsafe.}
type QTextEditcanInsertFromMimeDataProc* = proc(self: QTextEdit, source: gen_qmimedata_types.QMimeData): bool {.raises: [], gcsafe.}
type QTextEditinsertFromMimeDataProc* = proc(self: QTextEdit, source: gen_qmimedata_types.QMimeData): void {.raises: [], gcsafe.}
type QTextEditinputMethodEventProc* = proc(self: QTextEdit, param1: gen_qevent_types.QInputMethodEvent): void {.raises: [], gcsafe.}
type QTextEditscrollContentsByProc* = proc(self: QTextEdit, dx: cint, dy: cint): void {.raises: [], gcsafe.}
type QTextEditdoSetTextCursorProc* = proc(self: QTextEdit, cursor: gen_qtextcursor_types.QTextCursor): void {.raises: [], gcsafe.}
type QTextEditminimumSizeHintProc* = proc(self: QTextEdit): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTextEditsizeHintProc* = proc(self: QTextEdit): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTextEditsetupViewportProc* = proc(self: QTextEdit, viewport: gen_qwidget_types.QWidget): void {.raises: [], gcsafe.}
type QTextEditeventFilterProc* = proc(self: QTextEdit, param1: gen_qobject_types.QObject, param2: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTextEditviewportEventProc* = proc(self: QTextEdit, param1: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTextEditviewportSizeHintProc* = proc(self: QTextEdit): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTextEditdevTypeProc* = proc(self: QTextEdit): cint {.raises: [], gcsafe.}
type QTextEditsetVisibleProc* = proc(self: QTextEdit, visible: bool): void {.raises: [], gcsafe.}
type QTextEditheightForWidthProc* = proc(self: QTextEdit, param1: cint): cint {.raises: [], gcsafe.}
type QTextEdithasHeightForWidthProc* = proc(self: QTextEdit): bool {.raises: [], gcsafe.}
type QTextEditpaintEngineProc* = proc(self: QTextEdit): gen_qpaintengine_types.QPaintEngine {.raises: [], gcsafe.}
type QTextEditenterEventProc* = proc(self: QTextEdit, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTextEditleaveEventProc* = proc(self: QTextEdit, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTextEditmoveEventProc* = proc(self: QTextEdit, event: gen_qevent_types.QMoveEvent): void {.raises: [], gcsafe.}
type QTextEditcloseEventProc* = proc(self: QTextEdit, event: gen_qevent_types.QCloseEvent): void {.raises: [], gcsafe.}
type QTextEdittabletEventProc* = proc(self: QTextEdit, event: gen_qevent_types.QTabletEvent): void {.raises: [], gcsafe.}
type QTextEditactionEventProc* = proc(self: QTextEdit, event: gen_qevent_types.QActionEvent): void {.raises: [], gcsafe.}
type QTextEdithideEventProc* = proc(self: QTextEdit, event: gen_qevent_types.QHideEvent): void {.raises: [], gcsafe.}
type QTextEditnativeEventProc* = proc(self: QTextEdit, eventType: openArray[byte], message: pointer, resultVal: ptr clong): bool {.raises: [], gcsafe.}
type QTextEditmetricProc* = proc(self: QTextEdit, param1: cint): cint {.raises: [], gcsafe.}
type QTextEditinitPainterProc* = proc(self: QTextEdit, painter: gen_qpainter_types.QPainter): void {.raises: [], gcsafe.}
type QTextEditredirectedProc* = proc(self: QTextEdit, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice {.raises: [], gcsafe.}
type QTextEditsharedPainterProc* = proc(self: QTextEdit): gen_qpainter_types.QPainter {.raises: [], gcsafe.}
type QTextEditchildEventProc* = proc(self: QTextEdit, event: gen_qcoreevent_types.QChildEvent): void {.raises: [], gcsafe.}
type QTextEditcustomEventProc* = proc(self: QTextEdit, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTextEditconnectNotifyProc* = proc(self: QTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}
type QTextEditdisconnectNotifyProc* = proc(self: QTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}

type QTextEditVTable* {.inheritable, pure.} = object
  vtbl: cQTextEditVTable
  metaObject*: QTextEditmetaObjectProc
  metacast*: QTextEditmetacastProc
  metacall*: QTextEditmetacallProc
  loadResource*: QTextEditloadResourceProc
  inputMethodQueryProperty*: QTextEditinputMethodQueryPropertyProc
  event*: QTextEditeventProc
  timerEvent*: QTextEdittimerEventProc
  keyPressEvent*: QTextEditkeyPressEventProc
  keyReleaseEvent*: QTextEditkeyReleaseEventProc
  resizeEvent*: QTextEditresizeEventProc
  paintEvent*: QTextEditpaintEventProc
  mousePressEvent*: QTextEditmousePressEventProc
  mouseMoveEvent*: QTextEditmouseMoveEventProc
  mouseReleaseEvent*: QTextEditmouseReleaseEventProc
  mouseDoubleClickEvent*: QTextEditmouseDoubleClickEventProc
  focusNextPrevChild*: QTextEditfocusNextPrevChildProc
  contextMenuEvent*: QTextEditcontextMenuEventProc
  dragEnterEvent*: QTextEditdragEnterEventProc
  dragLeaveEvent*: QTextEditdragLeaveEventProc
  dragMoveEvent*: QTextEditdragMoveEventProc
  dropEvent*: QTextEditdropEventProc
  focusInEvent*: QTextEditfocusInEventProc
  focusOutEvent*: QTextEditfocusOutEventProc
  showEvent*: QTextEditshowEventProc
  changeEvent*: QTextEditchangeEventProc
  wheelEvent*: QTextEditwheelEventProc
  createMimeDataFromSelection*: QTextEditcreateMimeDataFromSelectionProc
  canInsertFromMimeData*: QTextEditcanInsertFromMimeDataProc
  insertFromMimeData*: QTextEditinsertFromMimeDataProc
  inputMethodEvent*: QTextEditinputMethodEventProc
  scrollContentsBy*: QTextEditscrollContentsByProc
  doSetTextCursor*: QTextEditdoSetTextCursorProc
  minimumSizeHint*: QTextEditminimumSizeHintProc
  sizeHint*: QTextEditsizeHintProc
  setupViewport*: QTextEditsetupViewportProc
  eventFilter*: QTextEditeventFilterProc
  viewportEvent*: QTextEditviewportEventProc
  viewportSizeHint*: QTextEditviewportSizeHintProc
  devType*: QTextEditdevTypeProc
  setVisible*: QTextEditsetVisibleProc
  heightForWidth*: QTextEditheightForWidthProc
  hasHeightForWidth*: QTextEdithasHeightForWidthProc
  paintEngine*: QTextEditpaintEngineProc
  enterEvent*: QTextEditenterEventProc
  leaveEvent*: QTextEditleaveEventProc
  moveEvent*: QTextEditmoveEventProc
  closeEvent*: QTextEditcloseEventProc
  tabletEvent*: QTextEdittabletEventProc
  actionEvent*: QTextEditactionEventProc
  hideEvent*: QTextEdithideEventProc
  nativeEvent*: QTextEditnativeEventProc
  metric*: QTextEditmetricProc
  initPainter*: QTextEditinitPainterProc
  redirected*: QTextEditredirectedProc
  sharedPainter*: QTextEditsharedPainterProc
  childEvent*: QTextEditchildEventProc
  customEvent*: QTextEditcustomEventProc
  connectNotify*: QTextEditconnectNotifyProc
  disconnectNotify*: QTextEditdisconnectNotifyProc

proc QTextEditmetaObject*(self: gen_qtextedit_types.QTextEdit): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTextEdit_virtualbase_metaObject(self.h), owned: false)

proc QTextEditmetacast*(self: gen_qtextedit_types.QTextEdit, param1: cstring): pointer =
  fcQTextEdit_virtualbase_metacast(self.h, param1)

proc QTextEditmetacall*(self: gen_qtextedit_types.QTextEdit, param1: cint, param2: cint, param3: pointer): cint =
  fcQTextEdit_virtualbase_metacall(self.h, cint(param1), param2, param3)

proc QTextEditloadResource*(self: gen_qtextedit_types.QTextEdit, typeVal: cint, name: gen_qurl_types.QUrl): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTextEdit_virtualbase_loadResource(self.h, typeVal, name.h), owned: true)

proc QTextEditinputMethodQuery*(self: gen_qtextedit_types.QTextEdit, property: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTextEdit_virtualbase_inputMethodQueryProperty(self.h, cint(property)), owned: true)

proc QTextEditevent*(self: gen_qtextedit_types.QTextEdit, e: gen_qcoreevent_types.QEvent): bool =
  fcQTextEdit_virtualbase_event(self.h, e.h)

proc QTextEdittimerEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qcoreevent_types.QTimerEvent): void =
  fcQTextEdit_virtualbase_timerEvent(self.h, e.h)

proc QTextEditkeyPressEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QKeyEvent): void =
  fcQTextEdit_virtualbase_keyPressEvent(self.h, e.h)

proc QTextEditkeyReleaseEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QKeyEvent): void =
  fcQTextEdit_virtualbase_keyReleaseEvent(self.h, e.h)

proc QTextEditresizeEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QResizeEvent): void =
  fcQTextEdit_virtualbase_resizeEvent(self.h, e.h)

proc QTextEditpaintEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QPaintEvent): void =
  fcQTextEdit_virtualbase_paintEvent(self.h, e.h)

proc QTextEditmousePressEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QMouseEvent): void =
  fcQTextEdit_virtualbase_mousePressEvent(self.h, e.h)

proc QTextEditmouseMoveEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QMouseEvent): void =
  fcQTextEdit_virtualbase_mouseMoveEvent(self.h, e.h)

proc QTextEditmouseReleaseEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QMouseEvent): void =
  fcQTextEdit_virtualbase_mouseReleaseEvent(self.h, e.h)

proc QTextEditmouseDoubleClickEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QMouseEvent): void =
  fcQTextEdit_virtualbase_mouseDoubleClickEvent(self.h, e.h)

proc QTextEditfocusNextPrevChild*(self: gen_qtextedit_types.QTextEdit, next: bool): bool =
  fcQTextEdit_virtualbase_focusNextPrevChild(self.h, next)

proc QTextEditcontextMenuEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QContextMenuEvent): void =
  fcQTextEdit_virtualbase_contextMenuEvent(self.h, e.h)

proc QTextEditdragEnterEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QDragEnterEvent): void =
  fcQTextEdit_virtualbase_dragEnterEvent(self.h, e.h)

proc QTextEditdragLeaveEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QDragLeaveEvent): void =
  fcQTextEdit_virtualbase_dragLeaveEvent(self.h, e.h)

proc QTextEditdragMoveEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QDragMoveEvent): void =
  fcQTextEdit_virtualbase_dragMoveEvent(self.h, e.h)

proc QTextEditdropEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QDropEvent): void =
  fcQTextEdit_virtualbase_dropEvent(self.h, e.h)

proc QTextEditfocusInEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QFocusEvent): void =
  fcQTextEdit_virtualbase_focusInEvent(self.h, e.h)

proc QTextEditfocusOutEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QFocusEvent): void =
  fcQTextEdit_virtualbase_focusOutEvent(self.h, e.h)

proc QTextEditshowEvent*(self: gen_qtextedit_types.QTextEdit, param1: gen_qevent_types.QShowEvent): void =
  fcQTextEdit_virtualbase_showEvent(self.h, param1.h)

proc QTextEditchangeEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qcoreevent_types.QEvent): void =
  fcQTextEdit_virtualbase_changeEvent(self.h, e.h)

proc QTextEditwheelEvent*(self: gen_qtextedit_types.QTextEdit, e: gen_qevent_types.QWheelEvent): void =
  fcQTextEdit_virtualbase_wheelEvent(self.h, e.h)

proc QTextEditcreateMimeDataFromSelection*(self: gen_qtextedit_types.QTextEdit): gen_qmimedata_types.QMimeData =
  gen_qmimedata_types.QMimeData(h: fcQTextEdit_virtualbase_createMimeDataFromSelection(self.h), owned: false)

proc QTextEditcanInsertFromMimeData*(self: gen_qtextedit_types.QTextEdit, source: gen_qmimedata_types.QMimeData): bool =
  fcQTextEdit_virtualbase_canInsertFromMimeData(self.h, source.h)

proc QTextEditinsertFromMimeData*(self: gen_qtextedit_types.QTextEdit, source: gen_qmimedata_types.QMimeData): void =
  fcQTextEdit_virtualbase_insertFromMimeData(self.h, source.h)

proc QTextEditinputMethodEvent*(self: gen_qtextedit_types.QTextEdit, param1: gen_qevent_types.QInputMethodEvent): void =
  fcQTextEdit_virtualbase_inputMethodEvent(self.h, param1.h)

proc QTextEditscrollContentsBy*(self: gen_qtextedit_types.QTextEdit, dx: cint, dy: cint): void =
  fcQTextEdit_virtualbase_scrollContentsBy(self.h, dx, dy)

proc QTextEditdoSetTextCursor*(self: gen_qtextedit_types.QTextEdit, cursor: gen_qtextcursor_types.QTextCursor): void =
  fcQTextEdit_virtualbase_doSetTextCursor(self.h, cursor.h)

proc QTextEditminimumSizeHint*(self: gen_qtextedit_types.QTextEdit): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTextEdit_virtualbase_minimumSizeHint(self.h), owned: true)

proc QTextEditsizeHint*(self: gen_qtextedit_types.QTextEdit): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTextEdit_virtualbase_sizeHint(self.h), owned: true)

proc QTextEditsetupViewport*(self: gen_qtextedit_types.QTextEdit, viewport: gen_qwidget_types.QWidget): void =
  fcQTextEdit_virtualbase_setupViewport(self.h, viewport.h)

proc QTextEditeventFilter*(self: gen_qtextedit_types.QTextEdit, param1: gen_qobject_types.QObject, param2: gen_qcoreevent_types.QEvent): bool =
  fcQTextEdit_virtualbase_eventFilter(self.h, param1.h, param2.h)

proc QTextEditviewportEvent*(self: gen_qtextedit_types.QTextEdit, param1: gen_qcoreevent_types.QEvent): bool =
  fcQTextEdit_virtualbase_viewportEvent(self.h, param1.h)

proc QTextEditviewportSizeHint*(self: gen_qtextedit_types.QTextEdit): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTextEdit_virtualbase_viewportSizeHint(self.h), owned: true)

proc QTextEditdevType*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_virtualbase_devType(self.h)

proc QTextEditsetVisible*(self: gen_qtextedit_types.QTextEdit, visible: bool): void =
  fcQTextEdit_virtualbase_setVisible(self.h, visible)

proc QTextEditheightForWidth*(self: gen_qtextedit_types.QTextEdit, param1: cint): cint =
  fcQTextEdit_virtualbase_heightForWidth(self.h, param1)

proc QTextEdithasHeightForWidth*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_virtualbase_hasHeightForWidth(self.h)

proc QTextEditpaintEngine*(self: gen_qtextedit_types.QTextEdit): gen_qpaintengine_types.QPaintEngine =
  gen_qpaintengine_types.QPaintEngine(h: fcQTextEdit_virtualbase_paintEngine(self.h), owned: false)

proc QTextEditenterEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qcoreevent_types.QEvent): void =
  fcQTextEdit_virtualbase_enterEvent(self.h, event.h)

proc QTextEditleaveEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qcoreevent_types.QEvent): void =
  fcQTextEdit_virtualbase_leaveEvent(self.h, event.h)

proc QTextEditmoveEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qevent_types.QMoveEvent): void =
  fcQTextEdit_virtualbase_moveEvent(self.h, event.h)

proc QTextEditcloseEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qevent_types.QCloseEvent): void =
  fcQTextEdit_virtualbase_closeEvent(self.h, event.h)

proc QTextEdittabletEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qevent_types.QTabletEvent): void =
  fcQTextEdit_virtualbase_tabletEvent(self.h, event.h)

proc QTextEditactionEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qevent_types.QActionEvent): void =
  fcQTextEdit_virtualbase_actionEvent(self.h, event.h)

proc QTextEdithideEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qevent_types.QHideEvent): void =
  fcQTextEdit_virtualbase_hideEvent(self.h, event.h)

proc QTextEditnativeEvent*(self: gen_qtextedit_types.QTextEdit, eventType: openArray[byte], message: pointer, resultVal: ptr clong): bool =
  fcQTextEdit_virtualbase_nativeEvent(self.h, struct_seaqt_string(data: if len(eventType) > 0: addr eventType[0] else: nil, len: csize_t(len(eventType))), message, resultVal)

proc QTextEditmetric*(self: gen_qtextedit_types.QTextEdit, param1: cint): cint =
  fcQTextEdit_virtualbase_metric(self.h, cint(param1))

proc QTextEditinitPainter*(self: gen_qtextedit_types.QTextEdit, painter: gen_qpainter_types.QPainter): void =
  fcQTextEdit_virtualbase_initPainter(self.h, painter.h)

proc QTextEditredirected*(self: gen_qtextedit_types.QTextEdit, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice =
  gen_qpaintdevice_types.QPaintDevice(h: fcQTextEdit_virtualbase_redirected(self.h, offset.h), owned: false)

proc QTextEditsharedPainter*(self: gen_qtextedit_types.QTextEdit): gen_qpainter_types.QPainter =
  gen_qpainter_types.QPainter(h: fcQTextEdit_virtualbase_sharedPainter(self.h), owned: false)

proc QTextEditchildEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qcoreevent_types.QChildEvent): void =
  fcQTextEdit_virtualbase_childEvent(self.h, event.h)

proc QTextEditcustomEvent*(self: gen_qtextedit_types.QTextEdit, event: gen_qcoreevent_types.QEvent): void =
  fcQTextEdit_virtualbase_customEvent(self.h, event.h)

proc QTextEditconnectNotify*(self: gen_qtextedit_types.QTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQTextEdit_virtualbase_connectNotify(self.h, signal.h)

proc QTextEditdisconnectNotify*(self: gen_qtextedit_types.QTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQTextEdit_virtualbase_disconnectNotify(self.h, signal.h)


proc fcQTextEdit_vtable_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].metaObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = (param1)
  var virtualReturn = vtbl[].metacast(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = vtbl[].metacall(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTextEdit_vtable_callback_loadResource(self: pointer, typeVal: cint, name: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = typeVal
  let slotval2 = gen_qurl_types.QUrl(h: name, owned: false)
  var virtualReturn = vtbl[].loadResource(self, slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_inputMethodQueryProperty(self: pointer, property: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = cint(property)
  var virtualReturn = vtbl[].inputMethodQueryProperty(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_event(self: pointer, e: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: e, owned: false)
  var virtualReturn = vtbl[].event(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_timerEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: e, owned: false)
  vtbl[].timerEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_keyPressEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: e, owned: false)
  vtbl[].keyPressEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_keyReleaseEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: e, owned: false)
  vtbl[].keyReleaseEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_resizeEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QResizeEvent(h: e, owned: false)
  vtbl[].resizeEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_paintEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QPaintEvent(h: e, owned: false)
  vtbl[].paintEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_mousePressEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  vtbl[].mousePressEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_mouseMoveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  vtbl[].mouseMoveEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_mouseReleaseEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  vtbl[].mouseReleaseEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_mouseDoubleClickEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  vtbl[].mouseDoubleClickEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_focusNextPrevChild(self: pointer, next: bool): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = next
  var virtualReturn = vtbl[].focusNextPrevChild(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_contextMenuEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QContextMenuEvent(h: e, owned: false)
  vtbl[].contextMenuEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_dragEnterEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QDragEnterEvent(h: e, owned: false)
  vtbl[].dragEnterEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_dragLeaveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QDragLeaveEvent(h: e, owned: false)
  vtbl[].dragLeaveEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_dragMoveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QDragMoveEvent(h: e, owned: false)
  vtbl[].dragMoveEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_dropEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QDropEvent(h: e, owned: false)
  vtbl[].dropEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_focusInEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: e, owned: false)
  vtbl[].focusInEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_focusOutEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: e, owned: false)
  vtbl[].focusOutEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_showEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QShowEvent(h: param1, owned: false)
  vtbl[].showEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_changeEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: e, owned: false)
  vtbl[].changeEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_wheelEvent(self: pointer, e: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QWheelEvent(h: e, owned: false)
  vtbl[].wheelEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_createMimeDataFromSelection(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].createMimeDataFromSelection(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_canInsertFromMimeData(self: pointer, source: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qmimedata_types.QMimeData(h: source, owned: false)
  var virtualReturn = vtbl[].canInsertFromMimeData(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_insertFromMimeData(self: pointer, source: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qmimedata_types.QMimeData(h: source, owned: false)
  vtbl[].insertFromMimeData(self, slotval1)

proc fcQTextEdit_vtable_callback_inputMethodEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QInputMethodEvent(h: param1, owned: false)
  vtbl[].inputMethodEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = dx
  let slotval2 = dy
  vtbl[].scrollContentsBy(self, slotval1, slotval2)

proc fcQTextEdit_vtable_callback_doSetTextCursor(self: pointer, cursor: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qtextcursor_types.QTextCursor(h: cursor, owned: false)
  vtbl[].doSetTextCursor(self, slotval1)

proc fcQTextEdit_vtable_callback_minimumSizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].minimumSizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_sizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].sizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_setupViewport(self: pointer, viewport: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qwidget_types.QWidget(h: viewport, owned: false)
  vtbl[].setupViewport(self, slotval1)

proc fcQTextEdit_vtable_callback_eventFilter(self: pointer, param1: pointer, param2: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qobject_types.QObject(h: param1, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: param2, owned: false)
  var virtualReturn = vtbl[].eventFilter(self, slotval1, slotval2)
  virtualReturn

proc fcQTextEdit_vtable_callback_viewportEvent(self: pointer, param1: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: param1, owned: false)
  var virtualReturn = vtbl[].viewportEvent(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_viewportSizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].viewportSizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_devType(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].devType(self)
  virtualReturn

proc fcQTextEdit_vtable_callback_setVisible(self: pointer, visible: bool): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = visible
  vtbl[].setVisible(self, slotval1)

proc fcQTextEdit_vtable_callback_heightForWidth(self: pointer, param1: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = param1
  var virtualReturn = vtbl[].heightForWidth(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_hasHeightForWidth(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].hasHeightForWidth(self)
  virtualReturn

proc fcQTextEdit_vtable_callback_paintEngine(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].paintEngine(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_enterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].enterEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_leaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].leaveEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_moveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QMoveEvent(h: event, owned: false)
  vtbl[].moveEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_closeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QCloseEvent(h: event, owned: false)
  vtbl[].closeEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_tabletEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QTabletEvent(h: event, owned: false)
  vtbl[].tabletEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_actionEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QActionEvent(h: event, owned: false)
  vtbl[].actionEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_hideEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qevent_types.QHideEvent(h: event, owned: false)
  vtbl[].hideEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr clong): bool {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = vtbl[].nativeEvent(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTextEdit_vtable_callback_metric(self: pointer, param1: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = cint(param1)
  var virtualReturn = vtbl[].metric(self, slotval1)
  virtualReturn

proc fcQTextEdit_vtable_callback_initPainter(self: pointer, painter: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  vtbl[].initPainter(self, slotval1)

proc fcQTextEdit_vtable_callback_redirected(self: pointer, offset: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: offset, owned: false)
  var virtualReturn = vtbl[].redirected(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_sharedPainter(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  var virtualReturn = vtbl[].sharedPainter(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_vtable_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  vtbl[].childEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].customEvent(self, slotval1)

proc fcQTextEdit_vtable_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].connectNotify(self, slotval1)

proc fcQTextEdit_vtable_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTextEditVTable](fcQTextEdit_vdata(self)[])
  let self = QTextEdit(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].disconnectNotify(self, slotval1)

type VirtualQTextEdit* {.inheritable.} = ref object of QTextEdit
  vtbl*: cQTextEditVTable

method metaObject*(self: VirtualQTextEdit): gen_qobjectdefs_types.QMetaObject {.base.} =
  QTextEditmetaObject(self[])
method metacast*(self: VirtualQTextEdit, param1: cstring): pointer {.base.} =
  QTextEditmetacast(self[], param1)
method metacall*(self: VirtualQTextEdit, param1: cint, param2: cint, param3: pointer): cint {.base.} =
  QTextEditmetacall(self[], param1, param2, param3)
method loadResource*(self: VirtualQTextEdit, typeVal: cint, name: gen_qurl_types.QUrl): gen_qvariant_types.QVariant {.base.} =
  QTextEditloadResource(self[], typeVal, name)
method inputMethodQuery*(self: VirtualQTextEdit, property: cint): gen_qvariant_types.QVariant {.base.} =
  QTextEditinputMethodQuery(self[], property)
method event*(self: VirtualQTextEdit, e: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTextEditevent(self[], e)
method timerEvent*(self: VirtualQTextEdit, e: gen_qcoreevent_types.QTimerEvent): void {.base.} =
  QTextEdittimerEvent(self[], e)
method keyPressEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QKeyEvent): void {.base.} =
  QTextEditkeyPressEvent(self[], e)
method keyReleaseEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QKeyEvent): void {.base.} =
  QTextEditkeyReleaseEvent(self[], e)
method resizeEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QResizeEvent): void {.base.} =
  QTextEditresizeEvent(self[], e)
method paintEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QPaintEvent): void {.base.} =
  QTextEditpaintEvent(self[], e)
method mousePressEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QMouseEvent): void {.base.} =
  QTextEditmousePressEvent(self[], e)
method mouseMoveEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QMouseEvent): void {.base.} =
  QTextEditmouseMoveEvent(self[], e)
method mouseReleaseEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QMouseEvent): void {.base.} =
  QTextEditmouseReleaseEvent(self[], e)
method mouseDoubleClickEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QMouseEvent): void {.base.} =
  QTextEditmouseDoubleClickEvent(self[], e)
method focusNextPrevChild*(self: VirtualQTextEdit, next: bool): bool {.base.} =
  QTextEditfocusNextPrevChild(self[], next)
method contextMenuEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QContextMenuEvent): void {.base.} =
  QTextEditcontextMenuEvent(self[], e)
method dragEnterEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QDragEnterEvent): void {.base.} =
  QTextEditdragEnterEvent(self[], e)
method dragLeaveEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QDragLeaveEvent): void {.base.} =
  QTextEditdragLeaveEvent(self[], e)
method dragMoveEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QDragMoveEvent): void {.base.} =
  QTextEditdragMoveEvent(self[], e)
method dropEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QDropEvent): void {.base.} =
  QTextEditdropEvent(self[], e)
method focusInEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QFocusEvent): void {.base.} =
  QTextEditfocusInEvent(self[], e)
method focusOutEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QFocusEvent): void {.base.} =
  QTextEditfocusOutEvent(self[], e)
method showEvent*(self: VirtualQTextEdit, param1: gen_qevent_types.QShowEvent): void {.base.} =
  QTextEditshowEvent(self[], param1)
method changeEvent*(self: VirtualQTextEdit, e: gen_qcoreevent_types.QEvent): void {.base.} =
  QTextEditchangeEvent(self[], e)
method wheelEvent*(self: VirtualQTextEdit, e: gen_qevent_types.QWheelEvent): void {.base.} =
  QTextEditwheelEvent(self[], e)
method createMimeDataFromSelection*(self: VirtualQTextEdit): gen_qmimedata_types.QMimeData {.base.} =
  QTextEditcreateMimeDataFromSelection(self[])
method canInsertFromMimeData*(self: VirtualQTextEdit, source: gen_qmimedata_types.QMimeData): bool {.base.} =
  QTextEditcanInsertFromMimeData(self[], source)
method insertFromMimeData*(self: VirtualQTextEdit, source: gen_qmimedata_types.QMimeData): void {.base.} =
  QTextEditinsertFromMimeData(self[], source)
method inputMethodEvent*(self: VirtualQTextEdit, param1: gen_qevent_types.QInputMethodEvent): void {.base.} =
  QTextEditinputMethodEvent(self[], param1)
method scrollContentsBy*(self: VirtualQTextEdit, dx: cint, dy: cint): void {.base.} =
  QTextEditscrollContentsBy(self[], dx, dy)
method doSetTextCursor*(self: VirtualQTextEdit, cursor: gen_qtextcursor_types.QTextCursor): void {.base.} =
  QTextEditdoSetTextCursor(self[], cursor)
method minimumSizeHint*(self: VirtualQTextEdit): gen_qsize_types.QSize {.base.} =
  QTextEditminimumSizeHint(self[])
method sizeHint*(self: VirtualQTextEdit): gen_qsize_types.QSize {.base.} =
  QTextEditsizeHint(self[])
method setupViewport*(self: VirtualQTextEdit, viewport: gen_qwidget_types.QWidget): void {.base.} =
  QTextEditsetupViewport(self[], viewport)
method eventFilter*(self: VirtualQTextEdit, param1: gen_qobject_types.QObject, param2: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTextEditeventFilter(self[], param1, param2)
method viewportEvent*(self: VirtualQTextEdit, param1: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTextEditviewportEvent(self[], param1)
method viewportSizeHint*(self: VirtualQTextEdit): gen_qsize_types.QSize {.base.} =
  QTextEditviewportSizeHint(self[])
method devType*(self: VirtualQTextEdit): cint {.base.} =
  QTextEditdevType(self[])
method setVisible*(self: VirtualQTextEdit, visible: bool): void {.base.} =
  QTextEditsetVisible(self[], visible)
method heightForWidth*(self: VirtualQTextEdit, param1: cint): cint {.base.} =
  QTextEditheightForWidth(self[], param1)
method hasHeightForWidth*(self: VirtualQTextEdit): bool {.base.} =
  QTextEdithasHeightForWidth(self[])
method paintEngine*(self: VirtualQTextEdit): gen_qpaintengine_types.QPaintEngine {.base.} =
  QTextEditpaintEngine(self[])
method enterEvent*(self: VirtualQTextEdit, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTextEditenterEvent(self[], event)
method leaveEvent*(self: VirtualQTextEdit, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTextEditleaveEvent(self[], event)
method moveEvent*(self: VirtualQTextEdit, event: gen_qevent_types.QMoveEvent): void {.base.} =
  QTextEditmoveEvent(self[], event)
method closeEvent*(self: VirtualQTextEdit, event: gen_qevent_types.QCloseEvent): void {.base.} =
  QTextEditcloseEvent(self[], event)
method tabletEvent*(self: VirtualQTextEdit, event: gen_qevent_types.QTabletEvent): void {.base.} =
  QTextEdittabletEvent(self[], event)
method actionEvent*(self: VirtualQTextEdit, event: gen_qevent_types.QActionEvent): void {.base.} =
  QTextEditactionEvent(self[], event)
method hideEvent*(self: VirtualQTextEdit, event: gen_qevent_types.QHideEvent): void {.base.} =
  QTextEdithideEvent(self[], event)
method nativeEvent*(self: VirtualQTextEdit, eventType: openArray[byte], message: pointer, resultVal: ptr clong): bool {.base.} =
  QTextEditnativeEvent(self[], eventType, message, resultVal)
method metric*(self: VirtualQTextEdit, param1: cint): cint {.base.} =
  QTextEditmetric(self[], param1)
method initPainter*(self: VirtualQTextEdit, painter: gen_qpainter_types.QPainter): void {.base.} =
  QTextEditinitPainter(self[], painter)
method redirected*(self: VirtualQTextEdit, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice {.base.} =
  QTextEditredirected(self[], offset)
method sharedPainter*(self: VirtualQTextEdit): gen_qpainter_types.QPainter {.base.} =
  QTextEditsharedPainter(self[])
method childEvent*(self: VirtualQTextEdit, event: gen_qcoreevent_types.QChildEvent): void {.base.} =
  QTextEditchildEvent(self[], event)
method customEvent*(self: VirtualQTextEdit, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTextEditcustomEvent(self[], event)
method connectNotify*(self: VirtualQTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QTextEditconnectNotify(self[], signal)
method disconnectNotify*(self: VirtualQTextEdit, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QTextEditdisconnectNotify(self[], signal)

proc fcQTextEdit_method_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.metaObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = (param1)
  var virtualReturn = inst.metacast(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = inst.metacall(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTextEdit_method_callback_loadResource(self: pointer, typeVal: cint, name: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = typeVal
  let slotval2 = gen_qurl_types.QUrl(h: name, owned: false)
  var virtualReturn = inst.loadResource(slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_inputMethodQueryProperty(self: pointer, property: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = cint(property)
  var virtualReturn = inst.inputMethodQuery(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_event(self: pointer, e: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: e, owned: false)
  var virtualReturn = inst.event(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_timerEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: e, owned: false)
  inst.timerEvent(slotval1)

proc fcQTextEdit_method_callback_keyPressEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: e, owned: false)
  inst.keyPressEvent(slotval1)

proc fcQTextEdit_method_callback_keyReleaseEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: e, owned: false)
  inst.keyReleaseEvent(slotval1)

proc fcQTextEdit_method_callback_resizeEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QResizeEvent(h: e, owned: false)
  inst.resizeEvent(slotval1)

proc fcQTextEdit_method_callback_paintEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QPaintEvent(h: e, owned: false)
  inst.paintEvent(slotval1)

proc fcQTextEdit_method_callback_mousePressEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  inst.mousePressEvent(slotval1)

proc fcQTextEdit_method_callback_mouseMoveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  inst.mouseMoveEvent(slotval1)

proc fcQTextEdit_method_callback_mouseReleaseEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  inst.mouseReleaseEvent(slotval1)

proc fcQTextEdit_method_callback_mouseDoubleClickEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: e, owned: false)
  inst.mouseDoubleClickEvent(slotval1)

proc fcQTextEdit_method_callback_focusNextPrevChild(self: pointer, next: bool): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = next
  var virtualReturn = inst.focusNextPrevChild(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_contextMenuEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QContextMenuEvent(h: e, owned: false)
  inst.contextMenuEvent(slotval1)

proc fcQTextEdit_method_callback_dragEnterEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragEnterEvent(h: e, owned: false)
  inst.dragEnterEvent(slotval1)

proc fcQTextEdit_method_callback_dragLeaveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragLeaveEvent(h: e, owned: false)
  inst.dragLeaveEvent(slotval1)

proc fcQTextEdit_method_callback_dragMoveEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragMoveEvent(h: e, owned: false)
  inst.dragMoveEvent(slotval1)

proc fcQTextEdit_method_callback_dropEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QDropEvent(h: e, owned: false)
  inst.dropEvent(slotval1)

proc fcQTextEdit_method_callback_focusInEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: e, owned: false)
  inst.focusInEvent(slotval1)

proc fcQTextEdit_method_callback_focusOutEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: e, owned: false)
  inst.focusOutEvent(slotval1)

proc fcQTextEdit_method_callback_showEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QShowEvent(h: param1, owned: false)
  inst.showEvent(slotval1)

proc fcQTextEdit_method_callback_changeEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: e, owned: false)
  inst.changeEvent(slotval1)

proc fcQTextEdit_method_callback_wheelEvent(self: pointer, e: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QWheelEvent(h: e, owned: false)
  inst.wheelEvent(slotval1)

proc fcQTextEdit_method_callback_createMimeDataFromSelection(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.createMimeDataFromSelection()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_canInsertFromMimeData(self: pointer, source: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qmimedata_types.QMimeData(h: source, owned: false)
  var virtualReturn = inst.canInsertFromMimeData(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_insertFromMimeData(self: pointer, source: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qmimedata_types.QMimeData(h: source, owned: false)
  inst.insertFromMimeData(slotval1)

proc fcQTextEdit_method_callback_inputMethodEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QInputMethodEvent(h: param1, owned: false)
  inst.inputMethodEvent(slotval1)

proc fcQTextEdit_method_callback_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = dx
  let slotval2 = dy
  inst.scrollContentsBy(slotval1, slotval2)

proc fcQTextEdit_method_callback_doSetTextCursor(self: pointer, cursor: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qtextcursor_types.QTextCursor(h: cursor, owned: false)
  inst.doSetTextCursor(slotval1)

proc fcQTextEdit_method_callback_minimumSizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.minimumSizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_sizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.sizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_setupViewport(self: pointer, viewport: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qwidget_types.QWidget(h: viewport, owned: false)
  inst.setupViewport(slotval1)

proc fcQTextEdit_method_callback_eventFilter(self: pointer, param1: pointer, param2: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: param1, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: param2, owned: false)
  var virtualReturn = inst.eventFilter(slotval1, slotval2)
  virtualReturn

proc fcQTextEdit_method_callback_viewportEvent(self: pointer, param1: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: param1, owned: false)
  var virtualReturn = inst.viewportEvent(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_viewportSizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.viewportSizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_devType(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.devType()
  virtualReturn

proc fcQTextEdit_method_callback_setVisible(self: pointer, visible: bool): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = visible
  inst.setVisible(slotval1)

proc fcQTextEdit_method_callback_heightForWidth(self: pointer, param1: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = param1
  var virtualReturn = inst.heightForWidth(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_hasHeightForWidth(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.hasHeightForWidth()
  virtualReturn

proc fcQTextEdit_method_callback_paintEngine(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.paintEngine()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_enterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.enterEvent(slotval1)

proc fcQTextEdit_method_callback_leaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.leaveEvent(slotval1)

proc fcQTextEdit_method_callback_moveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QMoveEvent(h: event, owned: false)
  inst.moveEvent(slotval1)

proc fcQTextEdit_method_callback_closeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QCloseEvent(h: event, owned: false)
  inst.closeEvent(slotval1)

proc fcQTextEdit_method_callback_tabletEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QTabletEvent(h: event, owned: false)
  inst.tabletEvent(slotval1)

proc fcQTextEdit_method_callback_actionEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QActionEvent(h: event, owned: false)
  inst.actionEvent(slotval1)

proc fcQTextEdit_method_callback_hideEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qevent_types.QHideEvent(h: event, owned: false)
  inst.hideEvent(slotval1)

proc fcQTextEdit_method_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr clong): bool {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = inst.nativeEvent(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTextEdit_method_callback_metric(self: pointer, param1: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = cint(param1)
  var virtualReturn = inst.metric(slotval1)
  virtualReturn

proc fcQTextEdit_method_callback_initPainter(self: pointer, painter: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  inst.initPainter(slotval1)

proc fcQTextEdit_method_callback_redirected(self: pointer, offset: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: offset, owned: false)
  var virtualReturn = inst.redirected(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_sharedPainter(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  var virtualReturn = inst.sharedPainter()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTextEdit_method_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  inst.childEvent(slotval1)

proc fcQTextEdit_method_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.customEvent(slotval1)

proc fcQTextEdit_method_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.connectNotify(slotval1)

proc fcQTextEdit_method_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTextEdit](fcQTextEdit_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.disconnectNotify(slotval1)


proc zoomInF*(self: gen_qtextedit_types.QTextEdit, range: float32): void =
  fcQTextEdit_protectedbase_zoomInF(self.h, range)

proc setViewportMargins*(self: gen_qtextedit_types.QTextEdit, left: cint, top: cint, right: cint, bottom: cint): void =
  fcQTextEdit_protectedbase_setViewportMargins_left_top_right_bottom(self.h, left, top, right, bottom)

proc viewportMargins*(self: gen_qtextedit_types.QTextEdit): gen_qmargins_types.QMargins =
  gen_qmargins_types.QMargins(h: fcQTextEdit_protectedbase_viewportMargins(self.h), owned: true)

proc drawFrame*(self: gen_qtextedit_types.QTextEdit, param1: gen_qpainter_types.QPainter): void =
  fcQTextEdit_protectedbase_drawFrame(self.h, param1.h)

proc initStyleOption*(self: gen_qtextedit_types.QTextEdit, option: gen_qstyleoption_types.QStyleOptionFrame): void =
  fcQTextEdit_protectedbase_initStyleOption(self.h, option.h)

proc updateMicroFocus*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_protectedbase_updateMicroFocus(self.h)

proc createX*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_protectedbase_create(self.h)

proc destroy*(self: gen_qtextedit_types.QTextEdit): void =
  fcQTextEdit_protectedbase_destroy(self.h)

proc focusNextChild*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_protectedbase_focusNextChild(self.h)

proc focusPreviousChild*(self: gen_qtextedit_types.QTextEdit): bool =
  fcQTextEdit_protectedbase_focusPreviousChild(self.h)

proc sender*(self: gen_qtextedit_types.QTextEdit): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQTextEdit_protectedbase_sender(self.h), owned: false)

proc senderSignalIndex*(self: gen_qtextedit_types.QTextEdit): cint =
  fcQTextEdit_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qtextedit_types.QTextEdit, signal: cstring): cint =
  fcQTextEdit_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qtextedit_types.QTextEdit, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQTextEdit_protectedbase_isSignalConnected(self.h, signal.h)

proc create*(T: type gen_qtextedit_types.QTextEdit,
    vtbl: ref QTextEditVTable = nil): gen_qtextedit_types.QTextEdit =
  let vtbl = if vtbl == nil: new QTextEditVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTextEditVTable](fcQTextEdit_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTextEdit_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTextEdit_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTextEdit_vtable_callback_metacall
  if not isNil(vtbl[].loadResource):
    vtbl[].vtbl.loadResource = fcQTextEdit_vtable_callback_loadResource
  if not isNil(vtbl[].inputMethodQueryProperty):
    vtbl[].vtbl.inputMethodQueryProperty = fcQTextEdit_vtable_callback_inputMethodQueryProperty
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTextEdit_vtable_callback_event
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTextEdit_vtable_callback_timerEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTextEdit_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTextEdit_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTextEdit_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTextEdit_vtable_callback_paintEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTextEdit_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTextEdit_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTextEdit_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTextEdit_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTextEdit_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTextEdit_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTextEdit_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTextEdit_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTextEdit_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTextEdit_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTextEdit_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTextEdit_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTextEdit_vtable_callback_showEvent
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTextEdit_vtable_callback_changeEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTextEdit_vtable_callback_wheelEvent
  if not isNil(vtbl[].createMimeDataFromSelection):
    vtbl[].vtbl.createMimeDataFromSelection = fcQTextEdit_vtable_callback_createMimeDataFromSelection
  if not isNil(vtbl[].canInsertFromMimeData):
    vtbl[].vtbl.canInsertFromMimeData = fcQTextEdit_vtable_callback_canInsertFromMimeData
  if not isNil(vtbl[].insertFromMimeData):
    vtbl[].vtbl.insertFromMimeData = fcQTextEdit_vtable_callback_insertFromMimeData
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTextEdit_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTextEdit_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].doSetTextCursor):
    vtbl[].vtbl.doSetTextCursor = fcQTextEdit_vtable_callback_doSetTextCursor
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTextEdit_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTextEdit_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTextEdit_vtable_callback_setupViewport
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTextEdit_vtable_callback_eventFilter
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTextEdit_vtable_callback_viewportEvent
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTextEdit_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTextEdit_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTextEdit_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTextEdit_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTextEdit_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTextEdit_vtable_callback_paintEngine
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTextEdit_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTextEdit_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTextEdit_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTextEdit_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTextEdit_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTextEdit_vtable_callback_actionEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTextEdit_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTextEdit_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTextEdit_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTextEdit_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTextEdit_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTextEdit_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTextEdit_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTextEdit_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTextEdit_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTextEdit_vtable_callback_disconnectNotify
  let tmp = gen_qtextedit_types.QTextEdit(h: fcQTextEdit_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQTextEdit_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qtextedit_types.QTextEdit,
    text: openArray[char],
    vtbl: ref QTextEditVTable = nil): gen_qtextedit_types.QTextEdit =
  let vtbl = if vtbl == nil: new QTextEditVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTextEditVTable](fcQTextEdit_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTextEdit_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTextEdit_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTextEdit_vtable_callback_metacall
  if not isNil(vtbl[].loadResource):
    vtbl[].vtbl.loadResource = fcQTextEdit_vtable_callback_loadResource
  if not isNil(vtbl[].inputMethodQueryProperty):
    vtbl[].vtbl.inputMethodQueryProperty = fcQTextEdit_vtable_callback_inputMethodQueryProperty
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTextEdit_vtable_callback_event
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTextEdit_vtable_callback_timerEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTextEdit_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTextEdit_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTextEdit_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTextEdit_vtable_callback_paintEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTextEdit_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTextEdit_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTextEdit_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTextEdit_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTextEdit_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTextEdit_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTextEdit_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTextEdit_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTextEdit_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTextEdit_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTextEdit_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTextEdit_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTextEdit_vtable_callback_showEvent
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTextEdit_vtable_callback_changeEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTextEdit_vtable_callback_wheelEvent
  if not isNil(vtbl[].createMimeDataFromSelection):
    vtbl[].vtbl.createMimeDataFromSelection = fcQTextEdit_vtable_callback_createMimeDataFromSelection
  if not isNil(vtbl[].canInsertFromMimeData):
    vtbl[].vtbl.canInsertFromMimeData = fcQTextEdit_vtable_callback_canInsertFromMimeData
  if not isNil(vtbl[].insertFromMimeData):
    vtbl[].vtbl.insertFromMimeData = fcQTextEdit_vtable_callback_insertFromMimeData
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTextEdit_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTextEdit_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].doSetTextCursor):
    vtbl[].vtbl.doSetTextCursor = fcQTextEdit_vtable_callback_doSetTextCursor
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTextEdit_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTextEdit_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTextEdit_vtable_callback_setupViewport
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTextEdit_vtable_callback_eventFilter
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTextEdit_vtable_callback_viewportEvent
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTextEdit_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTextEdit_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTextEdit_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTextEdit_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTextEdit_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTextEdit_vtable_callback_paintEngine
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTextEdit_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTextEdit_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTextEdit_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTextEdit_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTextEdit_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTextEdit_vtable_callback_actionEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTextEdit_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTextEdit_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTextEdit_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTextEdit_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTextEdit_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTextEdit_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTextEdit_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTextEdit_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTextEdit_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTextEdit_vtable_callback_disconnectNotify
  let tmp = gen_qtextedit_types.QTextEdit(h: fcQTextEdit_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))), owned: true)
  fcQTextEdit_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qtextedit_types.QTextEdit,
    parent: gen_qwidget_types.QWidget,
    vtbl: ref QTextEditVTable = nil): gen_qtextedit_types.QTextEdit =
  let vtbl = if vtbl == nil: new QTextEditVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTextEditVTable](fcQTextEdit_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTextEdit_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTextEdit_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTextEdit_vtable_callback_metacall
  if not isNil(vtbl[].loadResource):
    vtbl[].vtbl.loadResource = fcQTextEdit_vtable_callback_loadResource
  if not isNil(vtbl[].inputMethodQueryProperty):
    vtbl[].vtbl.inputMethodQueryProperty = fcQTextEdit_vtable_callback_inputMethodQueryProperty
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTextEdit_vtable_callback_event
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTextEdit_vtable_callback_timerEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTextEdit_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTextEdit_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTextEdit_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTextEdit_vtable_callback_paintEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTextEdit_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTextEdit_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTextEdit_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTextEdit_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTextEdit_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTextEdit_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTextEdit_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTextEdit_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTextEdit_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTextEdit_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTextEdit_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTextEdit_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTextEdit_vtable_callback_showEvent
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTextEdit_vtable_callback_changeEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTextEdit_vtable_callback_wheelEvent
  if not isNil(vtbl[].createMimeDataFromSelection):
    vtbl[].vtbl.createMimeDataFromSelection = fcQTextEdit_vtable_callback_createMimeDataFromSelection
  if not isNil(vtbl[].canInsertFromMimeData):
    vtbl[].vtbl.canInsertFromMimeData = fcQTextEdit_vtable_callback_canInsertFromMimeData
  if not isNil(vtbl[].insertFromMimeData):
    vtbl[].vtbl.insertFromMimeData = fcQTextEdit_vtable_callback_insertFromMimeData
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTextEdit_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTextEdit_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].doSetTextCursor):
    vtbl[].vtbl.doSetTextCursor = fcQTextEdit_vtable_callback_doSetTextCursor
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTextEdit_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTextEdit_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTextEdit_vtable_callback_setupViewport
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTextEdit_vtable_callback_eventFilter
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTextEdit_vtable_callback_viewportEvent
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTextEdit_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTextEdit_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTextEdit_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTextEdit_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTextEdit_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTextEdit_vtable_callback_paintEngine
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTextEdit_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTextEdit_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTextEdit_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTextEdit_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTextEdit_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTextEdit_vtable_callback_actionEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTextEdit_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTextEdit_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTextEdit_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTextEdit_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTextEdit_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTextEdit_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTextEdit_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTextEdit_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTextEdit_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTextEdit_vtable_callback_disconnectNotify
  let tmp = gen_qtextedit_types.QTextEdit(h: fcQTextEdit_new3(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), parent.h), owned: true)
  fcQTextEdit_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qtextedit_types.QTextEdit,
    text: openArray[char], parent: gen_qwidget_types.QWidget,
    vtbl: ref QTextEditVTable = nil): gen_qtextedit_types.QTextEdit =
  let vtbl = if vtbl == nil: new QTextEditVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTextEditVTable](fcQTextEdit_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTextEdit_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTextEdit_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTextEdit_vtable_callback_metacall
  if not isNil(vtbl[].loadResource):
    vtbl[].vtbl.loadResource = fcQTextEdit_vtable_callback_loadResource
  if not isNil(vtbl[].inputMethodQueryProperty):
    vtbl[].vtbl.inputMethodQueryProperty = fcQTextEdit_vtable_callback_inputMethodQueryProperty
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTextEdit_vtable_callback_event
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTextEdit_vtable_callback_timerEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTextEdit_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTextEdit_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTextEdit_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTextEdit_vtable_callback_paintEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTextEdit_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTextEdit_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTextEdit_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTextEdit_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTextEdit_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTextEdit_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTextEdit_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTextEdit_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTextEdit_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTextEdit_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTextEdit_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTextEdit_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTextEdit_vtable_callback_showEvent
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTextEdit_vtable_callback_changeEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTextEdit_vtable_callback_wheelEvent
  if not isNil(vtbl[].createMimeDataFromSelection):
    vtbl[].vtbl.createMimeDataFromSelection = fcQTextEdit_vtable_callback_createMimeDataFromSelection
  if not isNil(vtbl[].canInsertFromMimeData):
    vtbl[].vtbl.canInsertFromMimeData = fcQTextEdit_vtable_callback_canInsertFromMimeData
  if not isNil(vtbl[].insertFromMimeData):
    vtbl[].vtbl.insertFromMimeData = fcQTextEdit_vtable_callback_insertFromMimeData
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTextEdit_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTextEdit_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].doSetTextCursor):
    vtbl[].vtbl.doSetTextCursor = fcQTextEdit_vtable_callback_doSetTextCursor
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTextEdit_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTextEdit_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTextEdit_vtable_callback_setupViewport
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTextEdit_vtable_callback_eventFilter
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTextEdit_vtable_callback_viewportEvent
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTextEdit_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTextEdit_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTextEdit_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTextEdit_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTextEdit_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTextEdit_vtable_callback_paintEngine
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTextEdit_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTextEdit_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTextEdit_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTextEdit_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTextEdit_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTextEdit_vtable_callback_actionEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTextEdit_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTextEdit_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTextEdit_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTextEdit_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTextEdit_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTextEdit_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTextEdit_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTextEdit_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTextEdit_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTextEdit_vtable_callback_disconnectNotify
  let tmp = gen_qtextedit_types.QTextEdit(h: fcQTextEdit_new4(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))), parent.h), owned: true)
  fcQTextEdit_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQTextEdit_mvtbl = cQTextEditVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQTextEdit()[])](self.fcQTextEdit_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  metaObject: fcQTextEdit_method_callback_metaObject,
  metacast: fcQTextEdit_method_callback_metacast,
  metacall: fcQTextEdit_method_callback_metacall,
  loadResource: fcQTextEdit_method_callback_loadResource,
  inputMethodQueryProperty: fcQTextEdit_method_callback_inputMethodQueryProperty,
  event: fcQTextEdit_method_callback_event,
  timerEvent: fcQTextEdit_method_callback_timerEvent,
  keyPressEvent: fcQTextEdit_method_callback_keyPressEvent,
  keyReleaseEvent: fcQTextEdit_method_callback_keyReleaseEvent,
  resizeEvent: fcQTextEdit_method_callback_resizeEvent,
  paintEvent: fcQTextEdit_method_callback_paintEvent,
  mousePressEvent: fcQTextEdit_method_callback_mousePressEvent,
  mouseMoveEvent: fcQTextEdit_method_callback_mouseMoveEvent,
  mouseReleaseEvent: fcQTextEdit_method_callback_mouseReleaseEvent,
  mouseDoubleClickEvent: fcQTextEdit_method_callback_mouseDoubleClickEvent,
  focusNextPrevChild: fcQTextEdit_method_callback_focusNextPrevChild,
  contextMenuEvent: fcQTextEdit_method_callback_contextMenuEvent,
  dragEnterEvent: fcQTextEdit_method_callback_dragEnterEvent,
  dragLeaveEvent: fcQTextEdit_method_callback_dragLeaveEvent,
  dragMoveEvent: fcQTextEdit_method_callback_dragMoveEvent,
  dropEvent: fcQTextEdit_method_callback_dropEvent,
  focusInEvent: fcQTextEdit_method_callback_focusInEvent,
  focusOutEvent: fcQTextEdit_method_callback_focusOutEvent,
  showEvent: fcQTextEdit_method_callback_showEvent,
  changeEvent: fcQTextEdit_method_callback_changeEvent,
  wheelEvent: fcQTextEdit_method_callback_wheelEvent,
  createMimeDataFromSelection: fcQTextEdit_method_callback_createMimeDataFromSelection,
  canInsertFromMimeData: fcQTextEdit_method_callback_canInsertFromMimeData,
  insertFromMimeData: fcQTextEdit_method_callback_insertFromMimeData,
  inputMethodEvent: fcQTextEdit_method_callback_inputMethodEvent,
  scrollContentsBy: fcQTextEdit_method_callback_scrollContentsBy,
  doSetTextCursor: fcQTextEdit_method_callback_doSetTextCursor,
  minimumSizeHint: fcQTextEdit_method_callback_minimumSizeHint,
  sizeHint: fcQTextEdit_method_callback_sizeHint,
  setupViewport: fcQTextEdit_method_callback_setupViewport,
  eventFilter: fcQTextEdit_method_callback_eventFilter,
  viewportEvent: fcQTextEdit_method_callback_viewportEvent,
  viewportSizeHint: fcQTextEdit_method_callback_viewportSizeHint,
  devType: fcQTextEdit_method_callback_devType,
  setVisible: fcQTextEdit_method_callback_setVisible,
  heightForWidth: fcQTextEdit_method_callback_heightForWidth,
  hasHeightForWidth: fcQTextEdit_method_callback_hasHeightForWidth,
  paintEngine: fcQTextEdit_method_callback_paintEngine,
  enterEvent: fcQTextEdit_method_callback_enterEvent,
  leaveEvent: fcQTextEdit_method_callback_leaveEvent,
  moveEvent: fcQTextEdit_method_callback_moveEvent,
  closeEvent: fcQTextEdit_method_callback_closeEvent,
  tabletEvent: fcQTextEdit_method_callback_tabletEvent,
  actionEvent: fcQTextEdit_method_callback_actionEvent,
  hideEvent: fcQTextEdit_method_callback_hideEvent,
  nativeEvent: fcQTextEdit_method_callback_nativeEvent,
  metric: fcQTextEdit_method_callback_metric,
  initPainter: fcQTextEdit_method_callback_initPainter,
  redirected: fcQTextEdit_method_callback_redirected,
  sharedPainter: fcQTextEdit_method_callback_sharedPainter,
  childEvent: fcQTextEdit_method_callback_childEvent,
  customEvent: fcQTextEdit_method_callback_customEvent,
  connectNotify: fcQTextEdit_method_callback_connectNotify,
  disconnectNotify: fcQTextEdit_method_callback_disconnectNotify,
)
proc create*(T: type gen_qtextedit_types.QTextEdit,
    inst: VirtualQTextEdit) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTextEdit_new(addr(cQTextEdit_mvtbl), csize_t(sizeof(pointer)))
  fcQTextEdit_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qtextedit_types.QTextEdit,
    text: openArray[char],
    inst: VirtualQTextEdit) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTextEdit_new2(addr(cQTextEdit_mvtbl), csize_t(sizeof(pointer)), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))
  fcQTextEdit_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qtextedit_types.QTextEdit,
    parent: gen_qwidget_types.QWidget,
    inst: VirtualQTextEdit) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTextEdit_new3(addr(cQTextEdit_mvtbl), csize_t(sizeof(pointer)), parent.h)
  fcQTextEdit_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qtextedit_types.QTextEdit,
    text: openArray[char], parent: gen_qwidget_types.QWidget,
    inst: VirtualQTextEdit) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTextEdit_new4(addr(cQTextEdit_mvtbl), csize_t(sizeof(pointer)), struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))), parent.h)
  fcQTextEdit_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc staticMetaObject*(_: type gen_qtextedit_types.QTextEdit): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTextEdit_staticMetaObject())
proc cursor*(self: gen_qtextedit_types.QTextEditExtraSelection): gen_qtextcursor_types.QTextCursor =
  gen_qtextcursor_types.QTextCursor(h: fcQTextEditExtraSelection_cursor(self.h), owned: true)

proc setCursor*(self: gen_qtextedit_types.QTextEditExtraSelection, cursor: gen_qtextcursor_types.QTextCursor): void =
  fcQTextEditExtraSelection_setCursor(self.h, cursor.h)

proc format*(self: gen_qtextedit_types.QTextEditExtraSelection): gen_qtextformat_types.QTextCharFormat =
  gen_qtextformat_types.QTextCharFormat(h: fcQTextEditExtraSelection_format(self.h), owned: true)

proc setFormat*(self: gen_qtextedit_types.QTextEditExtraSelection, format: gen_qtextformat_types.QTextCharFormat): void =
  fcQTextEditExtraSelection_setFormat(self.h, format.h)

proc operatorAssign*(self: gen_qtextedit_types.QTextEditExtraSelection, fromVal: gen_qtextedit_types.QTextEditExtraSelection): void =
  fcQTextEditExtraSelection_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qtextedit_types.QTextEditExtraSelection,
    fromVal: gen_qtextedit_types.QTextEditExtraSelection): gen_qtextedit_types.QTextEditExtraSelection =
  let tmp = gen_qtextedit_types.QTextEditExtraSelection(h: fcQTextEditExtraSelection_new(fromVal.h), owned: true)
  tmp
proc create*(T: type gen_qtextedit_types.QTextEditExtraSelection): gen_qtextedit_types.QTextEditExtraSelection =
  let tmp = gen_qtextedit_types.QTextEditExtraSelection(h: fcQTextEditExtraSelection_new2(), owned: true)
  tmp
