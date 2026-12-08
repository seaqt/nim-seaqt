import ./qtcore_pkg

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


{.compile("gen_qabstractstate.cpp", QtCoreCFlags).}


import ./gen_qabstractstate_types
export gen_qabstractstate_types

import
  ./gen_qmetaobject_types,
  ./gen_qobject,
  ./gen_qobjectdefs_types,
  ./gen_qstate_types,
  ./gen_qstatemachine_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qstate_types,
  gen_qstatemachine_types

type cQAbstractState*{.exportc: "QAbstractState", incompleteStruct.} = object

proc fcQAbstractState_metaObject(self: pointer): pointer {.importc: "QAbstractState_metaObject".}
proc fcQAbstractState_metacast(self: pointer, param1: cstring): pointer {.importc: "QAbstractState_metacast".}
proc fcQAbstractState_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAbstractState_metacall".}
proc fcQAbstractState_trS(s: cstring): struct_seaqt_string {.importc: "QAbstractState_tr_s".}
proc fcQAbstractState_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QAbstractState_trUtf8_s".}
proc fcQAbstractState_parentState(self: pointer): pointer {.importc: "QAbstractState_parentState".}
proc fcQAbstractState_machine(self: pointer): pointer {.importc: "QAbstractState_machine".}
proc fcQAbstractState_active(self: pointer): bool {.importc: "QAbstractState_active".}
proc fcQAbstractState_activeChanged(self: pointer, active: bool): void {.importc: "QAbstractState_activeChanged".}
proc fcQAbstractState_connect_activeChanged(self: pointer, slot: int, callback: proc (slot: int, active: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractState_connect_activeChanged".}
proc fcQAbstractState_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAbstractState_tr_s_c".}
proc fcQAbstractState_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAbstractState_tr_s_c_n".}
proc fcQAbstractState_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAbstractState_trUtf8_s_c".}
proc fcQAbstractState_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAbstractState_trUtf8_s_c_n".}
proc fcQAbstractState_connect_entered(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractState_connect_entered".}
proc fcQAbstractState_connect_exited(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAbstractState_connect_exited".}
proc fcQAbstractState_protectedbase_sender(self: pointer): pointer {.importc: "QAbstractState_protectedbase_sender".}
proc fcQAbstractState_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QAbstractState_protectedbase_senderSignalIndex".}
proc fcQAbstractState_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QAbstractState_protectedbase_receivers".}
proc fcQAbstractState_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QAbstractState_protectedbase_isSignalConnected".}
proc fcQAbstractState_staticMetaObject(): pointer {.importc: "QAbstractState_staticMetaObject".}
proc fcQAbstractState_delete(self: pointer) {.importc: "QAbstractState_delete".}

proc metaObject*(self: gen_qabstractstate_types.QAbstractState): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAbstractState_metaObject(self.h))

proc metacast*(self: gen_qabstractstate_types.QAbstractState, param1: cstring): pointer =
  fcQAbstractState_metacast(self.h, param1)

proc metacall*(self: gen_qabstractstate_types.QAbstractState, param1: cint, param2: cint, param3: pointer): cint =
  fcQAbstractState_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qabstractstate_types.QAbstractState, s: cstring): string =
  let v_ms = fcQAbstractState_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstractstate_types.QAbstractState, s: cstring): string =
  let v_ms = fcQAbstractState_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc parentState*(self: gen_qabstractstate_types.QAbstractState): gen_qstate_types.QState =
  gen_qstate_types.QState(h: fcQAbstractState_parentState(self.h))

proc machine*(self: gen_qabstractstate_types.QAbstractState): gen_qstatemachine_types.QStateMachine =
  gen_qstatemachine_types.QStateMachine(h: fcQAbstractState_machine(self.h))

proc active*(self: gen_qabstractstate_types.QAbstractState): bool =
  fcQAbstractState_active(self.h)

proc activeChanged*(self: gen_qabstractstate_types.QAbstractState, active: bool): void =
  fcQAbstractState_activeChanged(self.h, active)

type QAbstractStateactiveChangedSlot* = proc(active: bool)
proc fcQAbstractState_slot_callback_activeChanged(slot: int, active: bool) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractStateactiveChangedSlot](cast[pointer](slot))
  let slotval1 = active

  nimfunc[](slotval1)

proc fcQAbstractState_slot_callback_activeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractStateactiveChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActiveChanged*(self: gen_qabstractstate_types.QAbstractState, slot: QAbstractStateactiveChangedSlot) =
  var tmp = new QAbstractStateactiveChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractState_connect_activeChanged(self.h, cast[int](addr tmp[]), fcQAbstractState_slot_callback_activeChanged, fcQAbstractState_slot_callback_activeChanged_release)

proc tr*(_: type gen_qabstractstate_types.QAbstractState, s: cstring, c: cstring): string =
  let v_ms = fcQAbstractState_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qabstractstate_types.QAbstractState, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAbstractState_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstractstate_types.QAbstractState, s: cstring, c: cstring): string =
  let v_ms = fcQAbstractState_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qabstractstate_types.QAbstractState, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAbstractState_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

type QAbstractStateenteredSlot* = proc()
proc fcQAbstractState_slot_callback_entered(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractStateenteredSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQAbstractState_slot_callback_entered_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractStateenteredSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onEntered*(self: gen_qabstractstate_types.QAbstractState, slot: QAbstractStateenteredSlot) =
  var tmp = new QAbstractStateenteredSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractState_connect_entered(self.h, cast[int](addr tmp[]), fcQAbstractState_slot_callback_entered, fcQAbstractState_slot_callback_entered_release)

type QAbstractStateexitedSlot* = proc()
proc fcQAbstractState_slot_callback_exited(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QAbstractStateexitedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQAbstractState_slot_callback_exited_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAbstractStateexitedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onExited*(self: gen_qabstractstate_types.QAbstractState, slot: QAbstractStateexitedSlot) =
  var tmp = new QAbstractStateexitedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAbstractState_connect_exited(self.h, cast[int](addr tmp[]), fcQAbstractState_slot_callback_exited, fcQAbstractState_slot_callback_exited_release)

proc sender*(self: gen_qabstractstate_types.QAbstractState): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAbstractState_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qabstractstate_types.QAbstractState): cint =
  fcQAbstractState_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qabstractstate_types.QAbstractState, signal: cstring): cint =
  fcQAbstractState_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qabstractstate_types.QAbstractState, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQAbstractState_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qabstractstate_types.QAbstractState): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAbstractState_staticMetaObject())
proc delete*(self: gen_qabstractstate_types.QAbstractState) =
  fcQAbstractState_delete(self.h)
