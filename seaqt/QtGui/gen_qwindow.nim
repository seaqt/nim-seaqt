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


{.compile("gen_qwindow.cpp", QtGuiCFlags).}


type QWindowVisibilityEnum* = distinct cint
template Hidden*(_: type QWindowVisibilityEnum): untyped = 0
template AutomaticVisibility*(_: type QWindowVisibilityEnum): untyped = 1
template Windowed*(_: type QWindowVisibilityEnum): untyped = 2
template Minimized*(_: type QWindowVisibilityEnum): untyped = 3
template Maximized*(_: type QWindowVisibilityEnum): untyped = 4
template FullScreen*(_: type QWindowVisibilityEnum): untyped = 5


type QWindowAncestorModeEnum* = distinct cint
template ExcludeTransients*(_: type QWindowAncestorModeEnum): untyped = 0
template IncludeTransients*(_: type QWindowAncestorModeEnum): untyped = 1


import ./gen_qwindow_types
export gen_qwindow_types

import
  ../QtCore/gen_qcoreevent_types,
  ../QtCore/gen_qmargins_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ./gen_qaccessible_types,
  ./gen_qcursor_types,
  ./gen_qevent_types,
  ./gen_qicon_types,
  ./gen_qregion_types,
  ./gen_qscreen_types,
  ./gen_qsurfaceformat_types
export
  gen_qcoreevent_types,
  gen_qmargins_types,
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qaccessible_types,
  gen_qcursor_types,
  gen_qevent_types,
  gen_qicon_types,
  gen_qregion_types,
  gen_qscreen_types,
  gen_qsurfaceformat_types

type cQWindow*{.exportc: "QWindow", incompleteStruct.} = object

proc fcQWindow_metaObject(self: pointer): pointer {.importc: "QWindow_metaObject".}
proc fcQWindow_metacast(self: pointer, param1: cstring): pointer {.importc: "QWindow_metacast".}
proc fcQWindow_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWindow_metacall".}
proc fcQWindow_trS(s: cstring): struct_seaqt_string {.importc: "QWindow_tr_s".}
proc fcQWindow_setSurfaceType(self: pointer, surfaceType: cint): void {.importc: "QWindow_setSurfaceType".}
proc fcQWindow_surfaceType(self: pointer): cint {.importc: "QWindow_surfaceType".}
proc fcQWindow_isVisible(self: pointer): bool {.importc: "QWindow_isVisible".}
proc fcQWindow_visibility(self: pointer): cint {.importc: "QWindow_visibility".}
proc fcQWindow_setVisibility(self: pointer, v: cint): void {.importc: "QWindow_setVisibility".}
proc fcQWindow_createX(self: pointer): void {.importc: "QWindow_create".}
proc fcQWindow_winId(self: pointer): uint {.importc: "QWindow_winId".}
proc fcQWindow_parent(self: pointer): pointer {.importc: "QWindow_parent".}
proc fcQWindow_setParent(self: pointer, parent: pointer): void {.importc: "QWindow_setParent".}
proc fcQWindow_isTopLevel(self: pointer): bool {.importc: "QWindow_isTopLevel".}
proc fcQWindow_isModal(self: pointer): bool {.importc: "QWindow_isModal".}
proc fcQWindow_modality(self: pointer): cint {.importc: "QWindow_modality".}
proc fcQWindow_setModality(self: pointer, modality: cint): void {.importc: "QWindow_setModality".}
proc fcQWindow_setFormat(self: pointer, format: pointer): void {.importc: "QWindow_setFormat".}
proc fcQWindow_format(self: pointer): pointer {.importc: "QWindow_format".}
proc fcQWindow_requestedFormat(self: pointer): pointer {.importc: "QWindow_requestedFormat".}
proc fcQWindow_setFlags(self: pointer, flags: cint): void {.importc: "QWindow_setFlags".}
proc fcQWindow_flags(self: pointer): cint {.importc: "QWindow_flags".}
proc fcQWindow_setFlag_Qt_WindowType(self: pointer, param1: cint): void {.importc: "QWindow_setFlag_Qt_WindowType".}
proc fcQWindow_typeX(self: pointer): cint {.importc: "QWindow_type".}
proc fcQWindow_title(self: pointer): struct_seaqt_string {.importc: "QWindow_title".}
proc fcQWindow_setOpacity(self: pointer, level: float64): void {.importc: "QWindow_setOpacity".}
proc fcQWindow_opacity(self: pointer): float64 {.importc: "QWindow_opacity".}
proc fcQWindow_setMask(self: pointer, region: pointer): void {.importc: "QWindow_setMask".}
proc fcQWindow_mask(self: pointer): pointer {.importc: "QWindow_mask".}
proc fcQWindow_isActive(self: pointer): bool {.importc: "QWindow_isActive".}
proc fcQWindow_reportContentOrientationChange(self: pointer, orientation: cint): void {.importc: "QWindow_reportContentOrientationChange".}
proc fcQWindow_contentOrientation(self: pointer): cint {.importc: "QWindow_contentOrientation".}
proc fcQWindow_devicePixelRatio(self: pointer): float64 {.importc: "QWindow_devicePixelRatio".}
proc fcQWindow_windowState(self: pointer): cint {.importc: "QWindow_windowState".}
proc fcQWindow_windowStates(self: pointer): cint {.importc: "QWindow_windowStates".}
proc fcQWindow_setWindowState(self: pointer, state: cint): void {.importc: "QWindow_setWindowState".}
proc fcQWindow_setWindowStates(self: pointer, states: cint): void {.importc: "QWindow_setWindowStates".}
proc fcQWindow_setTransientParent(self: pointer, parent: pointer): void {.importc: "QWindow_setTransientParent".}
proc fcQWindow_transientParent(self: pointer): pointer {.importc: "QWindow_transientParent".}
proc fcQWindow_isAncestorOfChild(self: pointer, child: pointer): bool {.importc: "QWindow_isAncestorOf_child".}
proc fcQWindow_isExposed(self: pointer): bool {.importc: "QWindow_isExposed".}
proc fcQWindow_minimumWidth(self: pointer): cint {.importc: "QWindow_minimumWidth".}
proc fcQWindow_minimumHeight(self: pointer): cint {.importc: "QWindow_minimumHeight".}
proc fcQWindow_maximumWidth(self: pointer): cint {.importc: "QWindow_maximumWidth".}
proc fcQWindow_maximumHeight(self: pointer): cint {.importc: "QWindow_maximumHeight".}
proc fcQWindow_minimumSize(self: pointer): pointer {.importc: "QWindow_minimumSize".}
proc fcQWindow_maximumSize(self: pointer): pointer {.importc: "QWindow_maximumSize".}
proc fcQWindow_baseSize(self: pointer): pointer {.importc: "QWindow_baseSize".}
proc fcQWindow_sizeIncrement(self: pointer): pointer {.importc: "QWindow_sizeIncrement".}
proc fcQWindow_setMinimumSize(self: pointer, size: pointer): void {.importc: "QWindow_setMinimumSize".}
proc fcQWindow_setMaximumSize(self: pointer, size: pointer): void {.importc: "QWindow_setMaximumSize".}
proc fcQWindow_setBaseSize(self: pointer, size: pointer): void {.importc: "QWindow_setBaseSize".}
proc fcQWindow_setSizeIncrement(self: pointer, size: pointer): void {.importc: "QWindow_setSizeIncrement".}
proc fcQWindow_geometry(self: pointer): pointer {.importc: "QWindow_geometry".}
proc fcQWindow_frameMargins(self: pointer): pointer {.importc: "QWindow_frameMargins".}
proc fcQWindow_frameGeometry(self: pointer): pointer {.importc: "QWindow_frameGeometry".}
proc fcQWindow_framePosition(self: pointer): pointer {.importc: "QWindow_framePosition".}
proc fcQWindow_setFramePositionPoint(self: pointer, point: pointer): void {.importc: "QWindow_setFramePosition_point".}
proc fcQWindow_setFramePositionXY(self: pointer, x: cint, y: cint): void {.importc: "QWindow_setFramePosition_x_y".}
proc fcQWindow_safeAreaMargins(self: pointer): pointer {.importc: "QWindow_safeAreaMargins".}
proc fcQWindow_width(self: pointer): cint {.importc: "QWindow_width".}
proc fcQWindow_height(self: pointer): cint {.importc: "QWindow_height".}
proc fcQWindow_x(self: pointer): cint {.importc: "QWindow_x".}
proc fcQWindow_y(self: pointer): cint {.importc: "QWindow_y".}
proc fcQWindow_size(self: pointer): pointer {.importc: "QWindow_size".}
proc fcQWindow_position(self: pointer): pointer {.importc: "QWindow_position".}
proc fcQWindow_setPositionPt(self: pointer, pt: pointer): void {.importc: "QWindow_setPosition_pt".}
proc fcQWindow_setPositionPosxPosy(self: pointer, posx: cint, posy: cint): void {.importc: "QWindow_setPosition_posx_posy".}
proc fcQWindow_resizeNewSize(self: pointer, newSize: pointer): void {.importc: "QWindow_resize_newSize".}
proc fcQWindow_resizeWH(self: pointer, w: cint, h: cint): void {.importc: "QWindow_resize_w_h".}
proc fcQWindow_setFilePath(self: pointer, filePath: struct_seaqt_string): void {.importc: "QWindow_setFilePath".}
proc fcQWindow_filePath(self: pointer): struct_seaqt_string {.importc: "QWindow_filePath".}
proc fcQWindow_setIcon(self: pointer, icon: pointer): void {.importc: "QWindow_setIcon".}
proc fcQWindow_icon(self: pointer): pointer {.importc: "QWindow_icon".}
proc fcQWindow_destroy(self: pointer): void {.importc: "QWindow_destroy".}
proc fcQWindow_setKeyboardGrabEnabled(self: pointer, grab: bool): bool {.importc: "QWindow_setKeyboardGrabEnabled".}
proc fcQWindow_setMouseGrabEnabled(self: pointer, grab: bool): bool {.importc: "QWindow_setMouseGrabEnabled".}
proc fcQWindow_screen(self: pointer): pointer {.importc: "QWindow_screen".}
proc fcQWindow_setScreen(self: pointer, screen: pointer): void {.importc: "QWindow_setScreen".}
proc fcQWindow_accessibleRoot(self: pointer): pointer {.importc: "QWindow_accessibleRoot".}
proc fcQWindow_focusObject(self: pointer): pointer {.importc: "QWindow_focusObject".}
proc fcQWindow_mapToGlobal_QPointF(self: pointer, pos: pointer): pointer {.importc: "QWindow_mapToGlobal_QPointF".}
proc fcQWindow_mapFromGlobal_QPointF(self: pointer, pos: pointer): pointer {.importc: "QWindow_mapFromGlobal_QPointF".}
proc fcQWindow_mapToGlobal_QPoint(self: pointer, pos: pointer): pointer {.importc: "QWindow_mapToGlobal_QPoint".}
proc fcQWindow_mapFromGlobal_QPoint(self: pointer, pos: pointer): pointer {.importc: "QWindow_mapFromGlobal_QPoint".}
proc fcQWindow_cursor(self: pointer): pointer {.importc: "QWindow_cursor".}
proc fcQWindow_setCursor(self: pointer, cursor: pointer): void {.importc: "QWindow_setCursor".}
proc fcQWindow_unsetCursor(self: pointer): void {.importc: "QWindow_unsetCursor".}
proc fcQWindow_fromWinId(id: uint): pointer {.importc: "QWindow_fromWinId".}
proc fcQWindow_requestActivate(self: pointer): void {.importc: "QWindow_requestActivate".}
proc fcQWindow_setVisible(self: pointer, visible: bool): void {.importc: "QWindow_setVisible".}
proc fcQWindow_show(self: pointer): void {.importc: "QWindow_show".}
proc fcQWindow_hide(self: pointer): void {.importc: "QWindow_hide".}
proc fcQWindow_showMinimized(self: pointer): void {.importc: "QWindow_showMinimized".}
proc fcQWindow_showMaximized(self: pointer): void {.importc: "QWindow_showMaximized".}
proc fcQWindow_showFullScreen(self: pointer): void {.importc: "QWindow_showFullScreen".}
proc fcQWindow_showNormal(self: pointer): void {.importc: "QWindow_showNormal".}
proc fcQWindow_close(self: pointer): bool {.importc: "QWindow_close".}
proc fcQWindow_raiseX(self: pointer): void {.importc: "QWindow_raise".}
proc fcQWindow_lower(self: pointer): void {.importc: "QWindow_lower".}
proc fcQWindow_startSystemResize(self: pointer, edges: cint): bool {.importc: "QWindow_startSystemResize".}
proc fcQWindow_startSystemMove(self: pointer): bool {.importc: "QWindow_startSystemMove".}
proc fcQWindow_setTitle(self: pointer, title: struct_seaqt_string): void {.importc: "QWindow_setTitle".}
proc fcQWindow_setX(self: pointer, arg: cint): void {.importc: "QWindow_setX".}
proc fcQWindow_setY(self: pointer, arg: cint): void {.importc: "QWindow_setY".}
proc fcQWindow_setWidth(self: pointer, arg: cint): void {.importc: "QWindow_setWidth".}
proc fcQWindow_setHeight(self: pointer, arg: cint): void {.importc: "QWindow_setHeight".}
proc fcQWindow_setGeometryPosxPosyWH(self: pointer, posx: cint, posy: cint, w: cint, h: cint): void {.importc: "QWindow_setGeometry_posx_posy_w_h".}
proc fcQWindow_setGeometryRect(self: pointer, rect: pointer): void {.importc: "QWindow_setGeometry_rect".}
proc fcQWindow_setMinimumWidth(self: pointer, w: cint): void {.importc: "QWindow_setMinimumWidth".}
proc fcQWindow_setMinimumHeight(self: pointer, h: cint): void {.importc: "QWindow_setMinimumHeight".}
proc fcQWindow_setMaximumWidth(self: pointer, w: cint): void {.importc: "QWindow_setMaximumWidth".}
proc fcQWindow_setMaximumHeight(self: pointer, h: cint): void {.importc: "QWindow_setMaximumHeight".}
proc fcQWindow_alert(self: pointer, msec: cint): void {.importc: "QWindow_alert".}
proc fcQWindow_requestUpdate(self: pointer): void {.importc: "QWindow_requestUpdate".}
proc fcQWindow_screenChanged(self: pointer, screen: pointer): void {.importc: "QWindow_screenChanged".}
proc fcQWindow_connect_screenChanged(self: pointer, slot: int, callback: proc (slot: int, screen: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_screenChanged".}
proc fcQWindow_modalityChanged(self: pointer, modality: cint): void {.importc: "QWindow_modalityChanged".}
proc fcQWindow_connect_modalityChanged(self: pointer, slot: int, callback: proc (slot: int, modality: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_modalityChanged".}
proc fcQWindow_flagsChanged(self: pointer, flags: cint): void {.importc: "QWindow_flagsChanged".}
proc fcQWindow_connect_flagsChanged(self: pointer, slot: int, callback: proc (slot: int, flags: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_flagsChanged".}
proc fcQWindow_windowStateChanged(self: pointer, windowState: cint): void {.importc: "QWindow_windowStateChanged".}
proc fcQWindow_connect_windowStateChanged(self: pointer, slot: int, callback: proc (slot: int, windowState: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_windowStateChanged".}
proc fcQWindow_windowTitleChanged(self: pointer, title: struct_seaqt_string): void {.importc: "QWindow_windowTitleChanged".}
proc fcQWindow_connect_windowTitleChanged(self: pointer, slot: int, callback: proc (slot: int, title: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_windowTitleChanged".}
proc fcQWindow_xChanged(self: pointer, arg: cint): void {.importc: "QWindow_xChanged".}
proc fcQWindow_connect_xChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_xChanged".}
proc fcQWindow_yChanged(self: pointer, arg: cint): void {.importc: "QWindow_yChanged".}
proc fcQWindow_connect_yChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_yChanged".}
proc fcQWindow_widthChanged(self: pointer, arg: cint): void {.importc: "QWindow_widthChanged".}
proc fcQWindow_connect_widthChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_widthChanged".}
proc fcQWindow_heightChanged(self: pointer, arg: cint): void {.importc: "QWindow_heightChanged".}
proc fcQWindow_connect_heightChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_heightChanged".}
proc fcQWindow_minimumWidthChanged(self: pointer, arg: cint): void {.importc: "QWindow_minimumWidthChanged".}
proc fcQWindow_connect_minimumWidthChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_minimumWidthChanged".}
proc fcQWindow_minimumHeightChanged(self: pointer, arg: cint): void {.importc: "QWindow_minimumHeightChanged".}
proc fcQWindow_connect_minimumHeightChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_minimumHeightChanged".}
proc fcQWindow_maximumWidthChanged(self: pointer, arg: cint): void {.importc: "QWindow_maximumWidthChanged".}
proc fcQWindow_connect_maximumWidthChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_maximumWidthChanged".}
proc fcQWindow_maximumHeightChanged(self: pointer, arg: cint): void {.importc: "QWindow_maximumHeightChanged".}
proc fcQWindow_connect_maximumHeightChanged(self: pointer, slot: int, callback: proc (slot: int, arg: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_maximumHeightChanged".}
proc fcQWindow_safeAreaMarginsChanged(self: pointer, arg: pointer): void {.importc: "QWindow_safeAreaMarginsChanged".}
proc fcQWindow_connect_safeAreaMarginsChanged(self: pointer, slot: int, callback: proc (slot: int, arg: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_safeAreaMarginsChanged".}
proc fcQWindow_visibleChanged(self: pointer, arg: bool): void {.importc: "QWindow_visibleChanged".}
proc fcQWindow_connect_visibleChanged(self: pointer, slot: int, callback: proc (slot: int, arg: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_visibleChanged".}
proc fcQWindow_visibilityChanged(self: pointer, visibility: cint): void {.importc: "QWindow_visibilityChanged".}
proc fcQWindow_connect_visibilityChanged(self: pointer, slot: int, callback: proc (slot: int, visibility: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_visibilityChanged".}
proc fcQWindow_activeChanged(self: pointer): void {.importc: "QWindow_activeChanged".}
proc fcQWindow_connect_activeChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_activeChanged".}
proc fcQWindow_contentOrientationChanged(self: pointer, orientation: cint): void {.importc: "QWindow_contentOrientationChanged".}
proc fcQWindow_connect_contentOrientationChanged(self: pointer, slot: int, callback: proc (slot: int, orientation: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_contentOrientationChanged".}
proc fcQWindow_focusObjectChanged(self: pointer, objectVal: pointer): void {.importc: "QWindow_focusObjectChanged".}
proc fcQWindow_connect_focusObjectChanged(self: pointer, slot: int, callback: proc (slot: int, objectVal: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_focusObjectChanged".}
proc fcQWindow_opacityChanged(self: pointer, opacity: float64): void {.importc: "QWindow_opacityChanged".}
proc fcQWindow_connect_opacityChanged(self: pointer, slot: int, callback: proc (slot: int, opacity: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_opacityChanged".}
proc fcQWindow_transientParentChanged(self: pointer, transientParent: pointer): void {.importc: "QWindow_transientParentChanged".}
proc fcQWindow_connect_transientParentChanged(self: pointer, slot: int, callback: proc (slot: int, transientParent: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWindow_connect_transientParentChanged".}
proc fcQWindow_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWindow_tr_s_c".}
proc fcQWindow_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWindow_tr_s_c_n".}
proc fcQWindow_parentMode(self: pointer, mode: cint): pointer {.importc: "QWindow_parent_mode".}
proc fcQWindow_setFlag_Qt_WindowTypeBool(self: pointer, param1: cint, on: bool): void {.importc: "QWindow_setFlag_Qt_WindowType_bool".}
proc fcQWindow_isAncestorOfChildMode(self: pointer, child: pointer, mode: cint): bool {.importc: "QWindow_isAncestorOf_child_mode".}
proc fcQWindow_vdata(self: pointer): ptr pointer {.importc: "QWindow_vdata".}
proc fvdata_cQWindow(self: pointer): pointer {.importc: "vdata_QWindow".}

type cQWindowVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  metaObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  metacast*: proc(self: pointer, param1: cstring): pointer {.cdecl, raises: [], gcsafe.}
  metacall*: proc(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl, raises: [], gcsafe.}
  surfaceType*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  format*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  size*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  accessibleRoot*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  focusObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  exposeEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  resizeEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  paintEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  moveEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  focusInEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  focusOutEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  showEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  hideEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  closeEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  event*: proc(self: pointer, param1: pointer): bool {.cdecl, raises: [], gcsafe.}
  keyPressEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  keyReleaseEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  mousePressEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseReleaseEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseDoubleClickEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseMoveEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  wheelEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  touchEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  tabletEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  nativeEvent*: proc(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl, raises: [], gcsafe.}
  eventFilter*: proc(self: pointer, watched: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  timerEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  childEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  customEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  connectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
  disconnectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQWindow_virtualbase_metaObject(self: pointer): pointer {.importc: "QWindow_virtualbase_metaObject".}
proc fcQWindow_virtualbase_metacast(self: pointer, param1: cstring): pointer {.importc: "QWindow_virtualbase_metacast".}
proc fcQWindow_virtualbase_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWindow_virtualbase_metacall".}
proc fcQWindow_virtualbase_surfaceType(self: pointer): cint {.importc: "QWindow_virtualbase_surfaceType".}
proc fcQWindow_virtualbase_format(self: pointer): pointer {.importc: "QWindow_virtualbase_format".}
proc fcQWindow_virtualbase_size(self: pointer): pointer {.importc: "QWindow_virtualbase_size".}
proc fcQWindow_virtualbase_accessibleRoot(self: pointer): pointer {.importc: "QWindow_virtualbase_accessibleRoot".}
proc fcQWindow_virtualbase_focusObject(self: pointer): pointer {.importc: "QWindow_virtualbase_focusObject".}
proc fcQWindow_virtualbase_exposeEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_exposeEvent".}
proc fcQWindow_virtualbase_resizeEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_resizeEvent".}
proc fcQWindow_virtualbase_paintEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_paintEvent".}
proc fcQWindow_virtualbase_moveEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_moveEvent".}
proc fcQWindow_virtualbase_focusInEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_focusInEvent".}
proc fcQWindow_virtualbase_focusOutEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_focusOutEvent".}
proc fcQWindow_virtualbase_showEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_showEvent".}
proc fcQWindow_virtualbase_hideEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_hideEvent".}
proc fcQWindow_virtualbase_closeEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_closeEvent".}
proc fcQWindow_virtualbase_event(self: pointer, param1: pointer): bool {.importc: "QWindow_virtualbase_event".}
proc fcQWindow_virtualbase_keyPressEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_keyPressEvent".}
proc fcQWindow_virtualbase_keyReleaseEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_keyReleaseEvent".}
proc fcQWindow_virtualbase_mousePressEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_mousePressEvent".}
proc fcQWindow_virtualbase_mouseReleaseEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_mouseReleaseEvent".}
proc fcQWindow_virtualbase_mouseDoubleClickEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_mouseDoubleClickEvent".}
proc fcQWindow_virtualbase_mouseMoveEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_mouseMoveEvent".}
proc fcQWindow_virtualbase_wheelEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_wheelEvent".}
proc fcQWindow_virtualbase_touchEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_touchEvent".}
proc fcQWindow_virtualbase_tabletEvent(self: pointer, param1: pointer): void {.importc: "QWindow_virtualbase_tabletEvent".}
proc fcQWindow_virtualbase_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.importc: "QWindow_virtualbase_nativeEvent".}
proc fcQWindow_virtualbase_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.importc: "QWindow_virtualbase_eventFilter".}
proc fcQWindow_virtualbase_timerEvent(self: pointer, event: pointer): void {.importc: "QWindow_virtualbase_timerEvent".}
proc fcQWindow_virtualbase_childEvent(self: pointer, event: pointer): void {.importc: "QWindow_virtualbase_childEvent".}
proc fcQWindow_virtualbase_customEvent(self: pointer, event: pointer): void {.importc: "QWindow_virtualbase_customEvent".}
proc fcQWindow_virtualbase_connectNotify(self: pointer, signal: pointer): void {.importc: "QWindow_virtualbase_connectNotify".}
proc fcQWindow_virtualbase_disconnectNotify(self: pointer, signal: pointer): void {.importc: "QWindow_virtualbase_disconnectNotify".}
proc fcQWindow_protectedbase_resolveInterface(self: pointer, name: cstring, revision: cint): pointer {.importc: "QWindow_protectedbase_resolveInterface".}
proc fcQWindow_protectedbase_sender(self: pointer): pointer {.importc: "QWindow_protectedbase_sender".}
proc fcQWindow_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWindow_protectedbase_senderSignalIndex".}
proc fcQWindow_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWindow_protectedbase_receivers".}
proc fcQWindow_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWindow_protectedbase_isSignalConnected".}
proc fcQWindow_new(vtbl: pointer, vdata: csize_t): ptr cQWindow {.importc: "QWindow_new".}
proc fcQWindow_new2(vtbl: pointer, vdata: csize_t, parent: pointer): ptr cQWindow {.importc: "QWindow_new_parent".}
proc fcQWindow_new3(vtbl: pointer, vdata: csize_t, screen: pointer): ptr cQWindow {.importc: "QWindow_new_screen".}
proc fcQWindow_staticMetaObject(): pointer {.importc: "QWindow_staticMetaObject".}

proc metaObject*(self: gen_qwindow_types.QWindow): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWindow_metaObject(self.h), owned: false)

proc metacast*(self: gen_qwindow_types.QWindow, param1: cstring): pointer =
  fcQWindow_metacast(self.h, param1)

proc metacall*(self: gen_qwindow_types.QWindow, param1: cint, param2: cint, param3: pointer): cint =
  fcQWindow_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwindow_types.QWindow, s: cstring): string =
  let v_ms = fcQWindow_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setSurfaceType*(self: gen_qwindow_types.QWindow, surfaceType: cint): void =
  fcQWindow_setSurfaceType(self.h, cint(surfaceType))

proc surfaceType*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_surfaceType(self.h))

proc isVisible*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_isVisible(self.h)

proc visibility*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_visibility(self.h))

proc setVisibility*(self: gen_qwindow_types.QWindow, v: cint): void =
  fcQWindow_setVisibility(self.h, cint(v))

proc createX*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_createX(self.h)

proc winId*(self: gen_qwindow_types.QWindow): uint =
  fcQWindow_winId(self.h)

proc parent*(self: gen_qwindow_types.QWindow): gen_qwindow_types.QWindow =
  gen_qwindow_types.QWindow(h: fcQWindow_parent(self.h), owned: false)

proc setParent*(self: gen_qwindow_types.QWindow, parent: gen_qwindow_types.QWindow): void =
  fcQWindow_setParent(self.h, parent.h)

proc isTopLevel*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_isTopLevel(self.h)

proc isModal*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_isModal(self.h)

proc modality*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_modality(self.h))

proc setModality*(self: gen_qwindow_types.QWindow, modality: cint): void =
  fcQWindow_setModality(self.h, cint(modality))

proc setFormat*(self: gen_qwindow_types.QWindow, format: gen_qsurfaceformat_types.QSurfaceFormat): void =
  fcQWindow_setFormat(self.h, format.h)

proc format*(self: gen_qwindow_types.QWindow): gen_qsurfaceformat_types.QSurfaceFormat =
  gen_qsurfaceformat_types.QSurfaceFormat(h: fcQWindow_format(self.h), owned: true)

proc requestedFormat*(self: gen_qwindow_types.QWindow): gen_qsurfaceformat_types.QSurfaceFormat =
  gen_qsurfaceformat_types.QSurfaceFormat(h: fcQWindow_requestedFormat(self.h), owned: true)

proc setFlags*(self: gen_qwindow_types.QWindow, flags: cint): void =
  fcQWindow_setFlags(self.h, cint(flags))

proc flags*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_flags(self.h))

proc setFlag*(self: gen_qwindow_types.QWindow, param1: cint): void =
  fcQWindow_setFlag_Qt_WindowType(self.h, cint(param1))

proc typeX*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_typeX(self.h))

proc title*(self: gen_qwindow_types.QWindow): string =
  let v_ms = fcQWindow_title(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setOpacity*(self: gen_qwindow_types.QWindow, level: float64): void =
  fcQWindow_setOpacity(self.h, level)

proc opacity*(self: gen_qwindow_types.QWindow): float64 =
  fcQWindow_opacity(self.h)

proc setMask*(self: gen_qwindow_types.QWindow, region: gen_qregion_types.QRegion): void =
  fcQWindow_setMask(self.h, region.h)

proc mask*(self: gen_qwindow_types.QWindow): gen_qregion_types.QRegion =
  gen_qregion_types.QRegion(h: fcQWindow_mask(self.h), owned: true)

proc isActive*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_isActive(self.h)

proc reportContentOrientationChange*(self: gen_qwindow_types.QWindow, orientation: cint): void =
  fcQWindow_reportContentOrientationChange(self.h, cint(orientation))

proc contentOrientation*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_contentOrientation(self.h))

proc devicePixelRatio*(self: gen_qwindow_types.QWindow): float64 =
  fcQWindow_devicePixelRatio(self.h)

proc windowState*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_windowState(self.h))

proc windowStates*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_windowStates(self.h))

proc setWindowState*(self: gen_qwindow_types.QWindow, state: cint): void =
  fcQWindow_setWindowState(self.h, cint(state))

proc setWindowStates*(self: gen_qwindow_types.QWindow, states: cint): void =
  fcQWindow_setWindowStates(self.h, cint(states))

proc setTransientParent*(self: gen_qwindow_types.QWindow, parent: gen_qwindow_types.QWindow): void =
  fcQWindow_setTransientParent(self.h, parent.h)

proc transientParent*(self: gen_qwindow_types.QWindow): gen_qwindow_types.QWindow =
  gen_qwindow_types.QWindow(h: fcQWindow_transientParent(self.h), owned: false)

proc isAncestorOf*(self: gen_qwindow_types.QWindow, child: gen_qwindow_types.QWindow): bool =
  fcQWindow_isAncestorOfChild(self.h, child.h)

proc isExposed*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_isExposed(self.h)

proc minimumWidth*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_minimumWidth(self.h)

proc minimumHeight*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_minimumHeight(self.h)

proc maximumWidth*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_maximumWidth(self.h)

proc maximumHeight*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_maximumHeight(self.h)

proc minimumSize*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_minimumSize(self.h), owned: true)

proc maximumSize*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_maximumSize(self.h), owned: true)

proc baseSize*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_baseSize(self.h), owned: true)

proc sizeIncrement*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_sizeIncrement(self.h), owned: true)

proc setMinimumSize*(self: gen_qwindow_types.QWindow, size: gen_qsize_types.QSize): void =
  fcQWindow_setMinimumSize(self.h, size.h)

proc setMaximumSize*(self: gen_qwindow_types.QWindow, size: gen_qsize_types.QSize): void =
  fcQWindow_setMaximumSize(self.h, size.h)

proc setBaseSize*(self: gen_qwindow_types.QWindow, size: gen_qsize_types.QSize): void =
  fcQWindow_setBaseSize(self.h, size.h)

proc setSizeIncrement*(self: gen_qwindow_types.QWindow, size: gen_qsize_types.QSize): void =
  fcQWindow_setSizeIncrement(self.h, size.h)

proc geometry*(self: gen_qwindow_types.QWindow): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQWindow_geometry(self.h), owned: true)

proc frameMargins*(self: gen_qwindow_types.QWindow): gen_qmargins_types.QMargins =
  gen_qmargins_types.QMargins(h: fcQWindow_frameMargins(self.h), owned: true)

proc frameGeometry*(self: gen_qwindow_types.QWindow): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQWindow_frameGeometry(self.h), owned: true)

proc framePosition*(self: gen_qwindow_types.QWindow): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQWindow_framePosition(self.h), owned: true)

proc setFramePosition*(self: gen_qwindow_types.QWindow, point: gen_qpoint_types.QPoint): void =
  fcQWindow_setFramePositionPoint(self.h, point.h)

proc setFramePosition*(self: gen_qwindow_types.QWindow, x: cint, y: cint): void =
  fcQWindow_setFramePositionXY(self.h, x, y)

proc safeAreaMargins*(self: gen_qwindow_types.QWindow): gen_qmargins_types.QMargins =
  gen_qmargins_types.QMargins(h: fcQWindow_safeAreaMargins(self.h), owned: true)

proc width*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_width(self.h)

proc height*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_height(self.h)

proc x*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_x(self.h)

proc y*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_y(self.h)

proc size*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_size(self.h), owned: true)

proc position*(self: gen_qwindow_types.QWindow): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQWindow_position(self.h), owned: true)

proc setPosition*(self: gen_qwindow_types.QWindow, pt: gen_qpoint_types.QPoint): void =
  fcQWindow_setPositionPt(self.h, pt.h)

proc setPosition*(self: gen_qwindow_types.QWindow, posx: cint, posy: cint): void =
  fcQWindow_setPositionPosxPosy(self.h, posx, posy)

proc resize*(self: gen_qwindow_types.QWindow, newSize: gen_qsize_types.QSize): void =
  fcQWindow_resizeNewSize(self.h, newSize.h)

proc resize*(self: gen_qwindow_types.QWindow, w: cint, h: cint): void =
  fcQWindow_resizeWH(self.h, w, h)

proc setFilePath*(self: gen_qwindow_types.QWindow, filePath: openArray[char]): void =
  fcQWindow_setFilePath(self.h, struct_seaqt_string(data: if len(filePath) > 0: addr filePath[0] else: nil, len: csize_t(len(filePath))))

proc filePath*(self: gen_qwindow_types.QWindow): string =
  let v_ms = fcQWindow_filePath(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setIcon*(self: gen_qwindow_types.QWindow, icon: gen_qicon_types.QIcon): void =
  fcQWindow_setIcon(self.h, icon.h)

proc icon*(self: gen_qwindow_types.QWindow): gen_qicon_types.QIcon =
  gen_qicon_types.QIcon(h: fcQWindow_icon(self.h), owned: true)

proc destroy*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_destroy(self.h)

proc setKeyboardGrabEnabled*(self: gen_qwindow_types.QWindow, grab: bool): bool =
  fcQWindow_setKeyboardGrabEnabled(self.h, grab)

proc setMouseGrabEnabled*(self: gen_qwindow_types.QWindow, grab: bool): bool =
  fcQWindow_setMouseGrabEnabled(self.h, grab)

proc screen*(self: gen_qwindow_types.QWindow): gen_qscreen_types.QScreen =
  gen_qscreen_types.QScreen(h: fcQWindow_screen(self.h), owned: false)

proc setScreen*(self: gen_qwindow_types.QWindow, screen: gen_qscreen_types.QScreen): void =
  fcQWindow_setScreen(self.h, screen.h)

proc accessibleRoot*(self: gen_qwindow_types.QWindow): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQWindow_accessibleRoot(self.h), owned: false)

proc focusObject*(self: gen_qwindow_types.QWindow): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWindow_focusObject(self.h), owned: false)

proc mapToGlobal*(self: gen_qwindow_types.QWindow, pos: gen_qpoint_types.QPointF): gen_qpoint_types.QPointF =
  gen_qpoint_types.QPointF(h: fcQWindow_mapToGlobal_QPointF(self.h, pos.h), owned: true)

proc mapFromGlobal*(self: gen_qwindow_types.QWindow, pos: gen_qpoint_types.QPointF): gen_qpoint_types.QPointF =
  gen_qpoint_types.QPointF(h: fcQWindow_mapFromGlobal_QPointF(self.h, pos.h), owned: true)

proc mapToGlobal*(self: gen_qwindow_types.QWindow, pos: gen_qpoint_types.QPoint): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQWindow_mapToGlobal_QPoint(self.h, pos.h), owned: true)

proc mapFromGlobal*(self: gen_qwindow_types.QWindow, pos: gen_qpoint_types.QPoint): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQWindow_mapFromGlobal_QPoint(self.h, pos.h), owned: true)

proc cursor*(self: gen_qwindow_types.QWindow): gen_qcursor_types.QCursor =
  gen_qcursor_types.QCursor(h: fcQWindow_cursor(self.h), owned: true)

proc setCursor*(self: gen_qwindow_types.QWindow, cursor: gen_qcursor_types.QCursor): void =
  fcQWindow_setCursor(self.h, cursor.h)

proc unsetCursor*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_unsetCursor(self.h)

proc fromWinId*(_: type gen_qwindow_types.QWindow, id: uint): gen_qwindow_types.QWindow =
  gen_qwindow_types.QWindow(h: fcQWindow_fromWinId(id), owned: false)

proc requestActivate*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_requestActivate(self.h)

proc setVisible*(self: gen_qwindow_types.QWindow, visible: bool): void =
  fcQWindow_setVisible(self.h, visible)

proc show*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_show(self.h)

proc hide*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_hide(self.h)

proc showMinimized*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_showMinimized(self.h)

proc showMaximized*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_showMaximized(self.h)

proc showFullScreen*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_showFullScreen(self.h)

proc showNormal*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_showNormal(self.h)

proc close*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_close(self.h)

proc raiseX*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_raiseX(self.h)

proc lower*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_lower(self.h)

proc startSystemResize*(self: gen_qwindow_types.QWindow, edges: cint): bool =
  fcQWindow_startSystemResize(self.h, cint(edges))

proc startSystemMove*(self: gen_qwindow_types.QWindow): bool =
  fcQWindow_startSystemMove(self.h)

proc setTitle*(self: gen_qwindow_types.QWindow, title: openArray[char]): void =
  fcQWindow_setTitle(self.h, struct_seaqt_string(data: if len(title) > 0: addr title[0] else: nil, len: csize_t(len(title))))

proc setX*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_setX(self.h, arg)

proc setY*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_setY(self.h, arg)

proc setWidth*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_setWidth(self.h, arg)

proc setHeight*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_setHeight(self.h, arg)

proc setGeometry*(self: gen_qwindow_types.QWindow, posx: cint, posy: cint, w: cint, h: cint): void =
  fcQWindow_setGeometryPosxPosyWH(self.h, posx, posy, w, h)

proc setGeometry*(self: gen_qwindow_types.QWindow, rect: gen_qrect_types.QRect): void =
  fcQWindow_setGeometryRect(self.h, rect.h)

proc setMinimumWidth*(self: gen_qwindow_types.QWindow, w: cint): void =
  fcQWindow_setMinimumWidth(self.h, w)

proc setMinimumHeight*(self: gen_qwindow_types.QWindow, h: cint): void =
  fcQWindow_setMinimumHeight(self.h, h)

proc setMaximumWidth*(self: gen_qwindow_types.QWindow, w: cint): void =
  fcQWindow_setMaximumWidth(self.h, w)

proc setMaximumHeight*(self: gen_qwindow_types.QWindow, h: cint): void =
  fcQWindow_setMaximumHeight(self.h, h)

proc alert*(self: gen_qwindow_types.QWindow, msec: cint): void =
  fcQWindow_alert(self.h, msec)

proc requestUpdate*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_requestUpdate(self.h)

proc screenChanged*(self: gen_qwindow_types.QWindow, screen: gen_qscreen_types.QScreen): void =
  fcQWindow_screenChanged(self.h, screen.h)

type QWindowscreenChangedSlot* = proc(screen: gen_qscreen_types.QScreen)
proc fcQWindow_slot_callback_screenChanged(slot: int, screen: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWindowscreenChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qscreen_types.QScreen(h: screen, owned: false)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_screenChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowscreenChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onScreenChanged*(self: gen_qwindow_types.QWindow, slot: QWindowscreenChangedSlot) =
  var tmp = new QWindowscreenChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_screenChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_screenChanged, fcQWindow_slot_callback_screenChanged_release)

proc modalityChanged*(self: gen_qwindow_types.QWindow, modality: cint): void =
  fcQWindow_modalityChanged(self.h, cint(modality))

type QWindowmodalityChangedSlot* = proc(modality: cint)
proc fcQWindow_slot_callback_modalityChanged(slot: int, modality: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowmodalityChangedSlot](cast[pointer](slot))
  let slotval1 = cint(modality)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_modalityChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowmodalityChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onModalityChanged*(self: gen_qwindow_types.QWindow, slot: QWindowmodalityChangedSlot) =
  var tmp = new QWindowmodalityChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_modalityChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_modalityChanged, fcQWindow_slot_callback_modalityChanged_release)

proc flagsChanged*(self: gen_qwindow_types.QWindow, flags: cint): void =
  fcQWindow_flagsChanged(self.h, cint(flags))

type QWindowflagsChangedSlot* = proc(flags: cint)
proc fcQWindow_slot_callback_flagsChanged(slot: int, flags: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowflagsChangedSlot](cast[pointer](slot))
  let slotval1 = cint(flags)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_flagsChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowflagsChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onFlagsChanged*(self: gen_qwindow_types.QWindow, slot: QWindowflagsChangedSlot) =
  var tmp = new QWindowflagsChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_flagsChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_flagsChanged, fcQWindow_slot_callback_flagsChanged_release)

proc windowStateChanged*(self: gen_qwindow_types.QWindow, windowState: cint): void =
  fcQWindow_windowStateChanged(self.h, cint(windowState))

type QWindowwindowStateChangedSlot* = proc(windowState: cint)
proc fcQWindow_slot_callback_windowStateChanged(slot: int, windowState: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowwindowStateChangedSlot](cast[pointer](slot))
  let slotval1 = cint(windowState)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_windowStateChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowwindowStateChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onWindowStateChanged*(self: gen_qwindow_types.QWindow, slot: QWindowwindowStateChangedSlot) =
  var tmp = new QWindowwindowStateChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_windowStateChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_windowStateChanged, fcQWindow_slot_callback_windowStateChanged_release)

proc windowTitleChanged*(self: gen_qwindow_types.QWindow, title: openArray[char]): void =
  fcQWindow_windowTitleChanged(self.h, struct_seaqt_string(data: if len(title) > 0: addr title[0] else: nil, len: csize_t(len(title))))

type QWindowwindowTitleChangedSlot* = proc(title: openArray[char])
proc fcQWindow_slot_callback_windowTitleChanged(slot: int, title: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QWindowwindowTitleChangedSlot](cast[pointer](slot))
  let vtitle_ms = title
  let vtitlex_ret = string.fromBytes(vtitle_ms)
  c_free(vtitle_ms.data)
  let slotval1 = vtitlex_ret

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_windowTitleChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowwindowTitleChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onWindowTitleChanged*(self: gen_qwindow_types.QWindow, slot: QWindowwindowTitleChangedSlot) =
  var tmp = new QWindowwindowTitleChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_windowTitleChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_windowTitleChanged, fcQWindow_slot_callback_windowTitleChanged_release)

proc xChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_xChanged(self.h, arg)

type QWindowxChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_xChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowxChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_xChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowxChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onXChanged*(self: gen_qwindow_types.QWindow, slot: QWindowxChangedSlot) =
  var tmp = new QWindowxChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_xChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_xChanged, fcQWindow_slot_callback_xChanged_release)

proc yChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_yChanged(self.h, arg)

type QWindowyChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_yChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowyChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_yChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowyChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onYChanged*(self: gen_qwindow_types.QWindow, slot: QWindowyChangedSlot) =
  var tmp = new QWindowyChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_yChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_yChanged, fcQWindow_slot_callback_yChanged_release)

proc widthChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_widthChanged(self.h, arg)

type QWindowwidthChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_widthChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowwidthChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_widthChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowwidthChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onWidthChanged*(self: gen_qwindow_types.QWindow, slot: QWindowwidthChangedSlot) =
  var tmp = new QWindowwidthChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_widthChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_widthChanged, fcQWindow_slot_callback_widthChanged_release)

proc heightChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_heightChanged(self.h, arg)

type QWindowheightChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_heightChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowheightChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_heightChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowheightChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onHeightChanged*(self: gen_qwindow_types.QWindow, slot: QWindowheightChangedSlot) =
  var tmp = new QWindowheightChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_heightChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_heightChanged, fcQWindow_slot_callback_heightChanged_release)

proc minimumWidthChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_minimumWidthChanged(self.h, arg)

type QWindowminimumWidthChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_minimumWidthChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowminimumWidthChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_minimumWidthChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowminimumWidthChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMinimumWidthChanged*(self: gen_qwindow_types.QWindow, slot: QWindowminimumWidthChangedSlot) =
  var tmp = new QWindowminimumWidthChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_minimumWidthChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_minimumWidthChanged, fcQWindow_slot_callback_minimumWidthChanged_release)

proc minimumHeightChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_minimumHeightChanged(self.h, arg)

type QWindowminimumHeightChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_minimumHeightChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowminimumHeightChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_minimumHeightChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowminimumHeightChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMinimumHeightChanged*(self: gen_qwindow_types.QWindow, slot: QWindowminimumHeightChangedSlot) =
  var tmp = new QWindowminimumHeightChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_minimumHeightChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_minimumHeightChanged, fcQWindow_slot_callback_minimumHeightChanged_release)

proc maximumWidthChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_maximumWidthChanged(self.h, arg)

type QWindowmaximumWidthChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_maximumWidthChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowmaximumWidthChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_maximumWidthChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowmaximumWidthChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMaximumWidthChanged*(self: gen_qwindow_types.QWindow, slot: QWindowmaximumWidthChangedSlot) =
  var tmp = new QWindowmaximumWidthChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_maximumWidthChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_maximumWidthChanged, fcQWindow_slot_callback_maximumWidthChanged_release)

proc maximumHeightChanged*(self: gen_qwindow_types.QWindow, arg: cint): void =
  fcQWindow_maximumHeightChanged(self.h, arg)

type QWindowmaximumHeightChangedSlot* = proc(arg: cint)
proc fcQWindow_slot_callback_maximumHeightChanged(slot: int, arg: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowmaximumHeightChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_maximumHeightChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowmaximumHeightChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMaximumHeightChanged*(self: gen_qwindow_types.QWindow, slot: QWindowmaximumHeightChangedSlot) =
  var tmp = new QWindowmaximumHeightChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_maximumHeightChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_maximumHeightChanged, fcQWindow_slot_callback_maximumHeightChanged_release)

proc safeAreaMarginsChanged*(self: gen_qwindow_types.QWindow, arg: gen_qmargins_types.QMargins): void =
  fcQWindow_safeAreaMarginsChanged(self.h, arg.h)

type QWindowsafeAreaMarginsChangedSlot* = proc(arg: gen_qmargins_types.QMargins)
proc fcQWindow_slot_callback_safeAreaMarginsChanged(slot: int, arg: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWindowsafeAreaMarginsChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qmargins_types.QMargins(h: arg, owned: true)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_safeAreaMarginsChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowsafeAreaMarginsChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onSafeAreaMarginsChanged*(self: gen_qwindow_types.QWindow, slot: QWindowsafeAreaMarginsChangedSlot) =
  var tmp = new QWindowsafeAreaMarginsChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_safeAreaMarginsChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_safeAreaMarginsChanged, fcQWindow_slot_callback_safeAreaMarginsChanged_release)

proc visibleChanged*(self: gen_qwindow_types.QWindow, arg: bool): void =
  fcQWindow_visibleChanged(self.h, arg)

type QWindowvisibleChangedSlot* = proc(arg: bool)
proc fcQWindow_slot_callback_visibleChanged(slot: int, arg: bool) {.cdecl.} =
  let nimfunc = cast[ptr QWindowvisibleChangedSlot](cast[pointer](slot))
  let slotval1 = arg

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_visibleChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowvisibleChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onVisibleChanged*(self: gen_qwindow_types.QWindow, slot: QWindowvisibleChangedSlot) =
  var tmp = new QWindowvisibleChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_visibleChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_visibleChanged, fcQWindow_slot_callback_visibleChanged_release)

proc visibilityChanged*(self: gen_qwindow_types.QWindow, visibility: cint): void =
  fcQWindow_visibilityChanged(self.h, cint(visibility))

type QWindowvisibilityChangedSlot* = proc(visibility: cint)
proc fcQWindow_slot_callback_visibilityChanged(slot: int, visibility: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowvisibilityChangedSlot](cast[pointer](slot))
  let slotval1 = cint(visibility)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_visibilityChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowvisibilityChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onVisibilityChanged*(self: gen_qwindow_types.QWindow, slot: QWindowvisibilityChangedSlot) =
  var tmp = new QWindowvisibilityChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_visibilityChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_visibilityChanged, fcQWindow_slot_callback_visibilityChanged_release)

proc activeChanged*(self: gen_qwindow_types.QWindow): void =
  fcQWindow_activeChanged(self.h)

type QWindowactiveChangedSlot* = proc()
proc fcQWindow_slot_callback_activeChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QWindowactiveChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQWindow_slot_callback_activeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowactiveChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActiveChanged*(self: gen_qwindow_types.QWindow, slot: QWindowactiveChangedSlot) =
  var tmp = new QWindowactiveChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_activeChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_activeChanged, fcQWindow_slot_callback_activeChanged_release)

proc contentOrientationChanged*(self: gen_qwindow_types.QWindow, orientation: cint): void =
  fcQWindow_contentOrientationChanged(self.h, cint(orientation))

type QWindowcontentOrientationChangedSlot* = proc(orientation: cint)
proc fcQWindow_slot_callback_contentOrientationChanged(slot: int, orientation: cint) {.cdecl.} =
  let nimfunc = cast[ptr QWindowcontentOrientationChangedSlot](cast[pointer](slot))
  let slotval1 = cint(orientation)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_contentOrientationChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowcontentOrientationChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onContentOrientationChanged*(self: gen_qwindow_types.QWindow, slot: QWindowcontentOrientationChangedSlot) =
  var tmp = new QWindowcontentOrientationChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_contentOrientationChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_contentOrientationChanged, fcQWindow_slot_callback_contentOrientationChanged_release)

proc focusObjectChanged*(self: gen_qwindow_types.QWindow, objectVal: gen_qobject_types.QObject): void =
  fcQWindow_focusObjectChanged(self.h, objectVal.h)

type QWindowfocusObjectChangedSlot* = proc(objectVal: gen_qobject_types.QObject)
proc fcQWindow_slot_callback_focusObjectChanged(slot: int, objectVal: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWindowfocusObjectChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qobject_types.QObject(h: objectVal, owned: false)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_focusObjectChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowfocusObjectChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onFocusObjectChanged*(self: gen_qwindow_types.QWindow, slot: QWindowfocusObjectChangedSlot) =
  var tmp = new QWindowfocusObjectChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_focusObjectChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_focusObjectChanged, fcQWindow_slot_callback_focusObjectChanged_release)

proc opacityChanged*(self: gen_qwindow_types.QWindow, opacity: float64): void =
  fcQWindow_opacityChanged(self.h, opacity)

type QWindowopacityChangedSlot* = proc(opacity: float64)
proc fcQWindow_slot_callback_opacityChanged(slot: int, opacity: float64) {.cdecl.} =
  let nimfunc = cast[ptr QWindowopacityChangedSlot](cast[pointer](slot))
  let slotval1 = opacity

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_opacityChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowopacityChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onOpacityChanged*(self: gen_qwindow_types.QWindow, slot: QWindowopacityChangedSlot) =
  var tmp = new QWindowopacityChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_opacityChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_opacityChanged, fcQWindow_slot_callback_opacityChanged_release)

proc transientParentChanged*(self: gen_qwindow_types.QWindow, transientParent: gen_qwindow_types.QWindow): void =
  fcQWindow_transientParentChanged(self.h, transientParent.h)

type QWindowtransientParentChangedSlot* = proc(transientParent: gen_qwindow_types.QWindow)
proc fcQWindow_slot_callback_transientParentChanged(slot: int, transientParent: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWindowtransientParentChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qwindow_types.QWindow(h: transientParent, owned: false)

  nimfunc[](slotval1)

proc fcQWindow_slot_callback_transientParentChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWindowtransientParentChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onTransientParentChanged*(self: gen_qwindow_types.QWindow, slot: QWindowtransientParentChangedSlot) =
  var tmp = new QWindowtransientParentChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWindow_connect_transientParentChanged(self.h, cast[int](addr tmp[]), fcQWindow_slot_callback_transientParentChanged, fcQWindow_slot_callback_transientParentChanged_release)

proc tr*(_: type gen_qwindow_types.QWindow, s: cstring, c: cstring): string =
  let v_ms = fcQWindow_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwindow_types.QWindow, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWindow_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc parent*(self: gen_qwindow_types.QWindow, mode: cint): gen_qwindow_types.QWindow =
  gen_qwindow_types.QWindow(h: fcQWindow_parentMode(self.h, cint(mode)), owned: false)

proc setFlag*(self: gen_qwindow_types.QWindow, param1: cint, on: bool): void =
  fcQWindow_setFlag_Qt_WindowTypeBool(self.h, cint(param1), on)

proc isAncestorOf*(self: gen_qwindow_types.QWindow, child: gen_qwindow_types.QWindow, mode: cint): bool =
  fcQWindow_isAncestorOfChildMode(self.h, child.h, cint(mode))

type QWindowmetaObjectProc* = proc(self: QWindow): gen_qobjectdefs_types.QMetaObject {.raises: [], gcsafe.}
type QWindowmetacastProc* = proc(self: QWindow, param1: cstring): pointer {.raises: [], gcsafe.}
type QWindowmetacallProc* = proc(self: QWindow, param1: cint, param2: cint, param3: pointer): cint {.raises: [], gcsafe.}
type QWindowsurfaceTypeProc* = proc(self: QWindow): cint {.raises: [], gcsafe.}
type QWindowformatProc* = proc(self: QWindow): gen_qsurfaceformat_types.QSurfaceFormat {.raises: [], gcsafe.}
type QWindowsizeProc* = proc(self: QWindow): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QWindowaccessibleRootProc* = proc(self: QWindow): gen_qaccessible_types.QAccessibleInterface {.raises: [], gcsafe.}
type QWindowfocusObjectProc* = proc(self: QWindow): gen_qobject_types.QObject {.raises: [], gcsafe.}
type QWindowexposeEventProc* = proc(self: QWindow, param1: gen_qevent_types.QExposeEvent): void {.raises: [], gcsafe.}
type QWindowresizeEventProc* = proc(self: QWindow, param1: gen_qevent_types.QResizeEvent): void {.raises: [], gcsafe.}
type QWindowpaintEventProc* = proc(self: QWindow, param1: gen_qevent_types.QPaintEvent): void {.raises: [], gcsafe.}
type QWindowmoveEventProc* = proc(self: QWindow, param1: gen_qevent_types.QMoveEvent): void {.raises: [], gcsafe.}
type QWindowfocusInEventProc* = proc(self: QWindow, param1: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QWindowfocusOutEventProc* = proc(self: QWindow, param1: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QWindowshowEventProc* = proc(self: QWindow, param1: gen_qevent_types.QShowEvent): void {.raises: [], gcsafe.}
type QWindowhideEventProc* = proc(self: QWindow, param1: gen_qevent_types.QHideEvent): void {.raises: [], gcsafe.}
type QWindowcloseEventProc* = proc(self: QWindow, param1: gen_qevent_types.QCloseEvent): void {.raises: [], gcsafe.}
type QWindoweventProc* = proc(self: QWindow, param1: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QWindowkeyPressEventProc* = proc(self: QWindow, param1: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QWindowkeyReleaseEventProc* = proc(self: QWindow, param1: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QWindowmousePressEventProc* = proc(self: QWindow, param1: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QWindowmouseReleaseEventProc* = proc(self: QWindow, param1: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QWindowmouseDoubleClickEventProc* = proc(self: QWindow, param1: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QWindowmouseMoveEventProc* = proc(self: QWindow, param1: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QWindowwheelEventProc* = proc(self: QWindow, param1: gen_qevent_types.QWheelEvent): void {.raises: [], gcsafe.}
type QWindowtouchEventProc* = proc(self: QWindow, param1: gen_qevent_types.QTouchEvent): void {.raises: [], gcsafe.}
type QWindowtabletEventProc* = proc(self: QWindow, param1: gen_qevent_types.QTabletEvent): void {.raises: [], gcsafe.}
type QWindownativeEventProc* = proc(self: QWindow, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool {.raises: [], gcsafe.}
type QWindoweventFilterProc* = proc(self: QWindow, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QWindowtimerEventProc* = proc(self: QWindow, event: gen_qcoreevent_types.QTimerEvent): void {.raises: [], gcsafe.}
type QWindowchildEventProc* = proc(self: QWindow, event: gen_qcoreevent_types.QChildEvent): void {.raises: [], gcsafe.}
type QWindowcustomEventProc* = proc(self: QWindow, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QWindowconnectNotifyProc* = proc(self: QWindow, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}
type QWindowdisconnectNotifyProc* = proc(self: QWindow, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}

type QWindowVTable* {.inheritable, pure.} = object
  vtbl: cQWindowVTable
  metaObject*: QWindowmetaObjectProc
  metacast*: QWindowmetacastProc
  metacall*: QWindowmetacallProc
  surfaceType*: QWindowsurfaceTypeProc
  format*: QWindowformatProc
  size*: QWindowsizeProc
  accessibleRoot*: QWindowaccessibleRootProc
  focusObject*: QWindowfocusObjectProc
  exposeEvent*: QWindowexposeEventProc
  resizeEvent*: QWindowresizeEventProc
  paintEvent*: QWindowpaintEventProc
  moveEvent*: QWindowmoveEventProc
  focusInEvent*: QWindowfocusInEventProc
  focusOutEvent*: QWindowfocusOutEventProc
  showEvent*: QWindowshowEventProc
  hideEvent*: QWindowhideEventProc
  closeEvent*: QWindowcloseEventProc
  event*: QWindoweventProc
  keyPressEvent*: QWindowkeyPressEventProc
  keyReleaseEvent*: QWindowkeyReleaseEventProc
  mousePressEvent*: QWindowmousePressEventProc
  mouseReleaseEvent*: QWindowmouseReleaseEventProc
  mouseDoubleClickEvent*: QWindowmouseDoubleClickEventProc
  mouseMoveEvent*: QWindowmouseMoveEventProc
  wheelEvent*: QWindowwheelEventProc
  touchEvent*: QWindowtouchEventProc
  tabletEvent*: QWindowtabletEventProc
  nativeEvent*: QWindownativeEventProc
  eventFilter*: QWindoweventFilterProc
  timerEvent*: QWindowtimerEventProc
  childEvent*: QWindowchildEventProc
  customEvent*: QWindowcustomEventProc
  connectNotify*: QWindowconnectNotifyProc
  disconnectNotify*: QWindowdisconnectNotifyProc

proc QWindowmetaObject*(self: gen_qwindow_types.QWindow): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWindow_virtualbase_metaObject(self.h), owned: false)

proc QWindowmetacast*(self: gen_qwindow_types.QWindow, param1: cstring): pointer =
  fcQWindow_virtualbase_metacast(self.h, param1)

proc QWindowmetacall*(self: gen_qwindow_types.QWindow, param1: cint, param2: cint, param3: pointer): cint =
  fcQWindow_virtualbase_metacall(self.h, cint(param1), param2, param3)

proc QWindowsurfaceType*(self: gen_qwindow_types.QWindow): cint =
  cint(fcQWindow_virtualbase_surfaceType(self.h))

proc QWindowformat*(self: gen_qwindow_types.QWindow): gen_qsurfaceformat_types.QSurfaceFormat =
  gen_qsurfaceformat_types.QSurfaceFormat(h: fcQWindow_virtualbase_format(self.h), owned: true)

proc QWindowsize*(self: gen_qwindow_types.QWindow): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQWindow_virtualbase_size(self.h), owned: true)

proc QWindowaccessibleRoot*(self: gen_qwindow_types.QWindow): gen_qaccessible_types.QAccessibleInterface =
  gen_qaccessible_types.QAccessibleInterface(h: fcQWindow_virtualbase_accessibleRoot(self.h), owned: false)

proc QWindowfocusObject*(self: gen_qwindow_types.QWindow): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWindow_virtualbase_focusObject(self.h), owned: false)

proc QWindowexposeEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QExposeEvent): void =
  fcQWindow_virtualbase_exposeEvent(self.h, param1.h)

proc QWindowresizeEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QResizeEvent): void =
  fcQWindow_virtualbase_resizeEvent(self.h, param1.h)

proc QWindowpaintEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QPaintEvent): void =
  fcQWindow_virtualbase_paintEvent(self.h, param1.h)

proc QWindowmoveEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QMoveEvent): void =
  fcQWindow_virtualbase_moveEvent(self.h, param1.h)

proc QWindowfocusInEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QFocusEvent): void =
  fcQWindow_virtualbase_focusInEvent(self.h, param1.h)

proc QWindowfocusOutEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QFocusEvent): void =
  fcQWindow_virtualbase_focusOutEvent(self.h, param1.h)

proc QWindowshowEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QShowEvent): void =
  fcQWindow_virtualbase_showEvent(self.h, param1.h)

proc QWindowhideEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QHideEvent): void =
  fcQWindow_virtualbase_hideEvent(self.h, param1.h)

proc QWindowcloseEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QCloseEvent): void =
  fcQWindow_virtualbase_closeEvent(self.h, param1.h)

proc QWindowevent*(self: gen_qwindow_types.QWindow, param1: gen_qcoreevent_types.QEvent): bool =
  fcQWindow_virtualbase_event(self.h, param1.h)

proc QWindowkeyPressEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QKeyEvent): void =
  fcQWindow_virtualbase_keyPressEvent(self.h, param1.h)

proc QWindowkeyReleaseEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QKeyEvent): void =
  fcQWindow_virtualbase_keyReleaseEvent(self.h, param1.h)

proc QWindowmousePressEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QMouseEvent): void =
  fcQWindow_virtualbase_mousePressEvent(self.h, param1.h)

proc QWindowmouseReleaseEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QMouseEvent): void =
  fcQWindow_virtualbase_mouseReleaseEvent(self.h, param1.h)

proc QWindowmouseDoubleClickEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QMouseEvent): void =
  fcQWindow_virtualbase_mouseDoubleClickEvent(self.h, param1.h)

proc QWindowmouseMoveEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QMouseEvent): void =
  fcQWindow_virtualbase_mouseMoveEvent(self.h, param1.h)

proc QWindowwheelEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QWheelEvent): void =
  fcQWindow_virtualbase_wheelEvent(self.h, param1.h)

proc QWindowtouchEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QTouchEvent): void =
  fcQWindow_virtualbase_touchEvent(self.h, param1.h)

proc QWindowtabletEvent*(self: gen_qwindow_types.QWindow, param1: gen_qevent_types.QTabletEvent): void =
  fcQWindow_virtualbase_tabletEvent(self.h, param1.h)

proc QWindownativeEvent*(self: gen_qwindow_types.QWindow, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool =
  fcQWindow_virtualbase_nativeEvent(self.h, struct_seaqt_string(data: if len(eventType) > 0: addr eventType[0] else: nil, len: csize_t(len(eventType))), message, resultVal)

proc QWindoweventFilter*(self: gen_qwindow_types.QWindow, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool =
  fcQWindow_virtualbase_eventFilter(self.h, watched.h, event.h)

proc QWindowtimerEvent*(self: gen_qwindow_types.QWindow, event: gen_qcoreevent_types.QTimerEvent): void =
  fcQWindow_virtualbase_timerEvent(self.h, event.h)

proc QWindowchildEvent*(self: gen_qwindow_types.QWindow, event: gen_qcoreevent_types.QChildEvent): void =
  fcQWindow_virtualbase_childEvent(self.h, event.h)

proc QWindowcustomEvent*(self: gen_qwindow_types.QWindow, event: gen_qcoreevent_types.QEvent): void =
  fcQWindow_virtualbase_customEvent(self.h, event.h)

proc QWindowconnectNotify*(self: gen_qwindow_types.QWindow, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQWindow_virtualbase_connectNotify(self.h, signal.h)

proc QWindowdisconnectNotify*(self: gen_qwindow_types.QWindow, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQWindow_virtualbase_disconnectNotify(self.h, signal.h)


proc fcQWindow_vtable_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].metaObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_vtable_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = (param1)
  var virtualReturn = vtbl[].metacast(self, slotval1)
  virtualReturn

proc fcQWindow_vtable_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = vtbl[].metacall(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQWindow_vtable_callback_surfaceType(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].surfaceType(self)
  cint(virtualReturn)

proc fcQWindow_vtable_callback_format(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].format(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_vtable_callback_size(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].size(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_vtable_callback_accessibleRoot(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].accessibleRoot(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_vtable_callback_focusObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var virtualReturn = vtbl[].focusObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_vtable_callback_exposeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QExposeEvent(h: param1, owned: false)
  vtbl[].exposeEvent(self, slotval1)

proc fcQWindow_vtable_callback_resizeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QResizeEvent(h: param1, owned: false)
  vtbl[].resizeEvent(self, slotval1)

proc fcQWindow_vtable_callback_paintEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QPaintEvent(h: param1, owned: false)
  vtbl[].paintEvent(self, slotval1)

proc fcQWindow_vtable_callback_moveEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QMoveEvent(h: param1, owned: false)
  vtbl[].moveEvent(self, slotval1)

proc fcQWindow_vtable_callback_focusInEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: param1, owned: false)
  vtbl[].focusInEvent(self, slotval1)

proc fcQWindow_vtable_callback_focusOutEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: param1, owned: false)
  vtbl[].focusOutEvent(self, slotval1)

proc fcQWindow_vtable_callback_showEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QShowEvent(h: param1, owned: false)
  vtbl[].showEvent(self, slotval1)

proc fcQWindow_vtable_callback_hideEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QHideEvent(h: param1, owned: false)
  vtbl[].hideEvent(self, slotval1)

proc fcQWindow_vtable_callback_closeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QCloseEvent(h: param1, owned: false)
  vtbl[].closeEvent(self, slotval1)

proc fcQWindow_vtable_callback_event(self: pointer, param1: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: param1, owned: false)
  var virtualReturn = vtbl[].event(self, slotval1)
  virtualReturn

proc fcQWindow_vtable_callback_keyPressEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: param1, owned: false)
  vtbl[].keyPressEvent(self, slotval1)

proc fcQWindow_vtable_callback_keyReleaseEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: param1, owned: false)
  vtbl[].keyReleaseEvent(self, slotval1)

proc fcQWindow_vtable_callback_mousePressEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  vtbl[].mousePressEvent(self, slotval1)

proc fcQWindow_vtable_callback_mouseReleaseEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  vtbl[].mouseReleaseEvent(self, slotval1)

proc fcQWindow_vtable_callback_mouseDoubleClickEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  vtbl[].mouseDoubleClickEvent(self, slotval1)

proc fcQWindow_vtable_callback_mouseMoveEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  vtbl[].mouseMoveEvent(self, slotval1)

proc fcQWindow_vtable_callback_wheelEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QWheelEvent(h: param1, owned: false)
  vtbl[].wheelEvent(self, slotval1)

proc fcQWindow_vtable_callback_touchEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QTouchEvent(h: param1, owned: false)
  vtbl[].touchEvent(self, slotval1)

proc fcQWindow_vtable_callback_tabletEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qevent_types.QTabletEvent(h: param1, owned: false)
  vtbl[].tabletEvent(self, slotval1)

proc fcQWindow_vtable_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = vtbl[].nativeEvent(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQWindow_vtable_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].eventFilter(self, slotval1, slotval2)
  virtualReturn

proc fcQWindow_vtable_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  vtbl[].timerEvent(self, slotval1)

proc fcQWindow_vtable_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  vtbl[].childEvent(self, slotval1)

proc fcQWindow_vtable_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].customEvent(self, slotval1)

proc fcQWindow_vtable_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].connectNotify(self, slotval1)

proc fcQWindow_vtable_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QWindowVTable](fcQWindow_vdata(self)[])
  let self = QWindow(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].disconnectNotify(self, slotval1)

type VirtualQWindow* {.inheritable.} = ref object of QWindow
  vtbl*: cQWindowVTable

method metaObject*(self: VirtualQWindow): gen_qobjectdefs_types.QMetaObject {.base.} =
  QWindowmetaObject(self[])
method metacast*(self: VirtualQWindow, param1: cstring): pointer {.base.} =
  QWindowmetacast(self[], param1)
method metacall*(self: VirtualQWindow, param1: cint, param2: cint, param3: pointer): cint {.base.} =
  QWindowmetacall(self[], param1, param2, param3)
method surfaceType*(self: VirtualQWindow): cint {.base.} =
  QWindowsurfaceType(self[])
method format*(self: VirtualQWindow): gen_qsurfaceformat_types.QSurfaceFormat {.base.} =
  QWindowformat(self[])
method size*(self: VirtualQWindow): gen_qsize_types.QSize {.base.} =
  QWindowsize(self[])
method accessibleRoot*(self: VirtualQWindow): gen_qaccessible_types.QAccessibleInterface {.base.} =
  QWindowaccessibleRoot(self[])
method focusObject*(self: VirtualQWindow): gen_qobject_types.QObject {.base.} =
  QWindowfocusObject(self[])
method exposeEvent*(self: VirtualQWindow, param1: gen_qevent_types.QExposeEvent): void {.base.} =
  QWindowexposeEvent(self[], param1)
method resizeEvent*(self: VirtualQWindow, param1: gen_qevent_types.QResizeEvent): void {.base.} =
  QWindowresizeEvent(self[], param1)
method paintEvent*(self: VirtualQWindow, param1: gen_qevent_types.QPaintEvent): void {.base.} =
  QWindowpaintEvent(self[], param1)
method moveEvent*(self: VirtualQWindow, param1: gen_qevent_types.QMoveEvent): void {.base.} =
  QWindowmoveEvent(self[], param1)
method focusInEvent*(self: VirtualQWindow, param1: gen_qevent_types.QFocusEvent): void {.base.} =
  QWindowfocusInEvent(self[], param1)
method focusOutEvent*(self: VirtualQWindow, param1: gen_qevent_types.QFocusEvent): void {.base.} =
  QWindowfocusOutEvent(self[], param1)
method showEvent*(self: VirtualQWindow, param1: gen_qevent_types.QShowEvent): void {.base.} =
  QWindowshowEvent(self[], param1)
method hideEvent*(self: VirtualQWindow, param1: gen_qevent_types.QHideEvent): void {.base.} =
  QWindowhideEvent(self[], param1)
method closeEvent*(self: VirtualQWindow, param1: gen_qevent_types.QCloseEvent): void {.base.} =
  QWindowcloseEvent(self[], param1)
method event*(self: VirtualQWindow, param1: gen_qcoreevent_types.QEvent): bool {.base.} =
  QWindowevent(self[], param1)
method keyPressEvent*(self: VirtualQWindow, param1: gen_qevent_types.QKeyEvent): void {.base.} =
  QWindowkeyPressEvent(self[], param1)
method keyReleaseEvent*(self: VirtualQWindow, param1: gen_qevent_types.QKeyEvent): void {.base.} =
  QWindowkeyReleaseEvent(self[], param1)
method mousePressEvent*(self: VirtualQWindow, param1: gen_qevent_types.QMouseEvent): void {.base.} =
  QWindowmousePressEvent(self[], param1)
method mouseReleaseEvent*(self: VirtualQWindow, param1: gen_qevent_types.QMouseEvent): void {.base.} =
  QWindowmouseReleaseEvent(self[], param1)
method mouseDoubleClickEvent*(self: VirtualQWindow, param1: gen_qevent_types.QMouseEvent): void {.base.} =
  QWindowmouseDoubleClickEvent(self[], param1)
method mouseMoveEvent*(self: VirtualQWindow, param1: gen_qevent_types.QMouseEvent): void {.base.} =
  QWindowmouseMoveEvent(self[], param1)
method wheelEvent*(self: VirtualQWindow, param1: gen_qevent_types.QWheelEvent): void {.base.} =
  QWindowwheelEvent(self[], param1)
method touchEvent*(self: VirtualQWindow, param1: gen_qevent_types.QTouchEvent): void {.base.} =
  QWindowtouchEvent(self[], param1)
method tabletEvent*(self: VirtualQWindow, param1: gen_qevent_types.QTabletEvent): void {.base.} =
  QWindowtabletEvent(self[], param1)
method nativeEvent*(self: VirtualQWindow, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool {.base.} =
  QWindownativeEvent(self[], eventType, message, resultVal)
method eventFilter*(self: VirtualQWindow, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QWindoweventFilter(self[], watched, event)
method timerEvent*(self: VirtualQWindow, event: gen_qcoreevent_types.QTimerEvent): void {.base.} =
  QWindowtimerEvent(self[], event)
method childEvent*(self: VirtualQWindow, event: gen_qcoreevent_types.QChildEvent): void {.base.} =
  QWindowchildEvent(self[], event)
method customEvent*(self: VirtualQWindow, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QWindowcustomEvent(self[], event)
method connectNotify*(self: VirtualQWindow, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QWindowconnectNotify(self[], signal)
method disconnectNotify*(self: VirtualQWindow, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QWindowdisconnectNotify(self[], signal)

proc fcQWindow_method_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.metaObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_method_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = (param1)
  var virtualReturn = inst.metacast(slotval1)
  virtualReturn

proc fcQWindow_method_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = inst.metacall(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQWindow_method_callback_surfaceType(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.surfaceType()
  cint(virtualReturn)

proc fcQWindow_method_callback_format(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.format()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_method_callback_size(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.size()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_method_callback_accessibleRoot(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.accessibleRoot()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_method_callback_focusObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var virtualReturn = inst.focusObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQWindow_method_callback_exposeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QExposeEvent(h: param1, owned: false)
  inst.exposeEvent(slotval1)

proc fcQWindow_method_callback_resizeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QResizeEvent(h: param1, owned: false)
  inst.resizeEvent(slotval1)

proc fcQWindow_method_callback_paintEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QPaintEvent(h: param1, owned: false)
  inst.paintEvent(slotval1)

proc fcQWindow_method_callback_moveEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QMoveEvent(h: param1, owned: false)
  inst.moveEvent(slotval1)

proc fcQWindow_method_callback_focusInEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: param1, owned: false)
  inst.focusInEvent(slotval1)

proc fcQWindow_method_callback_focusOutEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: param1, owned: false)
  inst.focusOutEvent(slotval1)

proc fcQWindow_method_callback_showEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QShowEvent(h: param1, owned: false)
  inst.showEvent(slotval1)

proc fcQWindow_method_callback_hideEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QHideEvent(h: param1, owned: false)
  inst.hideEvent(slotval1)

proc fcQWindow_method_callback_closeEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QCloseEvent(h: param1, owned: false)
  inst.closeEvent(slotval1)

proc fcQWindow_method_callback_event(self: pointer, param1: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: param1, owned: false)
  var virtualReturn = inst.event(slotval1)
  virtualReturn

proc fcQWindow_method_callback_keyPressEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: param1, owned: false)
  inst.keyPressEvent(slotval1)

proc fcQWindow_method_callback_keyReleaseEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: param1, owned: false)
  inst.keyReleaseEvent(slotval1)

proc fcQWindow_method_callback_mousePressEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  inst.mousePressEvent(slotval1)

proc fcQWindow_method_callback_mouseReleaseEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  inst.mouseReleaseEvent(slotval1)

proc fcQWindow_method_callback_mouseDoubleClickEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  inst.mouseDoubleClickEvent(slotval1)

proc fcQWindow_method_callback_mouseMoveEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: param1, owned: false)
  inst.mouseMoveEvent(slotval1)

proc fcQWindow_method_callback_wheelEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QWheelEvent(h: param1, owned: false)
  inst.wheelEvent(slotval1)

proc fcQWindow_method_callback_touchEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QTouchEvent(h: param1, owned: false)
  inst.touchEvent(slotval1)

proc fcQWindow_method_callback_tabletEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qevent_types.QTabletEvent(h: param1, owned: false)
  inst.tabletEvent(slotval1)

proc fcQWindow_method_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = inst.nativeEvent(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQWindow_method_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.eventFilter(slotval1, slotval2)
  virtualReturn

proc fcQWindow_method_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  inst.timerEvent(slotval1)

proc fcQWindow_method_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  inst.childEvent(slotval1)

proc fcQWindow_method_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.customEvent(slotval1)

proc fcQWindow_method_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.connectNotify(slotval1)

proc fcQWindow_method_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQWindow](fcQWindow_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.disconnectNotify(slotval1)


proc resolveInterface*(self: gen_qwindow_types.QWindow, name: cstring, revision: cint): pointer =
  fcQWindow_protectedbase_resolveInterface(self.h, name, revision)

proc sender*(self: gen_qwindow_types.QWindow): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWindow_protectedbase_sender(self.h), owned: false)

proc senderSignalIndex*(self: gen_qwindow_types.QWindow): cint =
  fcQWindow_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwindow_types.QWindow, signal: cstring): cint =
  fcQWindow_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwindow_types.QWindow, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWindow_protectedbase_isSignalConnected(self.h, signal.h)

proc create*(T: type gen_qwindow_types.QWindow,
    vtbl: ref QWindowVTable = nil): gen_qwindow_types.QWindow =
  let vtbl = if vtbl == nil: new QWindowVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QWindowVTable](fcQWindow_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQWindow_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQWindow_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQWindow_vtable_callback_metacall
  if not isNil(vtbl[].surfaceType):
    vtbl[].vtbl.surfaceType = fcQWindow_vtable_callback_surfaceType
  if not isNil(vtbl[].format):
    vtbl[].vtbl.format = fcQWindow_vtable_callback_format
  if not isNil(vtbl[].size):
    vtbl[].vtbl.size = fcQWindow_vtable_callback_size
  if not isNil(vtbl[].accessibleRoot):
    vtbl[].vtbl.accessibleRoot = fcQWindow_vtable_callback_accessibleRoot
  if not isNil(vtbl[].focusObject):
    vtbl[].vtbl.focusObject = fcQWindow_vtable_callback_focusObject
  if not isNil(vtbl[].exposeEvent):
    vtbl[].vtbl.exposeEvent = fcQWindow_vtable_callback_exposeEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQWindow_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQWindow_vtable_callback_paintEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQWindow_vtable_callback_moveEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQWindow_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQWindow_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQWindow_vtable_callback_showEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQWindow_vtable_callback_hideEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQWindow_vtable_callback_closeEvent
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQWindow_vtable_callback_event
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQWindow_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQWindow_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQWindow_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQWindow_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQWindow_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQWindow_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQWindow_vtable_callback_wheelEvent
  if not isNil(vtbl[].touchEvent):
    vtbl[].vtbl.touchEvent = fcQWindow_vtable_callback_touchEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQWindow_vtable_callback_tabletEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQWindow_vtable_callback_nativeEvent
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQWindow_vtable_callback_eventFilter
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQWindow_vtable_callback_timerEvent
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQWindow_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQWindow_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQWindow_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQWindow_vtable_callback_disconnectNotify
  let tmp = gen_qwindow_types.QWindow(h: fcQWindow_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQWindow_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qwindow_types.QWindow,
    parent: gen_qwindow_types.QWindow,
    vtbl: ref QWindowVTable = nil): gen_qwindow_types.QWindow =
  let vtbl = if vtbl == nil: new QWindowVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QWindowVTable](fcQWindow_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQWindow_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQWindow_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQWindow_vtable_callback_metacall
  if not isNil(vtbl[].surfaceType):
    vtbl[].vtbl.surfaceType = fcQWindow_vtable_callback_surfaceType
  if not isNil(vtbl[].format):
    vtbl[].vtbl.format = fcQWindow_vtable_callback_format
  if not isNil(vtbl[].size):
    vtbl[].vtbl.size = fcQWindow_vtable_callback_size
  if not isNil(vtbl[].accessibleRoot):
    vtbl[].vtbl.accessibleRoot = fcQWindow_vtable_callback_accessibleRoot
  if not isNil(vtbl[].focusObject):
    vtbl[].vtbl.focusObject = fcQWindow_vtable_callback_focusObject
  if not isNil(vtbl[].exposeEvent):
    vtbl[].vtbl.exposeEvent = fcQWindow_vtable_callback_exposeEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQWindow_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQWindow_vtable_callback_paintEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQWindow_vtable_callback_moveEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQWindow_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQWindow_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQWindow_vtable_callback_showEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQWindow_vtable_callback_hideEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQWindow_vtable_callback_closeEvent
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQWindow_vtable_callback_event
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQWindow_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQWindow_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQWindow_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQWindow_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQWindow_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQWindow_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQWindow_vtable_callback_wheelEvent
  if not isNil(vtbl[].touchEvent):
    vtbl[].vtbl.touchEvent = fcQWindow_vtable_callback_touchEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQWindow_vtable_callback_tabletEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQWindow_vtable_callback_nativeEvent
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQWindow_vtable_callback_eventFilter
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQWindow_vtable_callback_timerEvent
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQWindow_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQWindow_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQWindow_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQWindow_vtable_callback_disconnectNotify
  let tmp = gen_qwindow_types.QWindow(h: fcQWindow_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), parent.h), owned: true)
  fcQWindow_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qwindow_types.QWindow,
    screen: gen_qscreen_types.QScreen,
    vtbl: ref QWindowVTable = nil): gen_qwindow_types.QWindow =
  let vtbl = if vtbl == nil: new QWindowVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QWindowVTable](fcQWindow_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQWindow_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQWindow_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQWindow_vtable_callback_metacall
  if not isNil(vtbl[].surfaceType):
    vtbl[].vtbl.surfaceType = fcQWindow_vtable_callback_surfaceType
  if not isNil(vtbl[].format):
    vtbl[].vtbl.format = fcQWindow_vtable_callback_format
  if not isNil(vtbl[].size):
    vtbl[].vtbl.size = fcQWindow_vtable_callback_size
  if not isNil(vtbl[].accessibleRoot):
    vtbl[].vtbl.accessibleRoot = fcQWindow_vtable_callback_accessibleRoot
  if not isNil(vtbl[].focusObject):
    vtbl[].vtbl.focusObject = fcQWindow_vtable_callback_focusObject
  if not isNil(vtbl[].exposeEvent):
    vtbl[].vtbl.exposeEvent = fcQWindow_vtable_callback_exposeEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQWindow_vtable_callback_resizeEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQWindow_vtable_callback_paintEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQWindow_vtable_callback_moveEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQWindow_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQWindow_vtable_callback_focusOutEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQWindow_vtable_callback_showEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQWindow_vtable_callback_hideEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQWindow_vtable_callback_closeEvent
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQWindow_vtable_callback_event
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQWindow_vtable_callback_keyPressEvent
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQWindow_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQWindow_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQWindow_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQWindow_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQWindow_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQWindow_vtable_callback_wheelEvent
  if not isNil(vtbl[].touchEvent):
    vtbl[].vtbl.touchEvent = fcQWindow_vtable_callback_touchEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQWindow_vtable_callback_tabletEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQWindow_vtable_callback_nativeEvent
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQWindow_vtable_callback_eventFilter
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQWindow_vtable_callback_timerEvent
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQWindow_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQWindow_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQWindow_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQWindow_vtable_callback_disconnectNotify
  let tmp = gen_qwindow_types.QWindow(h: fcQWindow_new3(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), screen.h), owned: true)
  fcQWindow_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQWindow_mvtbl = cQWindowVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQWindow()[])](self.fcQWindow_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  metaObject: fcQWindow_method_callback_metaObject,
  metacast: fcQWindow_method_callback_metacast,
  metacall: fcQWindow_method_callback_metacall,
  surfaceType: fcQWindow_method_callback_surfaceType,
  format: fcQWindow_method_callback_format,
  size: fcQWindow_method_callback_size,
  accessibleRoot: fcQWindow_method_callback_accessibleRoot,
  focusObject: fcQWindow_method_callback_focusObject,
  exposeEvent: fcQWindow_method_callback_exposeEvent,
  resizeEvent: fcQWindow_method_callback_resizeEvent,
  paintEvent: fcQWindow_method_callback_paintEvent,
  moveEvent: fcQWindow_method_callback_moveEvent,
  focusInEvent: fcQWindow_method_callback_focusInEvent,
  focusOutEvent: fcQWindow_method_callback_focusOutEvent,
  showEvent: fcQWindow_method_callback_showEvent,
  hideEvent: fcQWindow_method_callback_hideEvent,
  closeEvent: fcQWindow_method_callback_closeEvent,
  event: fcQWindow_method_callback_event,
  keyPressEvent: fcQWindow_method_callback_keyPressEvent,
  keyReleaseEvent: fcQWindow_method_callback_keyReleaseEvent,
  mousePressEvent: fcQWindow_method_callback_mousePressEvent,
  mouseReleaseEvent: fcQWindow_method_callback_mouseReleaseEvent,
  mouseDoubleClickEvent: fcQWindow_method_callback_mouseDoubleClickEvent,
  mouseMoveEvent: fcQWindow_method_callback_mouseMoveEvent,
  wheelEvent: fcQWindow_method_callback_wheelEvent,
  touchEvent: fcQWindow_method_callback_touchEvent,
  tabletEvent: fcQWindow_method_callback_tabletEvent,
  nativeEvent: fcQWindow_method_callback_nativeEvent,
  eventFilter: fcQWindow_method_callback_eventFilter,
  timerEvent: fcQWindow_method_callback_timerEvent,
  childEvent: fcQWindow_method_callback_childEvent,
  customEvent: fcQWindow_method_callback_customEvent,
  connectNotify: fcQWindow_method_callback_connectNotify,
  disconnectNotify: fcQWindow_method_callback_disconnectNotify,
)
proc create*(T: type gen_qwindow_types.QWindow,
    inst: VirtualQWindow) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQWindow_new(addr(cQWindow_mvtbl), csize_t(sizeof(pointer)))
  fcQWindow_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qwindow_types.QWindow,
    parent: gen_qwindow_types.QWindow,
    inst: VirtualQWindow) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQWindow_new2(addr(cQWindow_mvtbl), csize_t(sizeof(pointer)), parent.h)
  fcQWindow_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qwindow_types.QWindow,
    screen: gen_qscreen_types.QScreen,
    inst: VirtualQWindow) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQWindow_new3(addr(cQWindow_mvtbl), csize_t(sizeof(pointer)), screen.h)
  fcQWindow_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc staticMetaObject*(_: type gen_qwindow_types.QWindow): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWindow_staticMetaObject())
