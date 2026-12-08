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


import ./gen_qabstracttextdocumentlayout_types
export gen_qabstracttextdocumentlayout_types

import
  ../QtCore/gen_qcoreevent_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ./gen_qpaintdevice_types,
  ./gen_qpainter_types,
  ./gen_qpalette_types,
  ./gen_qtextcursor_types,
  ./gen_qtextdocument_types,
  ./gen_qtextformat_types,
  ./gen_qtextlayout_types,
  ./gen_qtextobject_types
export
  gen_qcoreevent_types,
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qpaintdevice_types,
  gen_qpainter_types,
  gen_qpalette_types,
  gen_qtextcursor_types,
  gen_qtextdocument_types,
  gen_qtextformat_types,
  gen_qtextlayout_types,
  gen_qtextobject_types

type cQAbstractTextDocumentLayout*{.exportc: "QAbstractTextDocumentLayout", incompleteStruct.} = object
type cQTextObjectInterface*{.exportc: "QTextObjectInterface", incompleteStruct.} = object
type cQAbstractTextDocumentLayoutSelection*{.exportc: "QAbstractTextDocumentLayout__Selection", incompleteStruct.} = object
type cQAbstractTextDocumentLayoutPaintContext*{.exportc: "QAbstractTextDocumentLayout__PaintContext", incompleteStruct.} = object

proc fcQAbstractTextDocumentLayout_metaObject(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_metaObject".}
proc fcQAbstractTextDocumentLayout_metacast(self: pointer, param1: cstring): pointer {.importc: "QAbstractTextDocumentLayout_metacast".}
proc fcQAbstractTextDocumentLayout_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAbstractTextDocumentLayout_metacall".}
proc fcQAbstractTextDocumentLayout_trS(s: cstring): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_tr_s".}
proc fcQAbstractTextDocumentLayout_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_trUtf8_s".}
proc fcQAbstractTextDocumentLayout_draw(self: pointer, painter: pointer, context: pointer): void {.importc: "QAbstractTextDocumentLayout_draw".}
proc fcQAbstractTextDocumentLayout_hitTest(self: pointer, point: pointer, accuracy: cint): cint {.importc: "QAbstractTextDocumentLayout_hitTest".}
proc fcQAbstractTextDocumentLayout_anchorAt(self: pointer, pos: pointer): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_anchorAt".}
proc fcQAbstractTextDocumentLayout_imageAt(self: pointer, pos: pointer): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_imageAt".}
proc fcQAbstractTextDocumentLayout_formatAt(self: pointer, pos: pointer): pointer {.importc: "QAbstractTextDocumentLayout_formatAt".}
proc fcQAbstractTextDocumentLayout_blockWithMarkerAt(self: pointer, pos: pointer): pointer {.importc: "QAbstractTextDocumentLayout_blockWithMarkerAt".}
proc fcQAbstractTextDocumentLayout_pageCount(self: pointer): cint {.importc: "QAbstractTextDocumentLayout_pageCount".}
proc fcQAbstractTextDocumentLayout_documentSize(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_documentSize".}
proc fcQAbstractTextDocumentLayout_frameBoundingRect(self: pointer, frame: pointer): pointer {.importc: "QAbstractTextDocumentLayout_frameBoundingRect".}
proc fcQAbstractTextDocumentLayout_blockBoundingRect(self: pointer, blockVal: pointer): pointer {.importc: "QAbstractTextDocumentLayout_blockBoundingRect".}
proc fcQAbstractTextDocumentLayout_setPaintDevice(self: pointer, device: pointer): void {.importc: "QAbstractTextDocumentLayout_setPaintDevice".}
proc fcQAbstractTextDocumentLayout_paintDevice(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_paintDevice".}
proc fcQAbstractTextDocumentLayout_document(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_document".}
proc fcQAbstractTextDocumentLayout_registerHandler(self: pointer, objectType: cint, component: pointer): void {.importc: "QAbstractTextDocumentLayout_registerHandler".}
proc fcQAbstractTextDocumentLayout_unregisterHandlerObjectType(self: pointer, objectType: cint): void {.importc: "QAbstractTextDocumentLayout_unregisterHandler_objectType".}
proc fcQAbstractTextDocumentLayout_handlerForObject(self: pointer, objectType: cint): pointer {.importc: "QAbstractTextDocumentLayout_handlerForObject".}
proc fcQAbstractTextDocumentLayout_update(self: pointer): void {.importc: "QAbstractTextDocumentLayout_update".}
proc fcQAbstractTextDocumentLayout_connect_update(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractTextDocumentLayout_connect_update".}
proc fcQAbstractTextDocumentLayout_updateBlock(self: pointer, blockVal: pointer): void {.importc: "QAbstractTextDocumentLayout_updateBlock".}
proc fcQAbstractTextDocumentLayout_connect_updateBlock(self: pointer, slot: int, callback: proc (slot: int, blockVal: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractTextDocumentLayout_connect_updateBlock".}
proc fcQAbstractTextDocumentLayout_documentSizeChanged(self: pointer, newSize: pointer): void {.importc: "QAbstractTextDocumentLayout_documentSizeChanged".}
proc fcQAbstractTextDocumentLayout_connect_documentSizeChanged(self: pointer, slot: int, callback: proc (slot: int, newSize: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractTextDocumentLayout_connect_documentSizeChanged".}
proc fcQAbstractTextDocumentLayout_pageCountChanged(self: pointer, newPages: cint): void {.importc: "QAbstractTextDocumentLayout_pageCountChanged".}
proc fcQAbstractTextDocumentLayout_connect_pageCountChanged(self: pointer, slot: int, callback: proc (slot: int, newPages: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractTextDocumentLayout_connect_pageCountChanged".}
proc fcQAbstractTextDocumentLayout_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_tr_s_c".}
proc fcQAbstractTextDocumentLayout_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_tr_s_c_n".}
proc fcQAbstractTextDocumentLayout_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_trUtf8_s_c".}
proc fcQAbstractTextDocumentLayout_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAbstractTextDocumentLayout_trUtf8_s_c_n".}
proc fcQAbstractTextDocumentLayout_unregisterHandlerObjectTypeComponent(self: pointer, objectType: cint, component: pointer): void {.importc: "QAbstractTextDocumentLayout_unregisterHandler_objectType_component".}
proc fcQAbstractTextDocumentLayout_update_QRectF(self: pointer, param1: pointer): void {.importc: "QAbstractTextDocumentLayout_update_QRectF".}
proc fcQAbstractTextDocumentLayout_connect_update_QRectF(self: pointer, slot: int, callback: proc (slot: int, param1: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractTextDocumentLayout_connect_update_QRectF".}
proc fcQAbstractTextDocumentLayout_vdata(self: pointer): ptr pointer {.importc: "QAbstractTextDocumentLayout_vdata".}
proc fvdata_cQAbstractTextDocumentLayout(self: pointer): pointer {.importc: "vdata_QAbstractTextDocumentLayout".}

type cQAbstractTextDocumentLayoutVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  metaObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  metacast*: proc(self: pointer, param1: cstring): pointer {.cdecl, raises: [], gcsafe.}
  metacall*: proc(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl, raises: [], gcsafe.}
  draw*: proc(self: pointer, painter: pointer, context: pointer): void {.cdecl, raises: [], gcsafe.}
  hitTest*: proc(self: pointer, point: pointer, accuracy: cint): cint {.cdecl, raises: [], gcsafe.}
  pageCount*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  documentSize*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  frameBoundingRect*: proc(self: pointer, frame: pointer): pointer {.cdecl, raises: [], gcsafe.}
  blockBoundingRect*: proc(self: pointer, blockVal: pointer): pointer {.cdecl, raises: [], gcsafe.}
  documentChanged*: proc(self: pointer, fromVal: cint, charsRemoved: cint, charsAdded: cint): void {.cdecl, raises: [], gcsafe.}
  resizeInlineObject*: proc(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl, raises: [], gcsafe.}
  positionInlineObject*: proc(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl, raises: [], gcsafe.}
  drawInlineObject*: proc(self: pointer, painter: pointer, rect: pointer, objectVal: pointer, posInDocument: cint, format: pointer): void {.cdecl, raises: [], gcsafe.}
  event*: proc(self: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  eventFilter*: proc(self: pointer, watched: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  timerEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  childEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  customEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  connectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
  disconnectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQAbstractTextDocumentLayout_virtualbase_metaObject(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_virtualbase_metaObject".}
proc fcQAbstractTextDocumentLayout_virtualbase_metacast(self: pointer, param1: cstring): pointer {.importc: "QAbstractTextDocumentLayout_virtualbase_metacast".}
proc fcQAbstractTextDocumentLayout_virtualbase_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAbstractTextDocumentLayout_virtualbase_metacall".}
proc fcQAbstractTextDocumentLayout_virtualbase_resizeInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_resizeInlineObject".}
proc fcQAbstractTextDocumentLayout_virtualbase_positionInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_positionInlineObject".}
proc fcQAbstractTextDocumentLayout_virtualbase_drawInlineObject(self: pointer, painter: pointer, rect: pointer, objectVal: pointer, posInDocument: cint, format: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_drawInlineObject".}
proc fcQAbstractTextDocumentLayout_virtualbase_event(self: pointer, event: pointer): bool {.importc: "QAbstractTextDocumentLayout_virtualbase_event".}
proc fcQAbstractTextDocumentLayout_virtualbase_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.importc: "QAbstractTextDocumentLayout_virtualbase_eventFilter".}
proc fcQAbstractTextDocumentLayout_virtualbase_timerEvent(self: pointer, event: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_timerEvent".}
proc fcQAbstractTextDocumentLayout_virtualbase_childEvent(self: pointer, event: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_childEvent".}
proc fcQAbstractTextDocumentLayout_virtualbase_customEvent(self: pointer, event: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_customEvent".}
proc fcQAbstractTextDocumentLayout_virtualbase_connectNotify(self: pointer, signal: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_connectNotify".}
proc fcQAbstractTextDocumentLayout_virtualbase_disconnectNotify(self: pointer, signal: pointer): void {.importc: "QAbstractTextDocumentLayout_virtualbase_disconnectNotify".}
proc fcQAbstractTextDocumentLayout_protectedbase_formatIndex(self: pointer, pos: cint): cint {.importc: "QAbstractTextDocumentLayout_protectedbase_formatIndex".}
proc fcQAbstractTextDocumentLayout_protectedbase_format(self: pointer, pos: cint): pointer {.importc: "QAbstractTextDocumentLayout_protectedbase_format".}
proc fcQAbstractTextDocumentLayout_protectedbase_sender(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout_protectedbase_sender".}
proc fcQAbstractTextDocumentLayout_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QAbstractTextDocumentLayout_protectedbase_senderSignalIndex".}
proc fcQAbstractTextDocumentLayout_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QAbstractTextDocumentLayout_protectedbase_receivers".}
proc fcQAbstractTextDocumentLayout_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QAbstractTextDocumentLayout_protectedbase_isSignalConnected".}
proc fcQAbstractTextDocumentLayout_new(vtbl: pointer, vdata: csize_t, doc: pointer): ptr cQAbstractTextDocumentLayout {.importc: "QAbstractTextDocumentLayout_new".}
proc fcQAbstractTextDocumentLayout_staticMetaObject(): pointer {.importc: "QAbstractTextDocumentLayout_staticMetaObject".}
proc fcQTextObjectInterface_intrinsicSize(self: pointer, doc: pointer, posInDocument: cint, format: pointer): pointer {.importc: "QTextObjectInterface_intrinsicSize".}
proc fcQTextObjectInterface_drawObject(self: pointer, painter: pointer, rect: pointer, doc: pointer, posInDocument: cint, format: pointer): void {.importc: "QTextObjectInterface_drawObject".}
proc fcQTextObjectInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QTextObjectInterface_operatorAssign".}
proc fcQAbstractTextDocumentLayoutSelection_cursor(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout__Selection_cursor".}
proc fcQAbstractTextDocumentLayoutSelection_setCursor(self: pointer, cursor: pointer): void {.importc: "QAbstractTextDocumentLayout__Selection_setCursor".}
proc fcQAbstractTextDocumentLayoutSelection_format(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout__Selection_format".}
proc fcQAbstractTextDocumentLayoutSelection_setFormat(self: pointer, format: pointer): void {.importc: "QAbstractTextDocumentLayout__Selection_setFormat".}
proc fcQAbstractTextDocumentLayoutSelection_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QAbstractTextDocumentLayout__Selection_operatorAssign".}
proc fcQAbstractTextDocumentLayoutSelection_new(fromVal: pointer): ptr cQAbstractTextDocumentLayoutSelection {.importc: "QAbstractTextDocumentLayout__Selection_new_from".}
proc fcQAbstractTextDocumentLayoutSelection_new2(): ptr cQAbstractTextDocumentLayoutSelection {.importc: "QAbstractTextDocumentLayout__Selection_new".}
proc fcQAbstractTextDocumentLayoutPaintContext_cursorPosition(self: pointer): cint {.importc: "QAbstractTextDocumentLayout__PaintContext_cursorPosition".}
proc fcQAbstractTextDocumentLayoutPaintContext_setCursorPosition(self: pointer, cursorPosition: cint): void {.importc: "QAbstractTextDocumentLayout__PaintContext_setCursorPosition".}
proc fcQAbstractTextDocumentLayoutPaintContext_palette(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout__PaintContext_palette".}
proc fcQAbstractTextDocumentLayoutPaintContext_setPalette(self: pointer, palette: pointer): void {.importc: "QAbstractTextDocumentLayout__PaintContext_setPalette".}
proc fcQAbstractTextDocumentLayoutPaintContext_clip(self: pointer): pointer {.importc: "QAbstractTextDocumentLayout__PaintContext_clip".}
proc fcQAbstractTextDocumentLayoutPaintContext_setClip(self: pointer, clip: pointer): void {.importc: "QAbstractTextDocumentLayout__PaintContext_setClip".}
proc fcQAbstractTextDocumentLayoutPaintContext_selections(self: pointer): struct_seaqt_array {.importc: "QAbstractTextDocumentLayout__PaintContext_selections".}
proc fcQAbstractTextDocumentLayoutPaintContext_setSelections(self: pointer, selections: struct_seaqt_array): void {.importc: "QAbstractTextDocumentLayout__PaintContext_setSelections".}
proc fcQAbstractTextDocumentLayoutPaintContext_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QAbstractTextDocumentLayout__PaintContext_operatorAssign".}
proc fcQAbstractTextDocumentLayoutPaintContext_new(): ptr cQAbstractTextDocumentLayoutPaintContext {.importc: "QAbstractTextDocumentLayout__PaintContext_new".}
proc fcQAbstractTextDocumentLayoutPaintContext_new2(fromVal: pointer): ptr cQAbstractTextDocumentLayoutPaintContext {.importc: "QAbstractTextDocumentLayout__PaintContext_new_from".}

proc metaObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAbstractTextDocumentLayout_metaObject(self.h), owned: false)

proc metacast*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, param1: cstring): pointer =
  fcQAbstractTextDocumentLayout_metacast(self.h, param1)

proc metacall*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, param1: cint, param2: cint, param3: pointer): cint =
  fcQAbstractTextDocumentLayout_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring): string =
  let v_ms = fcQAbstractTextDocumentLayout_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring): string =
  let v_ms = fcQAbstractTextDocumentLayout_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc draw*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, context: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): void =
  fcQAbstractTextDocumentLayout_draw(self.h, painter.h, context.h)

proc hitTest*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, point: gen_qpoint_types.QPointF, accuracy: cint): cint =
  fcQAbstractTextDocumentLayout_hitTest(self.h, point.h, cint(accuracy))

proc anchorAt*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: gen_qpoint_types.QPointF): string =
  let v_ms = fcQAbstractTextDocumentLayout_anchorAt(self.h, pos.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc imageAt*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: gen_qpoint_types.QPointF): string =
  let v_ms = fcQAbstractTextDocumentLayout_imageAt(self.h, pos.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc formatAt*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: gen_qpoint_types.QPointF): gen_qtextformat_types.QTextFormat =
  gen_qtextformat_types.QTextFormat(h: fcQAbstractTextDocumentLayout_formatAt(self.h, pos.h), owned: true)

proc blockWithMarkerAt*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: gen_qpoint_types.QPointF): gen_qtextobject_types.QTextBlock =
  gen_qtextobject_types.QTextBlock(h: fcQAbstractTextDocumentLayout_blockWithMarkerAt(self.h, pos.h), owned: true)

proc pageCount*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): cint =
  fcQAbstractTextDocumentLayout_pageCount(self.h)

proc documentSize*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qsize_types.QSizeF =
  gen_qsize_types.QSizeF(h: fcQAbstractTextDocumentLayout_documentSize(self.h), owned: true)

proc frameBoundingRect*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, frame: gen_qtextobject_types.QTextFrame): gen_qrect_types.QRectF =
  gen_qrect_types.QRectF(h: fcQAbstractTextDocumentLayout_frameBoundingRect(self.h, frame.h), owned: true)

proc blockBoundingRect*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, blockVal: gen_qtextobject_types.QTextBlock): gen_qrect_types.QRectF =
  gen_qrect_types.QRectF(h: fcQAbstractTextDocumentLayout_blockBoundingRect(self.h, blockVal.h), owned: true)

proc setPaintDevice*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, device: gen_qpaintdevice_types.QPaintDevice): void =
  fcQAbstractTextDocumentLayout_setPaintDevice(self.h, device.h)

proc paintDevice*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qpaintdevice_types.QPaintDevice =
  gen_qpaintdevice_types.QPaintDevice(h: fcQAbstractTextDocumentLayout_paintDevice(self.h), owned: false)

proc document*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qtextdocument_types.QTextDocument =
  gen_qtextdocument_types.QTextDocument(h: fcQAbstractTextDocumentLayout_document(self.h), owned: false)

proc registerHandler*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, objectType: cint, component: gen_qobject_types.QObject): void =
  fcQAbstractTextDocumentLayout_registerHandler(self.h, objectType, component.h)

proc unregisterHandler*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, objectType: cint): void =
  fcQAbstractTextDocumentLayout_unregisterHandlerObjectType(self.h, objectType)

proc handlerForObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, objectType: cint): gen_qabstracttextdocumentlayout_types.QTextObjectInterface =
  gen_qabstracttextdocumentlayout_types.QTextObjectInterface(h: fcQAbstractTextDocumentLayout_handlerForObject(self.h, objectType), owned: false)

proc update*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): void =
  fcQAbstractTextDocumentLayout_update(self.h)

type QAbstractTextDocumentLayoutupdateSlot* = proc()
proc fcQAbstractTextDocumentLayout_slot_callback_update(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractTextDocumentLayoutupdateSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQAbstractTextDocumentLayout_slot_callback_update_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractTextDocumentLayoutupdateSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUpdate*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, slot: QAbstractTextDocumentLayoutupdateSlot) =
  var tmp = new QAbstractTextDocumentLayoutupdateSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractTextDocumentLayout_connect_update(self.h, cast[int](addr tmp[]), fcQAbstractTextDocumentLayout_slot_callback_update, fcQAbstractTextDocumentLayout_slot_callback_update_release)

proc updateBlock*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, blockVal: gen_qtextobject_types.QTextBlock): void =
  fcQAbstractTextDocumentLayout_updateBlock(self.h, blockVal.h)

type QAbstractTextDocumentLayoutupdateBlockSlot* = proc(blockVal: gen_qtextobject_types.QTextBlock)
proc fcQAbstractTextDocumentLayout_slot_callback_updateBlock(slot: int, blockVal: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractTextDocumentLayoutupdateBlockSlot](cast[pointer](slot))
  let slotval1 = gen_qtextobject_types.QTextBlock(h: blockVal, owned: false)

  nimfunc[](slotval1)

proc fcQAbstractTextDocumentLayout_slot_callback_updateBlock_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractTextDocumentLayoutupdateBlockSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUpdateBlock*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, slot: QAbstractTextDocumentLayoutupdateBlockSlot) =
  var tmp = new QAbstractTextDocumentLayoutupdateBlockSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractTextDocumentLayout_connect_updateBlock(self.h, cast[int](addr tmp[]), fcQAbstractTextDocumentLayout_slot_callback_updateBlock, fcQAbstractTextDocumentLayout_slot_callback_updateBlock_release)

proc documentSizeChanged*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, newSize: gen_qsize_types.QSizeF): void =
  fcQAbstractTextDocumentLayout_documentSizeChanged(self.h, newSize.h)

type QAbstractTextDocumentLayoutdocumentSizeChangedSlot* = proc(newSize: gen_qsize_types.QSizeF)
proc fcQAbstractTextDocumentLayout_slot_callback_documentSizeChanged(slot: int, newSize: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractTextDocumentLayoutdocumentSizeChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qsize_types.QSizeF(h: newSize, owned: false)

  nimfunc[](slotval1)

proc fcQAbstractTextDocumentLayout_slot_callback_documentSizeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractTextDocumentLayoutdocumentSizeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onDocumentSizeChanged*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, slot: QAbstractTextDocumentLayoutdocumentSizeChangedSlot) =
  var tmp = new QAbstractTextDocumentLayoutdocumentSizeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractTextDocumentLayout_connect_documentSizeChanged(self.h, cast[int](addr tmp[]), fcQAbstractTextDocumentLayout_slot_callback_documentSizeChanged, fcQAbstractTextDocumentLayout_slot_callback_documentSizeChanged_release)

proc pageCountChanged*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, newPages: cint): void =
  fcQAbstractTextDocumentLayout_pageCountChanged(self.h, newPages)

type QAbstractTextDocumentLayoutpageCountChangedSlot* = proc(newPages: cint)
proc fcQAbstractTextDocumentLayout_slot_callback_pageCountChanged(slot: int, newPages: cint) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractTextDocumentLayoutpageCountChangedSlot](cast[pointer](slot))
  let slotval1 = newPages

  nimfunc[](slotval1)

proc fcQAbstractTextDocumentLayout_slot_callback_pageCountChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractTextDocumentLayoutpageCountChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onPageCountChanged*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, slot: QAbstractTextDocumentLayoutpageCountChangedSlot) =
  var tmp = new QAbstractTextDocumentLayoutpageCountChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractTextDocumentLayout_connect_pageCountChanged(self.h, cast[int](addr tmp[]), fcQAbstractTextDocumentLayout_slot_callback_pageCountChanged, fcQAbstractTextDocumentLayout_slot_callback_pageCountChanged_release)

proc tr*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring, c: cstring): string =
  let v_ms = fcQAbstractTextDocumentLayout_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAbstractTextDocumentLayout_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring, c: cstring): string =
  let v_ms = fcQAbstractTextDocumentLayout_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAbstractTextDocumentLayout_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc unregisterHandler*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, objectType: cint, component: gen_qobject_types.QObject): void =
  fcQAbstractTextDocumentLayout_unregisterHandlerObjectTypeComponent(self.h, objectType, component.h)

proc update*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, param1: gen_qrect_types.QRectF): void =
  fcQAbstractTextDocumentLayout_update_QRectF(self.h, param1.h)

type QAbstractTextDocumentLayoutupdate_QRectFSlot* = proc(param1: gen_qrect_types.QRectF)
proc fcQAbstractTextDocumentLayout_slot_callback_update_QRectF(slot: int, param1: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractTextDocumentLayoutupdate_QRectFSlot](cast[pointer](slot))
  let slotval1 = gen_qrect_types.QRectF(h: param1, owned: false)

  nimfunc[](slotval1)

proc fcQAbstractTextDocumentLayout_slot_callback_update_QRectF_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractTextDocumentLayoutupdate_QRectFSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUpdate*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, slot: QAbstractTextDocumentLayoutupdate_QRectFSlot) =
  var tmp = new QAbstractTextDocumentLayoutupdate_QRectFSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractTextDocumentLayout_connect_update_QRectF(self.h, cast[int](addr tmp[]), fcQAbstractTextDocumentLayout_slot_callback_update_QRectF, fcQAbstractTextDocumentLayout_slot_callback_update_QRectF_release)

type QAbstractTextDocumentLayoutmetaObjectProc* = proc(self: QAbstractTextDocumentLayout): gen_qobjectdefs_types.QMetaObject {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutmetacastProc* = proc(self: QAbstractTextDocumentLayout, param1: cstring): pointer {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutmetacallProc* = proc(self: QAbstractTextDocumentLayout, param1: cint, param2: cint, param3: pointer): cint {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutdrawProc* = proc(self: QAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, context: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayouthitTestProc* = proc(self: QAbstractTextDocumentLayout, point: gen_qpoint_types.QPointF, accuracy: cint): cint {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutpageCountProc* = proc(self: QAbstractTextDocumentLayout): cint {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutdocumentSizeProc* = proc(self: QAbstractTextDocumentLayout): gen_qsize_types.QSizeF {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutframeBoundingRectProc* = proc(self: QAbstractTextDocumentLayout, frame: gen_qtextobject_types.QTextFrame): gen_qrect_types.QRectF {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutblockBoundingRectProc* = proc(self: QAbstractTextDocumentLayout, blockVal: gen_qtextobject_types.QTextBlock): gen_qrect_types.QRectF {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutdocumentChangedProc* = proc(self: QAbstractTextDocumentLayout, fromVal: cint, charsRemoved: cint, charsAdded: cint): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutresizeInlineObjectProc* = proc(self: QAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutpositionInlineObjectProc* = proc(self: QAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutdrawInlineObjectProc* = proc(self: QAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRectF, objectVal: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayouteventProc* = proc(self: QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QAbstractTextDocumentLayouteventFilterProc* = proc(self: QAbstractTextDocumentLayout, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QAbstractTextDocumentLayouttimerEventProc* = proc(self: QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QTimerEvent): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutchildEventProc* = proc(self: QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QChildEvent): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutcustomEventProc* = proc(self: QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutconnectNotifyProc* = proc(self: QAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}
type QAbstractTextDocumentLayoutdisconnectNotifyProc* = proc(self: QAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}

type QAbstractTextDocumentLayoutVTable* {.inheritable, pure.} = object
  vtbl: cQAbstractTextDocumentLayoutVTable
  metaObject*: QAbstractTextDocumentLayoutmetaObjectProc
  metacast*: QAbstractTextDocumentLayoutmetacastProc
  metacall*: QAbstractTextDocumentLayoutmetacallProc
  draw*: QAbstractTextDocumentLayoutdrawProc
  hitTest*: QAbstractTextDocumentLayouthitTestProc
  pageCount*: QAbstractTextDocumentLayoutpageCountProc
  documentSize*: QAbstractTextDocumentLayoutdocumentSizeProc
  frameBoundingRect*: QAbstractTextDocumentLayoutframeBoundingRectProc
  blockBoundingRect*: QAbstractTextDocumentLayoutblockBoundingRectProc
  documentChanged*: QAbstractTextDocumentLayoutdocumentChangedProc
  resizeInlineObject*: QAbstractTextDocumentLayoutresizeInlineObjectProc
  positionInlineObject*: QAbstractTextDocumentLayoutpositionInlineObjectProc
  drawInlineObject*: QAbstractTextDocumentLayoutdrawInlineObjectProc
  event*: QAbstractTextDocumentLayouteventProc
  eventFilter*: QAbstractTextDocumentLayouteventFilterProc
  timerEvent*: QAbstractTextDocumentLayouttimerEventProc
  childEvent*: QAbstractTextDocumentLayoutchildEventProc
  customEvent*: QAbstractTextDocumentLayoutcustomEventProc
  connectNotify*: QAbstractTextDocumentLayoutconnectNotifyProc
  disconnectNotify*: QAbstractTextDocumentLayoutdisconnectNotifyProc

proc QAbstractTextDocumentLayoutmetaObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAbstractTextDocumentLayout_virtualbase_metaObject(self.h), owned: false)

proc QAbstractTextDocumentLayoutmetacast*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, param1: cstring): pointer =
  fcQAbstractTextDocumentLayout_virtualbase_metacast(self.h, param1)

proc QAbstractTextDocumentLayoutmetacall*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, param1: cint, param2: cint, param3: pointer): cint =
  fcQAbstractTextDocumentLayout_virtualbase_metacall(self.h, cint(param1), param2, param3)

proc QAbstractTextDocumentLayoutresizeInlineObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void =
  fcQAbstractTextDocumentLayout_virtualbase_resizeInlineObject(self.h, item.h, posInDocument, format.h)

proc QAbstractTextDocumentLayoutpositionInlineObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void =
  fcQAbstractTextDocumentLayout_virtualbase_positionInlineObject(self.h, item.h, posInDocument, format.h)

proc QAbstractTextDocumentLayoutdrawInlineObject*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRectF, objectVal: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void =
  fcQAbstractTextDocumentLayout_virtualbase_drawInlineObject(self.h, painter.h, rect.h, objectVal.h, posInDocument, format.h)

proc QAbstractTextDocumentLayoutevent*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): bool =
  fcQAbstractTextDocumentLayout_virtualbase_event(self.h, event.h)

proc QAbstractTextDocumentLayouteventFilter*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool =
  fcQAbstractTextDocumentLayout_virtualbase_eventFilter(self.h, watched.h, event.h)

proc QAbstractTextDocumentLayouttimerEvent*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QTimerEvent): void =
  fcQAbstractTextDocumentLayout_virtualbase_timerEvent(self.h, event.h)

proc QAbstractTextDocumentLayoutchildEvent*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QChildEvent): void =
  fcQAbstractTextDocumentLayout_virtualbase_childEvent(self.h, event.h)

proc QAbstractTextDocumentLayoutcustomEvent*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): void =
  fcQAbstractTextDocumentLayout_virtualbase_customEvent(self.h, event.h)

proc QAbstractTextDocumentLayoutconnectNotify*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQAbstractTextDocumentLayout_virtualbase_connectNotify(self.h, signal.h)

proc QAbstractTextDocumentLayoutdisconnectNotify*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQAbstractTextDocumentLayout_virtualbase_disconnectNotify(self.h, signal.h)


proc fcQAbstractTextDocumentLayout_vtable_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  var virtualReturn = vtbl[].metaObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_vtable_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = (param1)
  var virtualReturn = vtbl[].metacast(self, slotval1)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = vtbl[].metacall(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_draw(self: pointer, painter: pointer, context: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext(h: context, owned: false)
  vtbl[].draw(self, slotval1, slotval2)

proc fcQAbstractTextDocumentLayout_vtable_callback_hitTest(self: pointer, point: pointer, accuracy: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qpoint_types.QPointF(h: point, owned: false)
  let slotval2 = cint(accuracy)
  var virtualReturn = vtbl[].hitTest(self, slotval1, slotval2)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_pageCount(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  var virtualReturn = vtbl[].pageCount(self)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_documentSize(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  var virtualReturn = vtbl[].documentSize(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_vtable_callback_frameBoundingRect(self: pointer, frame: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qtextobject_types.QTextFrame(h: frame, owned: false)
  var virtualReturn = vtbl[].frameBoundingRect(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_vtable_callback_blockBoundingRect(self: pointer, blockVal: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qtextobject_types.QTextBlock(h: blockVal, owned: false)
  var virtualReturn = vtbl[].blockBoundingRect(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_vtable_callback_documentChanged(self: pointer, fromVal: cint, charsRemoved: cint, charsAdded: cint): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = fromVal
  let slotval2 = charsRemoved
  let slotval3 = charsAdded
  vtbl[].documentChanged(self, slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_vtable_callback_resizeInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qtextlayout_types.QTextInlineObject(h: item, owned: true)
  let slotval2 = posInDocument
  let slotval3 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  vtbl[].resizeInlineObject(self, slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_vtable_callback_positionInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qtextlayout_types.QTextInlineObject(h: item, owned: true)
  let slotval2 = posInDocument
  let slotval3 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  vtbl[].positionInlineObject(self, slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_vtable_callback_drawInlineObject(self: pointer, painter: pointer, rect: pointer, objectVal: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qrect_types.QRectF(h: rect, owned: false)
  let slotval3 = gen_qtextlayout_types.QTextInlineObject(h: objectVal, owned: true)
  let slotval4 = posInDocument
  let slotval5 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  vtbl[].drawInlineObject(self, slotval1, slotval2, slotval3, slotval4, slotval5)

proc fcQAbstractTextDocumentLayout_vtable_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].event(self, slotval1)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].eventFilter(self, slotval1, slotval2)
  virtualReturn

proc fcQAbstractTextDocumentLayout_vtable_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  vtbl[].timerEvent(self, slotval1)

proc fcQAbstractTextDocumentLayout_vtable_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  vtbl[].childEvent(self, slotval1)

proc fcQAbstractTextDocumentLayout_vtable_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].customEvent(self, slotval1)

proc fcQAbstractTextDocumentLayout_vtable_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].connectNotify(self, slotval1)

proc fcQAbstractTextDocumentLayout_vtable_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
  let self = QAbstractTextDocumentLayout(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].disconnectNotify(self, slotval1)

type VirtualQAbstractTextDocumentLayout* {.inheritable.} = ref object of QAbstractTextDocumentLayout
  vtbl*: cQAbstractTextDocumentLayoutVTable

method metaObject*(self: VirtualQAbstractTextDocumentLayout): gen_qobjectdefs_types.QMetaObject {.base.} =
  QAbstractTextDocumentLayoutmetaObject(self[])
method metacast*(self: VirtualQAbstractTextDocumentLayout, param1: cstring): pointer {.base.} =
  QAbstractTextDocumentLayoutmetacast(self[], param1)
method metacall*(self: VirtualQAbstractTextDocumentLayout, param1: cint, param2: cint, param3: pointer): cint {.base.} =
  QAbstractTextDocumentLayoutmetacall(self[], param1, param2, param3)
method draw*(self: VirtualQAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, context: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): void {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.draw")
method hitTest*(self: VirtualQAbstractTextDocumentLayout, point: gen_qpoint_types.QPointF, accuracy: cint): cint {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.hitTest")
method pageCount*(self: VirtualQAbstractTextDocumentLayout): cint {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.pageCount")
method documentSize*(self: VirtualQAbstractTextDocumentLayout): gen_qsize_types.QSizeF {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.documentSize")
method frameBoundingRect*(self: VirtualQAbstractTextDocumentLayout, frame: gen_qtextobject_types.QTextFrame): gen_qrect_types.QRectF {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.frameBoundingRect")
method blockBoundingRect*(self: VirtualQAbstractTextDocumentLayout, blockVal: gen_qtextobject_types.QTextBlock): gen_qrect_types.QRectF {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.blockBoundingRect")
method documentChanged*(self: VirtualQAbstractTextDocumentLayout, fromVal: cint, charsRemoved: cint, charsAdded: cint): void {.base.} =
  raiseAssert("missing implementation of QAbstractTextDocumentLayout.documentChanged")
method resizeInlineObject*(self: VirtualQAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.base.} =
  QAbstractTextDocumentLayoutresizeInlineObject(self[], item, posInDocument, format)
method positionInlineObject*(self: VirtualQAbstractTextDocumentLayout, item: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.base.} =
  QAbstractTextDocumentLayoutpositionInlineObject(self[], item, posInDocument, format)
method drawInlineObject*(self: VirtualQAbstractTextDocumentLayout, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRectF, objectVal: gen_qtextlayout_types.QTextInlineObject, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void {.base.} =
  QAbstractTextDocumentLayoutdrawInlineObject(self[], painter, rect, objectVal, posInDocument, format)
method event*(self: VirtualQAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QAbstractTextDocumentLayoutevent(self[], event)
method eventFilter*(self: VirtualQAbstractTextDocumentLayout, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QAbstractTextDocumentLayouteventFilter(self[], watched, event)
method timerEvent*(self: VirtualQAbstractTextDocumentLayout, event: gen_qcoreevent_types.QTimerEvent): void {.base.} =
  QAbstractTextDocumentLayouttimerEvent(self[], event)
method childEvent*(self: VirtualQAbstractTextDocumentLayout, event: gen_qcoreevent_types.QChildEvent): void {.base.} =
  QAbstractTextDocumentLayoutchildEvent(self[], event)
method customEvent*(self: VirtualQAbstractTextDocumentLayout, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QAbstractTextDocumentLayoutcustomEvent(self[], event)
method connectNotify*(self: VirtualQAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QAbstractTextDocumentLayoutconnectNotify(self[], signal)
method disconnectNotify*(self: VirtualQAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QAbstractTextDocumentLayoutdisconnectNotify(self[], signal)

proc fcQAbstractTextDocumentLayout_method_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  var virtualReturn = inst.metaObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_method_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = (param1)
  var virtualReturn = inst.metacast(slotval1)
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = inst.metacall(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_draw(self: pointer, painter: pointer, context: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext(h: context, owned: false)
  inst.draw(slotval1, slotval2)

proc fcQAbstractTextDocumentLayout_method_callback_hitTest(self: pointer, point: pointer, accuracy: cint): cint {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPointF(h: point, owned: false)
  let slotval2 = cint(accuracy)
  var virtualReturn = inst.hitTest(slotval1, slotval2)
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_pageCount(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  var virtualReturn = inst.pageCount()
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_documentSize(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  var virtualReturn = inst.documentSize()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_method_callback_frameBoundingRect(self: pointer, frame: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qtextobject_types.QTextFrame(h: frame, owned: false)
  var virtualReturn = inst.frameBoundingRect(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_method_callback_blockBoundingRect(self: pointer, blockVal: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qtextobject_types.QTextBlock(h: blockVal, owned: false)
  var virtualReturn = inst.blockBoundingRect(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQAbstractTextDocumentLayout_method_callback_documentChanged(self: pointer, fromVal: cint, charsRemoved: cint, charsAdded: cint): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = fromVal
  let slotval2 = charsRemoved
  let slotval3 = charsAdded
  inst.documentChanged(slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_method_callback_resizeInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qtextlayout_types.QTextInlineObject(h: item, owned: true)
  let slotval2 = posInDocument
  let slotval3 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  inst.resizeInlineObject(slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_method_callback_positionInlineObject(self: pointer, item: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qtextlayout_types.QTextInlineObject(h: item, owned: true)
  let slotval2 = posInDocument
  let slotval3 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  inst.positionInlineObject(slotval1, slotval2, slotval3)

proc fcQAbstractTextDocumentLayout_method_callback_drawInlineObject(self: pointer, painter: pointer, rect: pointer, objectVal: pointer, posInDocument: cint, format: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qrect_types.QRectF(h: rect, owned: false)
  let slotval3 = gen_qtextlayout_types.QTextInlineObject(h: objectVal, owned: true)
  let slotval4 = posInDocument
  let slotval5 = gen_qtextformat_types.QTextFormat(h: format, owned: false)
  inst.drawInlineObject(slotval1, slotval2, slotval3, slotval4, slotval5)

proc fcQAbstractTextDocumentLayout_method_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.event(slotval1)
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.eventFilter(slotval1, slotval2)
  virtualReturn

proc fcQAbstractTextDocumentLayout_method_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  inst.timerEvent(slotval1)

proc fcQAbstractTextDocumentLayout_method_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  inst.childEvent(slotval1)

proc fcQAbstractTextDocumentLayout_method_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.customEvent(slotval1)

proc fcQAbstractTextDocumentLayout_method_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.connectNotify(slotval1)

proc fcQAbstractTextDocumentLayout_method_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQAbstractTextDocumentLayout](fcQAbstractTextDocumentLayout_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.disconnectNotify(slotval1)


proc formatIndex*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: cint): cint =
  fcQAbstractTextDocumentLayout_protectedbase_formatIndex(self.h, pos)

proc format*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, pos: cint): gen_qtextformat_types.QTextCharFormat =
  gen_qtextformat_types.QTextCharFormat(h: fcQAbstractTextDocumentLayout_protectedbase_format(self.h, pos), owned: true)

proc sender*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAbstractTextDocumentLayout_protectedbase_sender(self.h), owned: false)

proc senderSignalIndex*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): cint =
  fcQAbstractTextDocumentLayout_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, signal: cstring): cint =
  fcQAbstractTextDocumentLayout_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQAbstractTextDocumentLayout_protectedbase_isSignalConnected(self.h, signal.h)

proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout,
    doc: gen_qtextdocument_types.QTextDocument,
    vtbl: ref QAbstractTextDocumentLayoutVTable = nil): gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout =
  let vtbl = if vtbl == nil: new QAbstractTextDocumentLayoutVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QAbstractTextDocumentLayoutVTable](fcQAbstractTextDocumentLayout_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQAbstractTextDocumentLayout_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQAbstractTextDocumentLayout_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQAbstractTextDocumentLayout_vtable_callback_metacall
  if not isNil(vtbl[].draw):
    vtbl[].vtbl.draw = fcQAbstractTextDocumentLayout_vtable_callback_draw
  if not isNil(vtbl[].hitTest):
    vtbl[].vtbl.hitTest = fcQAbstractTextDocumentLayout_vtable_callback_hitTest
  if not isNil(vtbl[].pageCount):
    vtbl[].vtbl.pageCount = fcQAbstractTextDocumentLayout_vtable_callback_pageCount
  if not isNil(vtbl[].documentSize):
    vtbl[].vtbl.documentSize = fcQAbstractTextDocumentLayout_vtable_callback_documentSize
  if not isNil(vtbl[].frameBoundingRect):
    vtbl[].vtbl.frameBoundingRect = fcQAbstractTextDocumentLayout_vtable_callback_frameBoundingRect
  if not isNil(vtbl[].blockBoundingRect):
    vtbl[].vtbl.blockBoundingRect = fcQAbstractTextDocumentLayout_vtable_callback_blockBoundingRect
  if not isNil(vtbl[].documentChanged):
    vtbl[].vtbl.documentChanged = fcQAbstractTextDocumentLayout_vtable_callback_documentChanged
  if not isNil(vtbl[].resizeInlineObject):
    vtbl[].vtbl.resizeInlineObject = fcQAbstractTextDocumentLayout_vtable_callback_resizeInlineObject
  if not isNil(vtbl[].positionInlineObject):
    vtbl[].vtbl.positionInlineObject = fcQAbstractTextDocumentLayout_vtable_callback_positionInlineObject
  if not isNil(vtbl[].drawInlineObject):
    vtbl[].vtbl.drawInlineObject = fcQAbstractTextDocumentLayout_vtable_callback_drawInlineObject
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQAbstractTextDocumentLayout_vtable_callback_event
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQAbstractTextDocumentLayout_vtable_callback_eventFilter
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQAbstractTextDocumentLayout_vtable_callback_timerEvent
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQAbstractTextDocumentLayout_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQAbstractTextDocumentLayout_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQAbstractTextDocumentLayout_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQAbstractTextDocumentLayout_vtable_callback_disconnectNotify
  let tmp = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout(h: fcQAbstractTextDocumentLayout_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), doc.h), owned: true)
  fcQAbstractTextDocumentLayout_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQAbstractTextDocumentLayout_mvtbl = cQAbstractTextDocumentLayoutVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQAbstractTextDocumentLayout()[])](self.fcQAbstractTextDocumentLayout_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  metaObject: fcQAbstractTextDocumentLayout_method_callback_metaObject,
  metacast: fcQAbstractTextDocumentLayout_method_callback_metacast,
  metacall: fcQAbstractTextDocumentLayout_method_callback_metacall,
  draw: fcQAbstractTextDocumentLayout_method_callback_draw,
  hitTest: fcQAbstractTextDocumentLayout_method_callback_hitTest,
  pageCount: fcQAbstractTextDocumentLayout_method_callback_pageCount,
  documentSize: fcQAbstractTextDocumentLayout_method_callback_documentSize,
  frameBoundingRect: fcQAbstractTextDocumentLayout_method_callback_frameBoundingRect,
  blockBoundingRect: fcQAbstractTextDocumentLayout_method_callback_blockBoundingRect,
  documentChanged: fcQAbstractTextDocumentLayout_method_callback_documentChanged,
  resizeInlineObject: fcQAbstractTextDocumentLayout_method_callback_resizeInlineObject,
  positionInlineObject: fcQAbstractTextDocumentLayout_method_callback_positionInlineObject,
  drawInlineObject: fcQAbstractTextDocumentLayout_method_callback_drawInlineObject,
  event: fcQAbstractTextDocumentLayout_method_callback_event,
  eventFilter: fcQAbstractTextDocumentLayout_method_callback_eventFilter,
  timerEvent: fcQAbstractTextDocumentLayout_method_callback_timerEvent,
  childEvent: fcQAbstractTextDocumentLayout_method_callback_childEvent,
  customEvent: fcQAbstractTextDocumentLayout_method_callback_customEvent,
  connectNotify: fcQAbstractTextDocumentLayout_method_callback_connectNotify,
  disconnectNotify: fcQAbstractTextDocumentLayout_method_callback_disconnectNotify,
)
proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout,
    doc: gen_qtextdocument_types.QTextDocument,
    inst: VirtualQAbstractTextDocumentLayout) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQAbstractTextDocumentLayout_new(addr(cQAbstractTextDocumentLayout_mvtbl), csize_t(sizeof(pointer)), doc.h)
  fcQAbstractTextDocumentLayout_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc staticMetaObject*(_: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayout): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAbstractTextDocumentLayout_staticMetaObject())
proc intrinsicSize*(self: gen_qabstracttextdocumentlayout_types.QTextObjectInterface, doc: gen_qtextdocument_types.QTextDocument, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): gen_qsize_types.QSizeF =
  gen_qsize_types.QSizeF(h: fcQTextObjectInterface_intrinsicSize(self.h, doc.h, posInDocument, format.h), owned: true)

proc drawObject*(self: gen_qabstracttextdocumentlayout_types.QTextObjectInterface, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRectF, doc: gen_qtextdocument_types.QTextDocument, posInDocument: cint, format: gen_qtextformat_types.QTextFormat): void =
  fcQTextObjectInterface_drawObject(self.h, painter.h, rect.h, doc.h, posInDocument, format.h)

proc operatorAssign*(self: gen_qabstracttextdocumentlayout_types.QTextObjectInterface, fromVal: gen_qabstracttextdocumentlayout_types.QTextObjectInterface): void =
  fcQTextObjectInterface_operatorAssign(self.h, fromVal.h)

proc cursor*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection): gen_qtextcursor_types.QTextCursor =
  gen_qtextcursor_types.QTextCursor(h: fcQAbstractTextDocumentLayoutSelection_cursor(self.h), owned: true)

proc setCursor*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection, cursor: gen_qtextcursor_types.QTextCursor): void =
  fcQAbstractTextDocumentLayoutSelection_setCursor(self.h, cursor.h)

proc format*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection): gen_qtextformat_types.QTextCharFormat =
  gen_qtextformat_types.QTextCharFormat(h: fcQAbstractTextDocumentLayoutSelection_format(self.h), owned: true)

proc setFormat*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection, format: gen_qtextformat_types.QTextCharFormat): void =
  fcQAbstractTextDocumentLayoutSelection_setFormat(self.h, format.h)

proc operatorAssign*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection, fromVal: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection): void =
  fcQAbstractTextDocumentLayoutSelection_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection,
    fromVal: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection): gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection =
  let tmp = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection(h: fcQAbstractTextDocumentLayoutSelection_new(fromVal.h), owned: true)
  tmp
proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection): gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection =
  let tmp = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection(h: fcQAbstractTextDocumentLayoutSelection_new2(), owned: true)
  tmp
proc cursorPosition*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): cint =
  fcQAbstractTextDocumentLayoutPaintContext_cursorPosition(self.h)

proc setCursorPosition*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext, cursorPosition: cint): void =
  fcQAbstractTextDocumentLayoutPaintContext_setCursorPosition(self.h, cursorPosition)

proc palette*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): gen_qpalette_types.QPalette =
  gen_qpalette_types.QPalette(h: fcQAbstractTextDocumentLayoutPaintContext_palette(self.h), owned: true)

proc setPalette*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext, palette: gen_qpalette_types.QPalette): void =
  fcQAbstractTextDocumentLayoutPaintContext_setPalette(self.h, palette.h)

proc clip*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): gen_qrect_types.QRectF =
  gen_qrect_types.QRectF(h: fcQAbstractTextDocumentLayoutPaintContext_clip(self.h), owned: true)

proc setClip*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext, clip: gen_qrect_types.QRectF): void =
  fcQAbstractTextDocumentLayoutPaintContext_setClip(self.h, clip.h)

proc selections*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): seq[gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection] =
  var vselections_ma = fcQAbstractTextDocumentLayoutPaintContext_selections(self.h)
  var vselectionsx_ret = newSeq[gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection](int(vselections_ma.len))
  let vselections_outCast = cast[ptr UncheckedArray[pointer]](vselections_ma.data)
  for i in 0 ..< vselections_ma.len:
    vselectionsx_ret[i] = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection(h: vselections_outCast[i], owned: true)
  c_free(vselections_ma.data)
  vselectionsx_ret

proc setSelections*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext, selections: openArray[gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutSelection]): void =
  var selections_CArray = newSeq[pointer](len(selections))
  for i in 0..<len(selections):
    selections_CArray[i] = selections[i].h

  fcQAbstractTextDocumentLayoutPaintContext_setSelections(self.h, struct_seaqt_array(len: csize_t(len(selections)), data: if len(selections) == 0: nil else: addr(selections_CArray[0])))

proc operatorAssign*(self: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext, fromVal: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): void =
  fcQAbstractTextDocumentLayoutPaintContext_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext =
  let tmp = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext(h: fcQAbstractTextDocumentLayoutPaintContext_new(), owned: true)
  tmp
proc create*(T: type gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext,
    fromVal: gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext): gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext =
  let tmp = gen_qabstracttextdocumentlayout_types.QAbstractTextDocumentLayoutPaintContext(h: fcQAbstractTextDocumentLayoutPaintContext_new2(fromVal.h), owned: true)
  tmp
