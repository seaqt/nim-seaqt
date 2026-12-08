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


{.compile("gen_qmediaavailabilitycontrol.cpp", QtMultimediaCFlags).}


import ./gen_qmediaavailabilitycontrol_types
export gen_qmediaavailabilitycontrol_types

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

type cQMediaAvailabilityControl*{.exportc: "QMediaAvailabilityControl", incompleteStruct.} = object

proc fcQMediaAvailabilityControl_metaObject(self: pointer): pointer {.importc: "QMediaAvailabilityControl_metaObject".}
proc fcQMediaAvailabilityControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QMediaAvailabilityControl_metacast".}
proc fcQMediaAvailabilityControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QMediaAvailabilityControl_metacall".}
proc fcQMediaAvailabilityControl_trS(s: cstring): struct_seaqt_string {.importc: "QMediaAvailabilityControl_tr_s".}
proc fcQMediaAvailabilityControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QMediaAvailabilityControl_trUtf8_s".}
proc fcQMediaAvailabilityControl_availability(self: pointer): cint {.importc: "QMediaAvailabilityControl_availability".}
proc fcQMediaAvailabilityControl_availabilityChanged(self: pointer, availability: cint): void {.importc: "QMediaAvailabilityControl_availabilityChanged".}
proc fcQMediaAvailabilityControl_connect_availabilityChanged(self: pointer, slot: int, callback: proc (slot: int, availability: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QMediaAvailabilityControl_connect_availabilityChanged".}
proc fcQMediaAvailabilityControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaAvailabilityControl_tr_s_c".}
proc fcQMediaAvailabilityControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaAvailabilityControl_tr_s_c_n".}
proc fcQMediaAvailabilityControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaAvailabilityControl_trUtf8_s_c".}
proc fcQMediaAvailabilityControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaAvailabilityControl_trUtf8_s_c_n".}
proc fcQMediaAvailabilityControl_protectedbase_sender(self: pointer): pointer {.importc: "QMediaAvailabilityControl_protectedbase_sender".}
proc fcQMediaAvailabilityControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QMediaAvailabilityControl_protectedbase_senderSignalIndex".}
proc fcQMediaAvailabilityControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QMediaAvailabilityControl_protectedbase_receivers".}
proc fcQMediaAvailabilityControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QMediaAvailabilityControl_protectedbase_isSignalConnected".}
proc fcQMediaAvailabilityControl_staticMetaObject(): pointer {.importc: "QMediaAvailabilityControl_staticMetaObject".}
proc fcQMediaAvailabilityControl_delete(self: pointer) {.importc: "QMediaAvailabilityControl_delete".}

proc metaObject*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaAvailabilityControl_metaObject(self.h))

proc metacast*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, param1: cstring): pointer =
  fcQMediaAvailabilityControl_metacast(self.h, param1)

proc metacall*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQMediaAvailabilityControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring): string =
  let v_ms = fcQMediaAvailabilityControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring): string =
  let v_ms = fcQMediaAvailabilityControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc availability*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl): cint =
  cint(fcQMediaAvailabilityControl_availability(self.h))

proc availabilityChanged*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, availability: cint): void =
  fcQMediaAvailabilityControl_availabilityChanged(self.h, cint(availability))

type QMediaAvailabilityControlavailabilityChangedSlot* = proc(availability: cint)
proc fcQMediaAvailabilityControl_slot_callback_availabilityChanged(slot: int, availability: cint) {.cdecl.} =
  let nimfunc = cast[ptr QMediaAvailabilityControlavailabilityChangedSlot](cast[pointer](slot))
  let slotval1 = cint(availability)

  nimfunc[](slotval1)

proc fcQMediaAvailabilityControl_slot_callback_availabilityChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QMediaAvailabilityControlavailabilityChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onAvailabilityChanged*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, slot: QMediaAvailabilityControlavailabilityChangedSlot) =
  var tmp = new QMediaAvailabilityControlavailabilityChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQMediaAvailabilityControl_connect_availabilityChanged(self.h, cast[int](addr tmp[]), fcQMediaAvailabilityControl_slot_callback_availabilityChanged, fcQMediaAvailabilityControl_slot_callback_availabilityChanged_release)

proc tr*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaAvailabilityControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaAvailabilityControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaAvailabilityControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaAvailabilityControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQMediaAvailabilityControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl): cint =
  fcQMediaAvailabilityControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, signal: cstring): cint =
  fcQMediaAvailabilityControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQMediaAvailabilityControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaAvailabilityControl_staticMetaObject())
proc delete*(self: gen_qmediaavailabilitycontrol_types.QMediaAvailabilityControl) =
  fcQMediaAvailabilityControl_delete(self.h)
