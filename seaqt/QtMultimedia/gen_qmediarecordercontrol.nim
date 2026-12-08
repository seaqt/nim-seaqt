import ./qtmultimedia_pkg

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


{.compile("gen_qmediarecordercontrol.cpp", QtMultimediaCFlags).}


import ./gen_qmediarecordercontrol_types
export gen_qmediarecordercontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qurl_types,
  ./gen_qmediacontrol
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qurl_types,
  gen_qmediacontrol

type cQMediaRecorderControl*{.exportc: "QMediaRecorderControl", incompleteStruct.} = object

proc fcQMediaRecorderControl_metaObject(self: pointer): pointer {.importc: "QMediaRecorderControl_metaObject".}
proc fcQMediaRecorderControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QMediaRecorderControl_metacast".}
proc fcQMediaRecorderControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QMediaRecorderControl_metacall".}
proc fcQMediaRecorderControl_trS(s: cstring): struct_seaqt_string {.importc: "QMediaRecorderControl_tr_s".}
proc fcQMediaRecorderControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QMediaRecorderControl_trUtf8_s".}
proc fcQMediaRecorderControl_outputLocation(self: pointer): pointer {.importc: "QMediaRecorderControl_outputLocation".}
proc fcQMediaRecorderControl_setOutputLocation(self: pointer, location: pointer): bool {.importc: "QMediaRecorderControl_setOutputLocation".}
proc fcQMediaRecorderControl_state(self: pointer): cint {.importc: "QMediaRecorderControl_state".}
proc fcQMediaRecorderControl_status(self: pointer): cint {.importc: "QMediaRecorderControl_status".}
proc fcQMediaRecorderControl_duration(self: pointer): clonglong {.importc: "QMediaRecorderControl_duration".}
proc fcQMediaRecorderControl_isMuted(self: pointer): bool {.importc: "QMediaRecorderControl_isMuted".}
proc fcQMediaRecorderControl_volume(self: pointer): float64 {.importc: "QMediaRecorderControl_volume".}
proc fcQMediaRecorderControl_applySettings(self: pointer): void {.importc: "QMediaRecorderControl_applySettings".}
proc fcQMediaRecorderControl_stateChanged(self: pointer, state: cint): void {.importc: "QMediaRecorderControl_stateChanged".}
proc fcQMediaRecorderControl_connect_stateChanged(self: pointer, slot: int, callback: proc (slot: int, state: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_stateChanged".}
proc fcQMediaRecorderControl_statusChanged(self: pointer, status: cint): void {.importc: "QMediaRecorderControl_statusChanged".}
proc fcQMediaRecorderControl_connect_statusChanged(self: pointer, slot: int, callback: proc (slot: int, status: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_statusChanged".}
proc fcQMediaRecorderControl_durationChanged(self: pointer, position: clonglong): void {.importc: "QMediaRecorderControl_durationChanged".}
proc fcQMediaRecorderControl_connect_durationChanged(self: pointer, slot: int, callback: proc (slot: int, position: clonglong) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_durationChanged".}
proc fcQMediaRecorderControl_mutedChanged(self: pointer, muted: bool): void {.importc: "QMediaRecorderControl_mutedChanged".}
proc fcQMediaRecorderControl_connect_mutedChanged(self: pointer, slot: int, callback: proc (slot: int, muted: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_mutedChanged".}
proc fcQMediaRecorderControl_volumeChanged(self: pointer, volume: float64): void {.importc: "QMediaRecorderControl_volumeChanged".}
proc fcQMediaRecorderControl_connect_volumeChanged(self: pointer, slot: int, callback: proc (slot: int, volume: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_volumeChanged".}
proc fcQMediaRecorderControl_actualLocationChanged(self: pointer, location: pointer): void {.importc: "QMediaRecorderControl_actualLocationChanged".}
proc fcQMediaRecorderControl_connect_actualLocationChanged(self: pointer, slot: int, callback: proc (slot: int, location: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_actualLocationChanged".}
proc fcQMediaRecorderControl_error(self: pointer, error: cint, errorString: struct_seaqt_string): void {.importc: "QMediaRecorderControl_error".}
proc fcQMediaRecorderControl_connect_error(self: pointer, slot: int, callback: proc (slot: int, error: cint, errorString: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaRecorderControl_connect_error".}
proc fcQMediaRecorderControl_setState(self: pointer, state: cint): void {.importc: "QMediaRecorderControl_setState".}
proc fcQMediaRecorderControl_setMuted(self: pointer, muted: bool): void {.importc: "QMediaRecorderControl_setMuted".}
proc fcQMediaRecorderControl_setVolume(self: pointer, volume: float64): void {.importc: "QMediaRecorderControl_setVolume".}
proc fcQMediaRecorderControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaRecorderControl_tr_s_c".}
proc fcQMediaRecorderControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaRecorderControl_tr_s_c_n".}
proc fcQMediaRecorderControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaRecorderControl_trUtf8_s_c".}
proc fcQMediaRecorderControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaRecorderControl_trUtf8_s_c_n".}
proc fcQMediaRecorderControl_protectedbase_sender(self: pointer): pointer {.importc: "QMediaRecorderControl_protectedbase_sender".}
proc fcQMediaRecorderControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QMediaRecorderControl_protectedbase_senderSignalIndex".}
proc fcQMediaRecorderControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QMediaRecorderControl_protectedbase_receivers".}
proc fcQMediaRecorderControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QMediaRecorderControl_protectedbase_isSignalConnected".}
proc fcQMediaRecorderControl_staticMetaObject(): pointer {.importc: "QMediaRecorderControl_staticMetaObject".}
proc fcQMediaRecorderControl_delete(self: pointer) {.importc: "QMediaRecorderControl_delete".}

proc metaObject*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaRecorderControl_metaObject(self.h))

proc metacast*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, param1: cstring): pointer =
  fcQMediaRecorderControl_metacast(self.h, param1)

proc metacall*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQMediaRecorderControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring): string =
  let v_ms = fcQMediaRecorderControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring): string =
  let v_ms = fcQMediaRecorderControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc outputLocation*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQMediaRecorderControl_outputLocation(self.h))

proc setOutputLocation*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, location: gen_qurl_types.QUrl): bool =
  fcQMediaRecorderControl_setOutputLocation(self.h, location.h)

proc state*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): cint =
  cint(fcQMediaRecorderControl_state(self.h))

proc status*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): cint =
  cint(fcQMediaRecorderControl_status(self.h))

proc duration*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): clonglong =
  fcQMediaRecorderControl_duration(self.h)

proc isMuted*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): bool =
  fcQMediaRecorderControl_isMuted(self.h)

proc volume*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): float64 =
  fcQMediaRecorderControl_volume(self.h)

proc applySettings*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): void =
  fcQMediaRecorderControl_applySettings(self.h)

proc stateChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, state: cint): void =
  fcQMediaRecorderControl_stateChanged(self.h, cint(state))

type QMediaRecorderControlstateChangedSlot* = proc(state: cint)
proc fcQMediaRecorderControl_slot_callback_stateChanged(slot: int, state: cint) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlstateChangedSlot](cast[pointer](slot))
  let slotval1 = cint(state)

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_stateChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlstateChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onStateChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlstateChangedSlot) =
  var tmp = new QMediaRecorderControlstateChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_stateChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_stateChanged, fcQMediaRecorderControl_slot_callback_stateChanged_release)

proc statusChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, status: cint): void =
  fcQMediaRecorderControl_statusChanged(self.h, cint(status))

type QMediaRecorderControlstatusChangedSlot* = proc(status: cint)
proc fcQMediaRecorderControl_slot_callback_statusChanged(slot: int, status: cint) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlstatusChangedSlot](cast[pointer](slot))
  let slotval1 = cint(status)

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_statusChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlstatusChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onStatusChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlstatusChangedSlot) =
  var tmp = new QMediaRecorderControlstatusChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_statusChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_statusChanged, fcQMediaRecorderControl_slot_callback_statusChanged_release)

proc durationChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, position: clonglong): void =
  fcQMediaRecorderControl_durationChanged(self.h, position)

type QMediaRecorderControldurationChangedSlot* = proc(position: clonglong)
proc fcQMediaRecorderControl_slot_callback_durationChanged(slot: int, position: clonglong) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControldurationChangedSlot](cast[pointer](slot))
  let slotval1 = position

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_durationChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControldurationChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onDurationChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControldurationChangedSlot) =
  var tmp = new QMediaRecorderControldurationChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_durationChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_durationChanged, fcQMediaRecorderControl_slot_callback_durationChanged_release)

proc mutedChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, muted: bool): void =
  fcQMediaRecorderControl_mutedChanged(self.h, muted)

type QMediaRecorderControlmutedChangedSlot* = proc(muted: bool)
proc fcQMediaRecorderControl_slot_callback_mutedChanged(slot: int, muted: bool) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlmutedChangedSlot](cast[pointer](slot))
  let slotval1 = muted

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_mutedChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlmutedChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMutedChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlmutedChangedSlot) =
  var tmp = new QMediaRecorderControlmutedChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_mutedChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_mutedChanged, fcQMediaRecorderControl_slot_callback_mutedChanged_release)

proc volumeChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, volume: float64): void =
  fcQMediaRecorderControl_volumeChanged(self.h, volume)

type QMediaRecorderControlvolumeChangedSlot* = proc(volume: float64)
proc fcQMediaRecorderControl_slot_callback_volumeChanged(slot: int, volume: float64) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlvolumeChangedSlot](cast[pointer](slot))
  let slotval1 = volume

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_volumeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlvolumeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onVolumeChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlvolumeChangedSlot) =
  var tmp = new QMediaRecorderControlvolumeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_volumeChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_volumeChanged, fcQMediaRecorderControl_slot_callback_volumeChanged_release)

proc actualLocationChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, location: gen_qurl_types.QUrl): void =
  fcQMediaRecorderControl_actualLocationChanged(self.h, location.h)

type QMediaRecorderControlactualLocationChangedSlot* = proc(location: gen_qurl_types.QUrl)
proc fcQMediaRecorderControl_slot_callback_actualLocationChanged(slot: int, location: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlactualLocationChangedSlot](cast[pointer](slot))
  let slotval1 = gen_qurl_types.QUrl(h: location)

  nimfunc[](slotval1)

proc fcQMediaRecorderControl_slot_callback_actualLocationChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlactualLocationChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActualLocationChanged*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlactualLocationChangedSlot) =
  var tmp = new QMediaRecorderControlactualLocationChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_actualLocationChanged(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_actualLocationChanged, fcQMediaRecorderControl_slot_callback_actualLocationChanged_release)

proc error*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, error: cint, errorString: openArray[char]): void =
  fcQMediaRecorderControl_error(self.h, error, struct_seaqt_string(data: if len(errorString) > 0: addr errorString[0] else: nil, len: csize_t(len(errorString))))

type QMediaRecorderControlerrorSlot* = proc(error: cint, errorString: openArray[char])
proc fcQMediaRecorderControl_slot_callback_error(slot: int, error: cint, errorString: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QMediaRecorderControlerrorSlot](cast[pointer](slot))
  let slotval1 = error

  let verrorString_ms = errorString
  let verrorStringx_ret = string.fromBytes(verrorString_ms)
  c_free(verrorString_ms.data)
  let slotval2 = verrorStringx_ret

  nimfunc[](slotval1, slotval2)

proc fcQMediaRecorderControl_slot_callback_error_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaRecorderControlerrorSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onError*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, slot: QMediaRecorderControlerrorSlot) =
  var tmp = new QMediaRecorderControlerrorSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaRecorderControl_connect_error(self.h, cast[int](addr tmp[]), fcQMediaRecorderControl_slot_callback_error, fcQMediaRecorderControl_slot_callback_error_release)

proc setState*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, state: cint): void =
  fcQMediaRecorderControl_setState(self.h, cint(state))

proc setMuted*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, muted: bool): void =
  fcQMediaRecorderControl_setMuted(self.h, muted)

proc setVolume*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, volume: float64): void =
  fcQMediaRecorderControl_setVolume(self.h, volume)

proc tr*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaRecorderControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaRecorderControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaRecorderControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaRecorderControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQMediaRecorderControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl): cint =
  fcQMediaRecorderControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, signal: cstring): cint =
  fcQMediaRecorderControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQMediaRecorderControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qmediarecordercontrol_types.QMediaRecorderControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaRecorderControl_staticMetaObject())
proc delete*(self: gen_qmediarecordercontrol_types.QMediaRecorderControl) =
  fcQMediaRecorderControl_delete(self.h)
