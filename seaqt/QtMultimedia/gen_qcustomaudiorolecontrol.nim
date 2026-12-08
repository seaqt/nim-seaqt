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


{.compile("gen_qcustomaudiorolecontrol.cpp", QtMultimediaCFlags).}


import ./gen_qcustomaudiorolecontrol_types
export gen_qcustomaudiorolecontrol_types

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

type cQCustomAudioRoleControl*{.exportc: "QCustomAudioRoleControl", incompleteStruct.} = object

proc fcQCustomAudioRoleControl_metaObject(self: pointer): pointer {.importc: "QCustomAudioRoleControl_metaObject".}
proc fcQCustomAudioRoleControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCustomAudioRoleControl_metacast".}
proc fcQCustomAudioRoleControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCustomAudioRoleControl_metacall".}
proc fcQCustomAudioRoleControl_trS(s: cstring): struct_seaqt_string {.importc: "QCustomAudioRoleControl_tr_s".}
proc fcQCustomAudioRoleControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCustomAudioRoleControl_trUtf8_s".}
proc fcQCustomAudioRoleControl_customAudioRole(self: pointer): struct_seaqt_string {.importc: "QCustomAudioRoleControl_customAudioRole".}
proc fcQCustomAudioRoleControl_setCustomAudioRole(self: pointer, role: struct_seaqt_string): void {.importc: "QCustomAudioRoleControl_setCustomAudioRole".}
proc fcQCustomAudioRoleControl_supportedCustomAudioRoles(self: pointer): struct_seaqt_array {.importc: "QCustomAudioRoleControl_supportedCustomAudioRoles".}
proc fcQCustomAudioRoleControl_customAudioRoleChanged(self: pointer, role: struct_seaqt_string): void {.importc: "QCustomAudioRoleControl_customAudioRoleChanged".}
proc fcQCustomAudioRoleControl_connect_customAudioRoleChanged(self: pointer, slot: int, callback: proc (slot: int, role: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCustomAudioRoleControl_connect_customAudioRoleChanged".}
proc fcQCustomAudioRoleControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCustomAudioRoleControl_tr_s_c".}
proc fcQCustomAudioRoleControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCustomAudioRoleControl_tr_s_c_n".}
proc fcQCustomAudioRoleControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCustomAudioRoleControl_trUtf8_s_c".}
proc fcQCustomAudioRoleControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCustomAudioRoleControl_trUtf8_s_c_n".}
proc fcQCustomAudioRoleControl_protectedbase_sender(self: pointer): pointer {.importc: "QCustomAudioRoleControl_protectedbase_sender".}
proc fcQCustomAudioRoleControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCustomAudioRoleControl_protectedbase_senderSignalIndex".}
proc fcQCustomAudioRoleControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCustomAudioRoleControl_protectedbase_receivers".}
proc fcQCustomAudioRoleControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCustomAudioRoleControl_protectedbase_isSignalConnected".}
proc fcQCustomAudioRoleControl_staticMetaObject(): pointer {.importc: "QCustomAudioRoleControl_staticMetaObject".}
proc fcQCustomAudioRoleControl_delete(self: pointer) {.importc: "QCustomAudioRoleControl_delete".}

proc metaObject*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCustomAudioRoleControl_metaObject(self.h))

proc metacast*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, param1: cstring): pointer =
  fcQCustomAudioRoleControl_metacast(self.h, param1)

proc metacall*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCustomAudioRoleControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring): string =
  let v_ms = fcQCustomAudioRoleControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring): string =
  let v_ms = fcQCustomAudioRoleControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc customAudioRole*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): string =
  let v_ms = fcQCustomAudioRoleControl_customAudioRole(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setCustomAudioRole*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, role: openArray[char]): void =
  fcQCustomAudioRoleControl_setCustomAudioRole(self.h, struct_seaqt_string(data: if len(role) > 0: addr role[0] else: nil, len: csize_t(len(role))))

proc supportedCustomAudioRoles*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): seq[string] =
  var v_ma = fcQCustomAudioRoleControl_supportedCustomAudioRoles(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc customAudioRoleChanged*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, role: openArray[char]): void =
  fcQCustomAudioRoleControl_customAudioRoleChanged(self.h, struct_seaqt_string(data: if len(role) > 0: addr role[0] else: nil, len: csize_t(len(role))))

type QCustomAudioRoleControlcustomAudioRoleChangedSlot* = proc(role: openArray[char])
proc fcQCustomAudioRoleControl_slot_callback_customAudioRoleChanged(slot: int, role: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QCustomAudioRoleControlcustomAudioRoleChangedSlot](cast[pointer](slot))
  let vrole_ms = role
  let vrolex_ret = string.fromBytes(vrole_ms)
  c_free(vrole_ms.data)
  let slotval1 = vrolex_ret

  nimfunc[](slotval1)

proc fcQCustomAudioRoleControl_slot_callback_customAudioRoleChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCustomAudioRoleControlcustomAudioRoleChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCustomAudioRoleChanged*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, slot: QCustomAudioRoleControlcustomAudioRoleChangedSlot) =
  var tmp = new QCustomAudioRoleControlcustomAudioRoleChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCustomAudioRoleControl_connect_customAudioRoleChanged(self.h, cast[int](addr tmp[]), fcQCustomAudioRoleControl_slot_callback_customAudioRoleChanged, fcQCustomAudioRoleControl_slot_callback_customAudioRoleChanged_release)

proc tr*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring, c: cstring): string =
  let v_ms = fcQCustomAudioRoleControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCustomAudioRoleControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring, c: cstring): string =
  let v_ms = fcQCustomAudioRoleControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCustomAudioRoleControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCustomAudioRoleControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): cint =
  fcQCustomAudioRoleControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, signal: cstring): cint =
  fcQCustomAudioRoleControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCustomAudioRoleControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCustomAudioRoleControl_staticMetaObject())
proc delete*(self: gen_qcustomaudiorolecontrol_types.QCustomAudioRoleControl) =
  fcQCustomAudioRoleControl_delete(self.h)
