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


{.compile("gen_qcamerazoomcontrol.cpp", QtMultimediaCFlags).}


import ./gen_qcamerazoomcontrol_types
export gen_qcamerazoomcontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qmediacontrol
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qmediacontrol

type cQCameraZoomControl*{.exportc: "QCameraZoomControl", incompleteStruct.} = object

proc fcQCameraZoomControl_metaObject(self: pointer): pointer {.importc: "QCameraZoomControl_metaObject".}
proc fcQCameraZoomControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraZoomControl_metacast".}
proc fcQCameraZoomControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraZoomControl_metacall".}
proc fcQCameraZoomControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraZoomControl_tr_s".}
proc fcQCameraZoomControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraZoomControl_trUtf8_s".}
proc fcQCameraZoomControl_maximumOpticalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_maximumOpticalZoom".}
proc fcQCameraZoomControl_maximumDigitalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_maximumDigitalZoom".}
proc fcQCameraZoomControl_requestedOpticalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_requestedOpticalZoom".}
proc fcQCameraZoomControl_requestedDigitalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_requestedDigitalZoom".}
proc fcQCameraZoomControl_currentOpticalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_currentOpticalZoom".}
proc fcQCameraZoomControl_currentDigitalZoom(self: pointer): float64 {.importc: "QCameraZoomControl_currentDigitalZoom".}
proc fcQCameraZoomControl_zoomTo(self: pointer, optical: float64, digital: float64): void {.importc: "QCameraZoomControl_zoomTo".}
proc fcQCameraZoomControl_maximumOpticalZoomChanged(self: pointer, param1: float64): void {.importc: "QCameraZoomControl_maximumOpticalZoomChanged".}
proc fcQCameraZoomControl_connect_maximumOpticalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, param1: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_maximumOpticalZoomChanged".}
proc fcQCameraZoomControl_maximumDigitalZoomChanged(self: pointer, param1: float64): void {.importc: "QCameraZoomControl_maximumDigitalZoomChanged".}
proc fcQCameraZoomControl_connect_maximumDigitalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, param1: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_maximumDigitalZoomChanged".}
proc fcQCameraZoomControl_requestedOpticalZoomChanged(self: pointer, opticalZoom: float64): void {.importc: "QCameraZoomControl_requestedOpticalZoomChanged".}
proc fcQCameraZoomControl_connect_requestedOpticalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, opticalZoom: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_requestedOpticalZoomChanged".}
proc fcQCameraZoomControl_requestedDigitalZoomChanged(self: pointer, digitalZoom: float64): void {.importc: "QCameraZoomControl_requestedDigitalZoomChanged".}
proc fcQCameraZoomControl_connect_requestedDigitalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, digitalZoom: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_requestedDigitalZoomChanged".}
proc fcQCameraZoomControl_currentOpticalZoomChanged(self: pointer, opticalZoom: float64): void {.importc: "QCameraZoomControl_currentOpticalZoomChanged".}
proc fcQCameraZoomControl_connect_currentOpticalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, opticalZoom: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_currentOpticalZoomChanged".}
proc fcQCameraZoomControl_currentDigitalZoomChanged(self: pointer, digitalZoom: float64): void {.importc: "QCameraZoomControl_currentDigitalZoomChanged".}
proc fcQCameraZoomControl_connect_currentDigitalZoomChanged(self: pointer, slot: int, callback: proc (slot: int, digitalZoom: float64) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraZoomControl_connect_currentDigitalZoomChanged".}
proc fcQCameraZoomControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraZoomControl_tr_s_c".}
proc fcQCameraZoomControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraZoomControl_tr_s_c_n".}
proc fcQCameraZoomControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraZoomControl_trUtf8_s_c".}
proc fcQCameraZoomControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraZoomControl_trUtf8_s_c_n".}
proc fcQCameraZoomControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraZoomControl_protectedbase_sender".}
proc fcQCameraZoomControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraZoomControl_protectedbase_senderSignalIndex".}
proc fcQCameraZoomControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraZoomControl_protectedbase_receivers".}
proc fcQCameraZoomControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraZoomControl_protectedbase_isSignalConnected".}
proc fcQCameraZoomControl_staticMetaObject(): pointer {.importc: "QCameraZoomControl_staticMetaObject".}
proc fcQCameraZoomControl_delete(self: pointer) {.importc: "QCameraZoomControl_delete".}

proc metaObject*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraZoomControl_metaObject(self.h))

proc metacast*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, param1: cstring): pointer =
  fcQCameraZoomControl_metacast(self.h, param1)

proc metacall*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraZoomControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring): string =
  let v_ms = fcQCameraZoomControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring): string =
  let v_ms = fcQCameraZoomControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc maximumOpticalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_maximumOpticalZoom(self.h)

proc maximumDigitalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_maximumDigitalZoom(self.h)

proc requestedOpticalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_requestedOpticalZoom(self.h)

proc requestedDigitalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_requestedDigitalZoom(self.h)

proc currentOpticalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_currentOpticalZoom(self.h)

proc currentDigitalZoom*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): float64 =
  fcQCameraZoomControl_currentDigitalZoom(self.h)

proc zoomTo*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, optical: float64, digital: float64): void =
  fcQCameraZoomControl_zoomTo(self.h, optical, digital)

proc maximumOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, param1: float64): void =
  fcQCameraZoomControl_maximumOpticalZoomChanged(self.h, param1)

type QCameraZoomControlmaximumOpticalZoomChangedSlot* = proc(param1: float64)
proc fcQCameraZoomControl_slot_callback_maximumOpticalZoomChanged(slot: int, param1: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlmaximumOpticalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = param1

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_maximumOpticalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlmaximumOpticalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMaximumOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlmaximumOpticalZoomChangedSlot) =
  var tmp = new QCameraZoomControlmaximumOpticalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_maximumOpticalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_maximumOpticalZoomChanged, fcQCameraZoomControl_slot_callback_maximumOpticalZoomChanged_release)

proc maximumDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, param1: float64): void =
  fcQCameraZoomControl_maximumDigitalZoomChanged(self.h, param1)

type QCameraZoomControlmaximumDigitalZoomChangedSlot* = proc(param1: float64)
proc fcQCameraZoomControl_slot_callback_maximumDigitalZoomChanged(slot: int, param1: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlmaximumDigitalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = param1

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_maximumDigitalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlmaximumDigitalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMaximumDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlmaximumDigitalZoomChangedSlot) =
  var tmp = new QCameraZoomControlmaximumDigitalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_maximumDigitalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_maximumDigitalZoomChanged, fcQCameraZoomControl_slot_callback_maximumDigitalZoomChanged_release)

proc requestedOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, opticalZoom: float64): void =
  fcQCameraZoomControl_requestedOpticalZoomChanged(self.h, opticalZoom)

type QCameraZoomControlrequestedOpticalZoomChangedSlot* = proc(opticalZoom: float64)
proc fcQCameraZoomControl_slot_callback_requestedOpticalZoomChanged(slot: int, opticalZoom: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlrequestedOpticalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = opticalZoom

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_requestedOpticalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlrequestedOpticalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRequestedOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlrequestedOpticalZoomChangedSlot) =
  var tmp = new QCameraZoomControlrequestedOpticalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_requestedOpticalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_requestedOpticalZoomChanged, fcQCameraZoomControl_slot_callback_requestedOpticalZoomChanged_release)

proc requestedDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, digitalZoom: float64): void =
  fcQCameraZoomControl_requestedDigitalZoomChanged(self.h, digitalZoom)

type QCameraZoomControlrequestedDigitalZoomChangedSlot* = proc(digitalZoom: float64)
proc fcQCameraZoomControl_slot_callback_requestedDigitalZoomChanged(slot: int, digitalZoom: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlrequestedDigitalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = digitalZoom

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_requestedDigitalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlrequestedDigitalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRequestedDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlrequestedDigitalZoomChangedSlot) =
  var tmp = new QCameraZoomControlrequestedDigitalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_requestedDigitalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_requestedDigitalZoomChanged, fcQCameraZoomControl_slot_callback_requestedDigitalZoomChanged_release)

proc currentOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, opticalZoom: float64): void =
  fcQCameraZoomControl_currentOpticalZoomChanged(self.h, opticalZoom)

type QCameraZoomControlcurrentOpticalZoomChangedSlot* = proc(opticalZoom: float64)
proc fcQCameraZoomControl_slot_callback_currentOpticalZoomChanged(slot: int, opticalZoom: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlcurrentOpticalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = opticalZoom

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_currentOpticalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlcurrentOpticalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCurrentOpticalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlcurrentOpticalZoomChangedSlot) =
  var tmp = new QCameraZoomControlcurrentOpticalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_currentOpticalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_currentOpticalZoomChanged, fcQCameraZoomControl_slot_callback_currentOpticalZoomChanged_release)

proc currentDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, digitalZoom: float64): void =
  fcQCameraZoomControl_currentDigitalZoomChanged(self.h, digitalZoom)

type QCameraZoomControlcurrentDigitalZoomChangedSlot* = proc(digitalZoom: float64)
proc fcQCameraZoomControl_slot_callback_currentDigitalZoomChanged(slot: int, digitalZoom: float64) {.cdecl.} =
  let nimfunc = cast[ptr QCameraZoomControlcurrentDigitalZoomChangedSlot](cast[pointer](slot))
  let slotval1 = digitalZoom

  nimfunc[](slotval1)

proc fcQCameraZoomControl_slot_callback_currentDigitalZoomChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraZoomControlcurrentDigitalZoomChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCurrentDigitalZoomChanged*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, slot: QCameraZoomControlcurrentDigitalZoomChangedSlot) =
  var tmp = new QCameraZoomControlcurrentDigitalZoomChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraZoomControl_connect_currentDigitalZoomChanged(self.h, cast[int](addr tmp[]), fcQCameraZoomControl_slot_callback_currentDigitalZoomChanged, fcQCameraZoomControl_slot_callback_currentDigitalZoomChanged_release)

proc tr*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraZoomControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraZoomControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraZoomControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraZoomControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraZoomControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl): cint =
  fcQCameraZoomControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, signal: cstring): cint =
  fcQCameraZoomControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraZoomControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcamerazoomcontrol_types.QCameraZoomControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraZoomControl_staticMetaObject())
proc delete*(self: gen_qcamerazoomcontrol_types.QCameraZoomControl) =
  fcQCameraZoomControl_delete(self.h)
