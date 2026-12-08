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


{.compile("gen_qcameralockscontrol.cpp", QtMultimediaCFlags).}


import ./gen_qcameralockscontrol_types
export gen_qcameralockscontrol_types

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

type cQCameraLocksControl*{.exportc: "QCameraLocksControl", incompleteStruct.} = object

proc fcQCameraLocksControl_metaObject(self: pointer): pointer {.importc: "QCameraLocksControl_metaObject".}
proc fcQCameraLocksControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraLocksControl_metacast".}
proc fcQCameraLocksControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraLocksControl_metacall".}
proc fcQCameraLocksControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraLocksControl_tr_s".}
proc fcQCameraLocksControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraLocksControl_trUtf8_s".}
proc fcQCameraLocksControl_supportedLocks(self: pointer): cint {.importc: "QCameraLocksControl_supportedLocks".}
proc fcQCameraLocksControl_lockStatus(self: pointer, lock: cint): cint {.importc: "QCameraLocksControl_lockStatus".}
proc fcQCameraLocksControl_searchAndLock(self: pointer, locks: cint): void {.importc: "QCameraLocksControl_searchAndLock".}
proc fcQCameraLocksControl_unlock(self: pointer, locks: cint): void {.importc: "QCameraLocksControl_unlock".}
proc fcQCameraLocksControl_lockStatusChanged(self: pointer, typeVal: cint, status: cint, reason: cint): void {.importc: "QCameraLocksControl_lockStatusChanged".}
proc fcQCameraLocksControl_connect_lockStatusChanged(self: pointer, slot: int, callback: proc (slot: int, typeVal: cint, status: cint, reason: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraLocksControl_connect_lockStatusChanged".}
proc fcQCameraLocksControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraLocksControl_tr_s_c".}
proc fcQCameraLocksControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraLocksControl_tr_s_c_n".}
proc fcQCameraLocksControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraLocksControl_trUtf8_s_c".}
proc fcQCameraLocksControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraLocksControl_trUtf8_s_c_n".}
proc fcQCameraLocksControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraLocksControl_protectedbase_sender".}
proc fcQCameraLocksControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraLocksControl_protectedbase_senderSignalIndex".}
proc fcQCameraLocksControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraLocksControl_protectedbase_receivers".}
proc fcQCameraLocksControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraLocksControl_protectedbase_isSignalConnected".}
proc fcQCameraLocksControl_staticMetaObject(): pointer {.importc: "QCameraLocksControl_staticMetaObject".}
proc fcQCameraLocksControl_delete(self: pointer) {.importc: "QCameraLocksControl_delete".}

proc metaObject*(self: gen_qcameralockscontrol_types.QCameraLocksControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraLocksControl_metaObject(self.h))

proc metacast*(self: gen_qcameralockscontrol_types.QCameraLocksControl, param1: cstring): pointer =
  fcQCameraLocksControl_metacast(self.h, param1)

proc metacall*(self: gen_qcameralockscontrol_types.QCameraLocksControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraLocksControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring): string =
  let v_ms = fcQCameraLocksControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring): string =
  let v_ms = fcQCameraLocksControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedLocks*(self: gen_qcameralockscontrol_types.QCameraLocksControl): cint =
  cint(fcQCameraLocksControl_supportedLocks(self.h))

proc lockStatus*(self: gen_qcameralockscontrol_types.QCameraLocksControl, lock: cint): cint =
  cint(fcQCameraLocksControl_lockStatus(self.h, cint(lock)))

proc searchAndLock*(self: gen_qcameralockscontrol_types.QCameraLocksControl, locks: cint): void =
  fcQCameraLocksControl_searchAndLock(self.h, cint(locks))

proc unlock*(self: gen_qcameralockscontrol_types.QCameraLocksControl, locks: cint): void =
  fcQCameraLocksControl_unlock(self.h, cint(locks))

proc lockStatusChanged*(self: gen_qcameralockscontrol_types.QCameraLocksControl, typeVal: cint, status: cint, reason: cint): void =
  fcQCameraLocksControl_lockStatusChanged(self.h, cint(typeVal), cint(status), cint(reason))

type QCameraLocksControllockStatusChangedSlot* = proc(typeVal: cint, status: cint, reason: cint)
proc fcQCameraLocksControl_slot_callback_lockStatusChanged(slot: int, typeVal: cint, status: cint, reason: cint) {.cdecl.} =
  let nimfunc = cast[ptr QCameraLocksControllockStatusChangedSlot](cast[pointer](slot))
  let slotval1 = cint(typeVal)

  let slotval2 = cint(status)

  let slotval3 = cint(reason)

  nimfunc[](slotval1, slotval2, slotval3)

proc fcQCameraLocksControl_slot_callback_lockStatusChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraLocksControllockStatusChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onLockStatusChanged*(self: gen_qcameralockscontrol_types.QCameraLocksControl, slot: QCameraLocksControllockStatusChangedSlot) =
  var tmp = new QCameraLocksControllockStatusChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraLocksControl_connect_lockStatusChanged(self.h, cast[int](addr tmp[]), fcQCameraLocksControl_slot_callback_lockStatusChanged, fcQCameraLocksControl_slot_callback_lockStatusChanged_release)

proc tr*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraLocksControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraLocksControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraLocksControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameralockscontrol_types.QCameraLocksControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraLocksControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcameralockscontrol_types.QCameraLocksControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraLocksControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcameralockscontrol_types.QCameraLocksControl): cint =
  fcQCameraLocksControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcameralockscontrol_types.QCameraLocksControl, signal: cstring): cint =
  fcQCameraLocksControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcameralockscontrol_types.QCameraLocksControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraLocksControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcameralockscontrol_types.QCameraLocksControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraLocksControl_staticMetaObject())
proc delete*(self: gen_qcameralockscontrol_types.QCameraLocksControl) =
  fcQCameraLocksControl_delete(self.h)
