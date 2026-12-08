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


{.compile("gen_qstylehints.cpp", QtGuiCFlags).}


import ./gen_qstylehints_types
export gen_qstylehints_types

import
  ../QtCore/gen_qchar_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qaccessibilityhints_types
export
  gen_qchar_types,
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qaccessibilityhints_types

type cQStyleHints*{.exportc: "QStyleHints", incompleteStruct.} = object

proc fcQStyleHints_metaObject(self: pointer): pointer {.importc: "QStyleHints_metaObject".}
proc fcQStyleHints_metacast(self: pointer, param1: cstring): pointer {.importc: "QStyleHints_metacast".}
proc fcQStyleHints_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QStyleHints_metacall".}
proc fcQStyleHints_trS(s: cstring): struct_seaqt_string {.importc: "QStyleHints_tr_s".}
proc fcQStyleHints_setMouseDoubleClickInterval(self: pointer, mouseDoubleClickInterval: cint): void {.importc: "QStyleHints_setMouseDoubleClickInterval".}
proc fcQStyleHints_mouseDoubleClickInterval(self: pointer): cint {.importc: "QStyleHints_mouseDoubleClickInterval".}
proc fcQStyleHints_mouseDoubleClickDistance(self: pointer): cint {.importc: "QStyleHints_mouseDoubleClickDistance".}
proc fcQStyleHints_touchDoubleTapDistance(self: pointer): cint {.importc: "QStyleHints_touchDoubleTapDistance".}
proc fcQStyleHints_setMousePressAndHoldInterval(self: pointer, mousePressAndHoldInterval: cint): void {.importc: "QStyleHints_setMousePressAndHoldInterval".}
proc fcQStyleHints_mousePressAndHoldInterval(self: pointer): cint {.importc: "QStyleHints_mousePressAndHoldInterval".}
proc fcQStyleHints_setStartDragDistance(self: pointer, startDragDistance: cint): void {.importc: "QStyleHints_setStartDragDistance".}
proc fcQStyleHints_startDragDistance(self: pointer): cint {.importc: "QStyleHints_startDragDistance".}
proc fcQStyleHints_setStartDragTime(self: pointer, startDragTime: cint): void {.importc: "QStyleHints_setStartDragTime".}
proc fcQStyleHints_startDragTime(self: pointer): cint {.importc: "QStyleHints_startDragTime".}
proc fcQStyleHints_startDragVelocity(self: pointer): cint {.importc: "QStyleHints_startDragVelocity".}
proc fcQStyleHints_setKeyboardInputInterval(self: pointer, keyboardInputInterval: cint): void {.importc: "QStyleHints_setKeyboardInputInterval".}
proc fcQStyleHints_keyboardInputInterval(self: pointer): cint {.importc: "QStyleHints_keyboardInputInterval".}
proc fcQStyleHints_keyboardAutoRepeatRate(self: pointer): cint {.importc: "QStyleHints_keyboardAutoRepeatRate".}
proc fcQStyleHints_keyboardAutoRepeatRateF(self: pointer): float64 {.importc: "QStyleHints_keyboardAutoRepeatRateF".}
proc fcQStyleHints_setCursorFlashTime(self: pointer, cursorFlashTime: cint): void {.importc: "QStyleHints_setCursorFlashTime".}
proc fcQStyleHints_cursorFlashTime(self: pointer): cint {.importc: "QStyleHints_cursorFlashTime".}
proc fcQStyleHints_showIsFullScreen(self: pointer): bool {.importc: "QStyleHints_showIsFullScreen".}
proc fcQStyleHints_showIsMaximized(self: pointer): bool {.importc: "QStyleHints_showIsMaximized".}
proc fcQStyleHints_showShortcutsInContextMenus(self: pointer): bool {.importc: "QStyleHints_showShortcutsInContextMenus".}
proc fcQStyleHints_setShowShortcutsInContextMenus(self: pointer, showShortcutsInContextMenus: bool): void {.importc: "QStyleHints_setShowShortcutsInContextMenus".}
proc fcQStyleHints_contextMenuTrigger(self: pointer): cint {.importc: "QStyleHints_contextMenuTrigger".}
proc fcQStyleHints_setContextMenuTrigger(self: pointer, contextMenuTrigger: cint): void {.importc: "QStyleHints_setContextMenuTrigger".}
proc fcQStyleHints_menuSelectionWraps(self: pointer): bool {.importc: "QStyleHints_menuSelectionWraps".}
proc fcQStyleHints_passwordMaskDelay(self: pointer): cint {.importc: "QStyleHints_passwordMaskDelay".}
proc fcQStyleHints_passwordMaskCharacter(self: pointer): pointer {.importc: "QStyleHints_passwordMaskCharacter".}
proc fcQStyleHints_fontSmoothingGamma(self: pointer): float64 {.importc: "QStyleHints_fontSmoothingGamma".}
proc fcQStyleHints_useRtlExtensions(self: pointer): bool {.importc: "QStyleHints_useRtlExtensions".}
proc fcQStyleHints_setFocusOnTouchRelease(self: pointer): bool {.importc: "QStyleHints_setFocusOnTouchRelease".}
proc fcQStyleHints_tabFocusBehavior(self: pointer): cint {.importc: "QStyleHints_tabFocusBehavior".}
proc fcQStyleHints_setTabFocusBehavior(self: pointer, tabFocusBehavior: cint): void {.importc: "QStyleHints_setTabFocusBehavior".}
proc fcQStyleHints_singleClickActivation(self: pointer): bool {.importc: "QStyleHints_singleClickActivation".}
proc fcQStyleHints_useHoverEffects(self: pointer): bool {.importc: "QStyleHints_useHoverEffects".}
proc fcQStyleHints_setUseHoverEffects(self: pointer, useHoverEffects: bool): void {.importc: "QStyleHints_setUseHoverEffects".}
proc fcQStyleHints_wheelScrollLines(self: pointer): cint {.importc: "QStyleHints_wheelScrollLines".}
proc fcQStyleHints_setWheelScrollLines(self: pointer, scrollLines: cint): void {.importc: "QStyleHints_setWheelScrollLines".}
proc fcQStyleHints_setMouseQuickSelectionThreshold(self: pointer, threshold: cint): void {.importc: "QStyleHints_setMouseQuickSelectionThreshold".}
proc fcQStyleHints_mouseQuickSelectionThreshold(self: pointer): cint {.importc: "QStyleHints_mouseQuickSelectionThreshold".}
proc fcQStyleHints_colorScheme(self: pointer): cint {.importc: "QStyleHints_colorScheme".}
proc fcQStyleHints_setColorScheme(self: pointer, scheme: cint): void {.importc: "QStyleHints_setColorScheme".}
proc fcQStyleHints_unsetColorScheme(self: pointer): void {.importc: "QStyleHints_unsetColorScheme".}
proc fcQStyleHints_accessibility(self: pointer): pointer {.importc: "QStyleHints_accessibility".}
proc fcQStyleHints_toolTipWakeUpDelay(self: pointer): int64 {.importc: "QStyleHints_toolTipWakeUpDelay".}
proc fcQStyleHints_setToolTipWakeUpDelay(self: pointer, toolTipWakeUpDelay: int64): void {.importc: "QStyleHints_setToolTipWakeUpDelay".}
proc fcQStyleHints_toolTipWakeUpDelayAsMSec(self: pointer): cint {.importc: "QStyleHints_toolTipWakeUpDelayAsMSec".}
proc fcQStyleHints_cursorFlashTimeChanged(self: pointer, cursorFlashTime: cint): void {.importc: "QStyleHints_cursorFlashTimeChanged".}
proc fcQStyleHints_connect_cursorFlashTimeChanged(self: pointer, slot: int, callback: proc (slot: int, cursorFlashTime: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_cursorFlashTimeChanged".}
proc fcQStyleHints_keyboardInputIntervalChanged(self: pointer, keyboardInputInterval: cint): void {.importc: "QStyleHints_keyboardInputIntervalChanged".}
proc fcQStyleHints_connect_keyboardInputIntervalChanged(self: pointer, slot: int, callback: proc (slot: int, keyboardInputInterval: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_keyboardInputIntervalChanged".}
proc fcQStyleHints_mouseDoubleClickIntervalChanged(self: pointer, mouseDoubleClickInterval: cint): void {.importc: "QStyleHints_mouseDoubleClickIntervalChanged".}
proc fcQStyleHints_connect_mouseDoubleClickIntervalChanged(self: pointer, slot: int, callback: proc (slot: int, mouseDoubleClickInterval: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_mouseDoubleClickIntervalChanged".}
proc fcQStyleHints_mousePressAndHoldIntervalChanged(self: pointer, mousePressAndHoldInterval: cint): void {.importc: "QStyleHints_mousePressAndHoldIntervalChanged".}
proc fcQStyleHints_connect_mousePressAndHoldIntervalChanged(self: pointer, slot: int, callback: proc (slot: int, mousePressAndHoldInterval: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_mousePressAndHoldIntervalChanged".}
proc fcQStyleHints_startDragDistanceChanged(self: pointer, startDragDistance: cint): void {.importc: "QStyleHints_startDragDistanceChanged".}
proc fcQStyleHints_connect_startDragDistanceChanged(self: pointer, slot: int, callback: proc (slot: int, startDragDistance: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_startDragDistanceChanged".}
proc fcQStyleHints_startDragTimeChanged(self: pointer, startDragTime: cint): void {.importc: "QStyleHints_startDragTimeChanged".}
proc fcQStyleHints_connect_startDragTimeChanged(self: pointer, slot: int, callback: proc (slot: int, startDragTime: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_startDragTimeChanged".}
proc fcQStyleHints_tabFocusBehaviorChanged(self: pointer, tabFocusBehavior: cint): void {.importc: "QStyleHints_tabFocusBehaviorChanged".}
proc fcQStyleHints_connect_tabFocusBehaviorChanged(self: pointer, slot: int, callback: proc (slot: int, tabFocusBehavior: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_tabFocusBehaviorChanged".}
proc fcQStyleHints_useHoverEffectsChanged(self: pointer, useHoverEffects: bool): void {.importc: "QStyleHints_useHoverEffectsChanged".}
proc fcQStyleHints_connect_useHoverEffectsChanged(self: pointer, slot: int, callback: proc (slot: int, useHoverEffects: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_useHoverEffectsChanged".}
proc fcQStyleHints_showShortcutsInContextMenusChanged(self: pointer, param1: bool): void {.importc: "QStyleHints_showShortcutsInContextMenusChanged".}
proc fcQStyleHints_connect_showShortcutsInContextMenusChanged(self: pointer, slot: int, callback: proc (slot: int, param1: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_showShortcutsInContextMenusChanged".}
proc fcQStyleHints_contextMenuTriggerChanged(self: pointer, contextMenuTrigger: cint): void {.importc: "QStyleHints_contextMenuTriggerChanged".}
proc fcQStyleHints_connect_contextMenuTriggerChanged(self: pointer, slot: int, callback: proc (slot: int, contextMenuTrigger: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_contextMenuTriggerChanged".}
proc fcQStyleHints_wheelScrollLinesChanged(self: pointer, scrollLines: cint): void {.importc: "QStyleHints_wheelScrollLinesChanged".}
proc fcQStyleHints_connect_wheelScrollLinesChanged(self: pointer, slot: int, callback: proc (slot: int, scrollLines: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_wheelScrollLinesChanged".}
proc fcQStyleHints_mouseQuickSelectionThresholdChanged(self: pointer, threshold: cint): void {.importc: "QStyleHints_mouseQuickSelectionThresholdChanged".}
proc fcQStyleHints_connect_mouseQuickSelectionThresholdChanged(self: pointer, slot: int, callback: proc (slot: int, threshold: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_mouseQuickSelectionThresholdChanged".}
proc fcQStyleHints_colorSchemeChanged(self: pointer, colorScheme: cint): void {.importc: "QStyleHints_colorSchemeChanged".}
proc fcQStyleHints_connect_colorSchemeChanged(self: pointer, slot: int, callback: proc (slot: int, colorScheme: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_colorSchemeChanged".}
proc fcQStyleHints_toolTipWakeUpDelayChanged(self: pointer, toolTipWakeUpDelay: int64): void {.importc: "QStyleHints_toolTipWakeUpDelayChanged".}
proc fcQStyleHints_connect_toolTipWakeUpDelayChanged(self: pointer, slot: int, callback: proc (slot: int, toolTipWakeUpDelay: int64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_toolTipWakeUpDelayChanged".}
proc fcQStyleHints_toolTipWakeUpDelayAsMSecChanged(self: pointer, toolTipWakeUpDelay: cint): void {.importc: "QStyleHints_toolTipWakeUpDelayAsMSecChanged".}
proc fcQStyleHints_connect_toolTipWakeUpDelayAsMSecChanged(self: pointer, slot: int, callback: proc (slot: int, toolTipWakeUpDelay: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QStyleHints_connect_toolTipWakeUpDelayAsMSecChanged".}
proc fcQStyleHints_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QStyleHints_tr_s_c".}
proc fcQStyleHints_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QStyleHints_tr_s_c_n".}
proc fcQStyleHints_protectedbase_sender(self: pointer): pointer {.importc: "QStyleHints_protectedbase_sender".}
proc fcQStyleHints_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QStyleHints_protectedbase_senderSignalIndex".}
proc fcQStyleHints_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QStyleHints_protectedbase_receivers".}
proc fcQStyleHints_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QStyleHints_protectedbase_isSignalConnected".}
proc fcQStyleHints_staticMetaObject(): pointer {.importc: "QStyleHints_staticMetaObject".}
proc fcQStyleHints_delete(self: pointer) {.importc: "QStyleHints_delete".}

proc metaObject*(self: gen_qstylehints_types.QStyleHints): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQStyleHints_metaObject(self.h))

proc metacast*(self: gen_qstylehints_types.QStyleHints, param1: cstring): pointer =
  fcQStyleHints_metacast(self.h, param1)

proc metacall*(self: gen_qstylehints_types.QStyleHints, param1: cint, param2: cint, param3: pointer): cint =
  fcQStyleHints_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qstylehints_types.QStyleHints, s: cstring): string =
  let v_ms = fcQStyleHints_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setMouseDoubleClickInterval*(self: gen_qstylehints_types.QStyleHints, mouseDoubleClickInterval: cint): void =
  fcQStyleHints_setMouseDoubleClickInterval(self.h, mouseDoubleClickInterval)

proc mouseDoubleClickInterval*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_mouseDoubleClickInterval(self.h)

proc mouseDoubleClickDistance*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_mouseDoubleClickDistance(self.h)

proc touchDoubleTapDistance*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_touchDoubleTapDistance(self.h)

proc setMousePressAndHoldInterval*(self: gen_qstylehints_types.QStyleHints, mousePressAndHoldInterval: cint): void =
  fcQStyleHints_setMousePressAndHoldInterval(self.h, mousePressAndHoldInterval)

proc mousePressAndHoldInterval*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_mousePressAndHoldInterval(self.h)

proc setStartDragDistance*(self: gen_qstylehints_types.QStyleHints, startDragDistance: cint): void =
  fcQStyleHints_setStartDragDistance(self.h, startDragDistance)

proc startDragDistance*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_startDragDistance(self.h)

proc setStartDragTime*(self: gen_qstylehints_types.QStyleHints, startDragTime: cint): void =
  fcQStyleHints_setStartDragTime(self.h, startDragTime)

proc startDragTime*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_startDragTime(self.h)

proc startDragVelocity*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_startDragVelocity(self.h)

proc setKeyboardInputInterval*(self: gen_qstylehints_types.QStyleHints, keyboardInputInterval: cint): void =
  fcQStyleHints_setKeyboardInputInterval(self.h, keyboardInputInterval)

proc keyboardInputInterval*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_keyboardInputInterval(self.h)

proc keyboardAutoRepeatRate*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_keyboardAutoRepeatRate(self.h)

proc keyboardAutoRepeatRateF*(self: gen_qstylehints_types.QStyleHints): float64 =
  fcQStyleHints_keyboardAutoRepeatRateF(self.h)

proc setCursorFlashTime*(self: gen_qstylehints_types.QStyleHints, cursorFlashTime: cint): void =
  fcQStyleHints_setCursorFlashTime(self.h, cursorFlashTime)

proc cursorFlashTime*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_cursorFlashTime(self.h)

proc showIsFullScreen*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_showIsFullScreen(self.h)

proc showIsMaximized*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_showIsMaximized(self.h)

proc showShortcutsInContextMenus*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_showShortcutsInContextMenus(self.h)

proc setShowShortcutsInContextMenus*(self: gen_qstylehints_types.QStyleHints, showShortcutsInContextMenus: bool): void =
  fcQStyleHints_setShowShortcutsInContextMenus(self.h, showShortcutsInContextMenus)

proc contextMenuTrigger*(self: gen_qstylehints_types.QStyleHints): cint =
  cint(fcQStyleHints_contextMenuTrigger(self.h))

proc setContextMenuTrigger*(self: gen_qstylehints_types.QStyleHints, contextMenuTrigger: cint): void =
  fcQStyleHints_setContextMenuTrigger(self.h, cint(contextMenuTrigger))

proc menuSelectionWraps*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_menuSelectionWraps(self.h)

proc passwordMaskDelay*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_passwordMaskDelay(self.h)

proc passwordMaskCharacter*(self: gen_qstylehints_types.QStyleHints): gen_qchar_types.QChar =
  gen_qchar_types.QChar(h: fcQStyleHints_passwordMaskCharacter(self.h))

proc fontSmoothingGamma*(self: gen_qstylehints_types.QStyleHints): float64 =
  fcQStyleHints_fontSmoothingGamma(self.h)

proc useRtlExtensions*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_useRtlExtensions(self.h)

proc setFocusOnTouchRelease*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_setFocusOnTouchRelease(self.h)

proc tabFocusBehavior*(self: gen_qstylehints_types.QStyleHints): cint =
  cint(fcQStyleHints_tabFocusBehavior(self.h))

proc setTabFocusBehavior*(self: gen_qstylehints_types.QStyleHints, tabFocusBehavior: cint): void =
  fcQStyleHints_setTabFocusBehavior(self.h, cint(tabFocusBehavior))

proc singleClickActivation*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_singleClickActivation(self.h)

proc useHoverEffects*(self: gen_qstylehints_types.QStyleHints): bool =
  fcQStyleHints_useHoverEffects(self.h)

proc setUseHoverEffects*(self: gen_qstylehints_types.QStyleHints, useHoverEffects: bool): void =
  fcQStyleHints_setUseHoverEffects(self.h, useHoverEffects)

proc wheelScrollLines*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_wheelScrollLines(self.h)

proc setWheelScrollLines*(self: gen_qstylehints_types.QStyleHints, scrollLines: cint): void =
  fcQStyleHints_setWheelScrollLines(self.h, scrollLines)

proc setMouseQuickSelectionThreshold*(self: gen_qstylehints_types.QStyleHints, threshold: cint): void =
  fcQStyleHints_setMouseQuickSelectionThreshold(self.h, threshold)

proc mouseQuickSelectionThreshold*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_mouseQuickSelectionThreshold(self.h)

proc colorScheme*(self: gen_qstylehints_types.QStyleHints): cint =
  cint(fcQStyleHints_colorScheme(self.h))

proc setColorScheme*(self: gen_qstylehints_types.QStyleHints, scheme: cint): void =
  fcQStyleHints_setColorScheme(self.h, cint(scheme))

proc unsetColorScheme*(self: gen_qstylehints_types.QStyleHints): void =
  fcQStyleHints_unsetColorScheme(self.h)

proc accessibility*(self: gen_qstylehints_types.QStyleHints): gen_qaccessibilityhints_types.QAccessibilityHints =
  gen_qaccessibilityhints_types.QAccessibilityHints(h: fcQStyleHints_accessibility(self.h))

proc toolTipWakeUpDelay*(self: gen_qstylehints_types.QStyleHints): int64 =
  fcQStyleHints_toolTipWakeUpDelay(self.h)

proc setToolTipWakeUpDelay*(self: gen_qstylehints_types.QStyleHints, toolTipWakeUpDelay: int64): void =
  fcQStyleHints_setToolTipWakeUpDelay(self.h, toolTipWakeUpDelay)

proc toolTipWakeUpDelayAsMSec*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_toolTipWakeUpDelayAsMSec(self.h)

proc cursorFlashTimeChanged*(self: gen_qstylehints_types.QStyleHints, cursorFlashTime: cint): void =
  fcQStyleHints_cursorFlashTimeChanged(self.h, cursorFlashTime)

type QStyleHintscursorFlashTimeChangedSlot* = proc(cursorFlashTime: cint)
proc fcQStyleHints_slot_callback_cursorFlashTimeChanged(slot: int, cursorFlashTime: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintscursorFlashTimeChangedSlot](cast[pointer](slot))
  let slotval1 = cursorFlashTime

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_cursorFlashTimeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintscursorFlashTimeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCursorFlashTimeChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintscursorFlashTimeChangedSlot) =
  var tmp = new QStyleHintscursorFlashTimeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_cursorFlashTimeChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_cursorFlashTimeChanged, fcQStyleHints_slot_callback_cursorFlashTimeChanged_release)

proc keyboardInputIntervalChanged*(self: gen_qstylehints_types.QStyleHints, keyboardInputInterval: cint): void =
  fcQStyleHints_keyboardInputIntervalChanged(self.h, keyboardInputInterval)

type QStyleHintskeyboardInputIntervalChangedSlot* = proc(keyboardInputInterval: cint)
proc fcQStyleHints_slot_callback_keyboardInputIntervalChanged(slot: int, keyboardInputInterval: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintskeyboardInputIntervalChangedSlot](cast[pointer](slot))
  let slotval1 = keyboardInputInterval

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_keyboardInputIntervalChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintskeyboardInputIntervalChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onKeyboardInputIntervalChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintskeyboardInputIntervalChangedSlot) =
  var tmp = new QStyleHintskeyboardInputIntervalChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_keyboardInputIntervalChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_keyboardInputIntervalChanged, fcQStyleHints_slot_callback_keyboardInputIntervalChanged_release)

proc mouseDoubleClickIntervalChanged*(self: gen_qstylehints_types.QStyleHints, mouseDoubleClickInterval: cint): void =
  fcQStyleHints_mouseDoubleClickIntervalChanged(self.h, mouseDoubleClickInterval)

type QStyleHintsmouseDoubleClickIntervalChangedSlot* = proc(mouseDoubleClickInterval: cint)
proc fcQStyleHints_slot_callback_mouseDoubleClickIntervalChanged(slot: int, mouseDoubleClickInterval: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsmouseDoubleClickIntervalChangedSlot](cast[pointer](slot))
  let slotval1 = mouseDoubleClickInterval

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_mouseDoubleClickIntervalChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsmouseDoubleClickIntervalChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMouseDoubleClickIntervalChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsmouseDoubleClickIntervalChangedSlot) =
  var tmp = new QStyleHintsmouseDoubleClickIntervalChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_mouseDoubleClickIntervalChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_mouseDoubleClickIntervalChanged, fcQStyleHints_slot_callback_mouseDoubleClickIntervalChanged_release)

proc mousePressAndHoldIntervalChanged*(self: gen_qstylehints_types.QStyleHints, mousePressAndHoldInterval: cint): void =
  fcQStyleHints_mousePressAndHoldIntervalChanged(self.h, mousePressAndHoldInterval)

type QStyleHintsmousePressAndHoldIntervalChangedSlot* = proc(mousePressAndHoldInterval: cint)
proc fcQStyleHints_slot_callback_mousePressAndHoldIntervalChanged(slot: int, mousePressAndHoldInterval: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsmousePressAndHoldIntervalChangedSlot](cast[pointer](slot))
  let slotval1 = mousePressAndHoldInterval

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_mousePressAndHoldIntervalChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsmousePressAndHoldIntervalChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMousePressAndHoldIntervalChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsmousePressAndHoldIntervalChangedSlot) =
  var tmp = new QStyleHintsmousePressAndHoldIntervalChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_mousePressAndHoldIntervalChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_mousePressAndHoldIntervalChanged, fcQStyleHints_slot_callback_mousePressAndHoldIntervalChanged_release)

proc startDragDistanceChanged*(self: gen_qstylehints_types.QStyleHints, startDragDistance: cint): void =
  fcQStyleHints_startDragDistanceChanged(self.h, startDragDistance)

type QStyleHintsstartDragDistanceChangedSlot* = proc(startDragDistance: cint)
proc fcQStyleHints_slot_callback_startDragDistanceChanged(slot: int, startDragDistance: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsstartDragDistanceChangedSlot](cast[pointer](slot))
  let slotval1 = startDragDistance

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_startDragDistanceChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsstartDragDistanceChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onStartDragDistanceChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsstartDragDistanceChangedSlot) =
  var tmp = new QStyleHintsstartDragDistanceChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_startDragDistanceChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_startDragDistanceChanged, fcQStyleHints_slot_callback_startDragDistanceChanged_release)

proc startDragTimeChanged*(self: gen_qstylehints_types.QStyleHints, startDragTime: cint): void =
  fcQStyleHints_startDragTimeChanged(self.h, startDragTime)

type QStyleHintsstartDragTimeChangedSlot* = proc(startDragTime: cint)
proc fcQStyleHints_slot_callback_startDragTimeChanged(slot: int, startDragTime: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsstartDragTimeChangedSlot](cast[pointer](slot))
  let slotval1 = startDragTime

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_startDragTimeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsstartDragTimeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onStartDragTimeChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsstartDragTimeChangedSlot) =
  var tmp = new QStyleHintsstartDragTimeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_startDragTimeChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_startDragTimeChanged, fcQStyleHints_slot_callback_startDragTimeChanged_release)

proc tabFocusBehaviorChanged*(self: gen_qstylehints_types.QStyleHints, tabFocusBehavior: cint): void =
  fcQStyleHints_tabFocusBehaviorChanged(self.h, cint(tabFocusBehavior))

type QStyleHintstabFocusBehaviorChangedSlot* = proc(tabFocusBehavior: cint)
proc fcQStyleHints_slot_callback_tabFocusBehaviorChanged(slot: int, tabFocusBehavior: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintstabFocusBehaviorChangedSlot](cast[pointer](slot))
  let slotval1 = cint(tabFocusBehavior)

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_tabFocusBehaviorChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintstabFocusBehaviorChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onTabFocusBehaviorChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintstabFocusBehaviorChangedSlot) =
  var tmp = new QStyleHintstabFocusBehaviorChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_tabFocusBehaviorChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_tabFocusBehaviorChanged, fcQStyleHints_slot_callback_tabFocusBehaviorChanged_release)

proc useHoverEffectsChanged*(self: gen_qstylehints_types.QStyleHints, useHoverEffects: bool): void =
  fcQStyleHints_useHoverEffectsChanged(self.h, useHoverEffects)

type QStyleHintsuseHoverEffectsChangedSlot* = proc(useHoverEffects: bool)
proc fcQStyleHints_slot_callback_useHoverEffectsChanged(slot: int, useHoverEffects: bool) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsuseHoverEffectsChangedSlot](cast[pointer](slot))
  let slotval1 = useHoverEffects

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_useHoverEffectsChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsuseHoverEffectsChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUseHoverEffectsChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsuseHoverEffectsChangedSlot) =
  var tmp = new QStyleHintsuseHoverEffectsChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_useHoverEffectsChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_useHoverEffectsChanged, fcQStyleHints_slot_callback_useHoverEffectsChanged_release)

proc showShortcutsInContextMenusChanged*(self: gen_qstylehints_types.QStyleHints, param1: bool): void =
  fcQStyleHints_showShortcutsInContextMenusChanged(self.h, param1)

type QStyleHintsshowShortcutsInContextMenusChangedSlot* = proc(param1: bool)
proc fcQStyleHints_slot_callback_showShortcutsInContextMenusChanged(slot: int, param1: bool) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsshowShortcutsInContextMenusChangedSlot](cast[pointer](slot))
  let slotval1 = param1

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_showShortcutsInContextMenusChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsshowShortcutsInContextMenusChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onShowShortcutsInContextMenusChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsshowShortcutsInContextMenusChangedSlot) =
  var tmp = new QStyleHintsshowShortcutsInContextMenusChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_showShortcutsInContextMenusChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_showShortcutsInContextMenusChanged, fcQStyleHints_slot_callback_showShortcutsInContextMenusChanged_release)

proc contextMenuTriggerChanged*(self: gen_qstylehints_types.QStyleHints, contextMenuTrigger: cint): void =
  fcQStyleHints_contextMenuTriggerChanged(self.h, cint(contextMenuTrigger))

type QStyleHintscontextMenuTriggerChangedSlot* = proc(contextMenuTrigger: cint)
proc fcQStyleHints_slot_callback_contextMenuTriggerChanged(slot: int, contextMenuTrigger: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintscontextMenuTriggerChangedSlot](cast[pointer](slot))
  let slotval1 = cint(contextMenuTrigger)

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_contextMenuTriggerChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintscontextMenuTriggerChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onContextMenuTriggerChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintscontextMenuTriggerChangedSlot) =
  var tmp = new QStyleHintscontextMenuTriggerChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_contextMenuTriggerChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_contextMenuTriggerChanged, fcQStyleHints_slot_callback_contextMenuTriggerChanged_release)

proc wheelScrollLinesChanged*(self: gen_qstylehints_types.QStyleHints, scrollLines: cint): void =
  fcQStyleHints_wheelScrollLinesChanged(self.h, scrollLines)

type QStyleHintswheelScrollLinesChangedSlot* = proc(scrollLines: cint)
proc fcQStyleHints_slot_callback_wheelScrollLinesChanged(slot: int, scrollLines: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintswheelScrollLinesChangedSlot](cast[pointer](slot))
  let slotval1 = scrollLines

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_wheelScrollLinesChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintswheelScrollLinesChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onWheelScrollLinesChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintswheelScrollLinesChangedSlot) =
  var tmp = new QStyleHintswheelScrollLinesChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_wheelScrollLinesChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_wheelScrollLinesChanged, fcQStyleHints_slot_callback_wheelScrollLinesChanged_release)

proc mouseQuickSelectionThresholdChanged*(self: gen_qstylehints_types.QStyleHints, threshold: cint): void =
  fcQStyleHints_mouseQuickSelectionThresholdChanged(self.h, threshold)

type QStyleHintsmouseQuickSelectionThresholdChangedSlot* = proc(threshold: cint)
proc fcQStyleHints_slot_callback_mouseQuickSelectionThresholdChanged(slot: int, threshold: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintsmouseQuickSelectionThresholdChangedSlot](cast[pointer](slot))
  let slotval1 = threshold

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_mouseQuickSelectionThresholdChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintsmouseQuickSelectionThresholdChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMouseQuickSelectionThresholdChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintsmouseQuickSelectionThresholdChangedSlot) =
  var tmp = new QStyleHintsmouseQuickSelectionThresholdChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_mouseQuickSelectionThresholdChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_mouseQuickSelectionThresholdChanged, fcQStyleHints_slot_callback_mouseQuickSelectionThresholdChanged_release)

proc colorSchemeChanged*(self: gen_qstylehints_types.QStyleHints, colorScheme: cint): void =
  fcQStyleHints_colorSchemeChanged(self.h, cint(colorScheme))

type QStyleHintscolorSchemeChangedSlot* = proc(colorScheme: cint)
proc fcQStyleHints_slot_callback_colorSchemeChanged(slot: int, colorScheme: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintscolorSchemeChangedSlot](cast[pointer](slot))
  let slotval1 = cint(colorScheme)

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_colorSchemeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintscolorSchemeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onColorSchemeChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintscolorSchemeChangedSlot) =
  var tmp = new QStyleHintscolorSchemeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_colorSchemeChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_colorSchemeChanged, fcQStyleHints_slot_callback_colorSchemeChanged_release)

proc toolTipWakeUpDelayChanged*(self: gen_qstylehints_types.QStyleHints, toolTipWakeUpDelay: int64): void =
  fcQStyleHints_toolTipWakeUpDelayChanged(self.h, toolTipWakeUpDelay)

type QStyleHintstoolTipWakeUpDelayChangedSlot* = proc(toolTipWakeUpDelay: int64)
proc fcQStyleHints_slot_callback_toolTipWakeUpDelayChanged(slot: int, toolTipWakeUpDelay: int64) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintstoolTipWakeUpDelayChangedSlot](cast[pointer](slot))
  let slotval1 = toolTipWakeUpDelay

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_toolTipWakeUpDelayChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintstoolTipWakeUpDelayChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onToolTipWakeUpDelayChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintstoolTipWakeUpDelayChangedSlot) =
  var tmp = new QStyleHintstoolTipWakeUpDelayChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_toolTipWakeUpDelayChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_toolTipWakeUpDelayChanged, fcQStyleHints_slot_callback_toolTipWakeUpDelayChanged_release)

proc toolTipWakeUpDelayAsMSecChanged*(self: gen_qstylehints_types.QStyleHints, toolTipWakeUpDelay: cint): void =
  fcQStyleHints_toolTipWakeUpDelayAsMSecChanged(self.h, toolTipWakeUpDelay)

type QStyleHintstoolTipWakeUpDelayAsMSecChangedSlot* = proc(toolTipWakeUpDelay: cint)
proc fcQStyleHints_slot_callback_toolTipWakeUpDelayAsMSecChanged(slot: int, toolTipWakeUpDelay: cint) {.cdecl.} =
  let nimfunc = cast[ptr QStyleHintstoolTipWakeUpDelayAsMSecChangedSlot](cast[pointer](slot))
  let slotval1 = toolTipWakeUpDelay

  nimfunc[](slotval1)

proc fcQStyleHints_slot_callback_toolTipWakeUpDelayAsMSecChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QStyleHintstoolTipWakeUpDelayAsMSecChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onToolTipWakeUpDelayAsMSecChanged*(self: gen_qstylehints_types.QStyleHints, slot: QStyleHintstoolTipWakeUpDelayAsMSecChangedSlot) =
  var tmp = new QStyleHintstoolTipWakeUpDelayAsMSecChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQStyleHints_connect_toolTipWakeUpDelayAsMSecChanged(self.h, cast[int](addr tmp[]), fcQStyleHints_slot_callback_toolTipWakeUpDelayAsMSecChanged, fcQStyleHints_slot_callback_toolTipWakeUpDelayAsMSecChanged_release)

proc tr*(_: type gen_qstylehints_types.QStyleHints, s: cstring, c: cstring): string =
  let v_ms = fcQStyleHints_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qstylehints_types.QStyleHints, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQStyleHints_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qstylehints_types.QStyleHints): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQStyleHints_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qstylehints_types.QStyleHints): cint =
  fcQStyleHints_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qstylehints_types.QStyleHints, signal: cstring): cint =
  fcQStyleHints_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qstylehints_types.QStyleHints, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQStyleHints_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qstylehints_types.QStyleHints): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQStyleHints_staticMetaObject())
proc delete*(self: gen_qstylehints_types.QStyleHints) =
  fcQStyleHints_delete(self.h)
