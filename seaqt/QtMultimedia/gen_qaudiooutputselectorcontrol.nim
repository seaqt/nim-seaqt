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


{.compile("gen_qaudiooutputselectorcontrol.cpp", QtMultimediaCFlags).}


import ./gen_qaudiooutputselectorcontrol_types
export gen_qaudiooutputselectorcontrol_types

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

type cQAudioOutputSelectorControl*{.exportc: "QAudioOutputSelectorControl", incompleteStruct.} = object

proc fcQAudioOutputSelectorControl_metaObject(self: pointer): pointer {.importc: "QAudioOutputSelectorControl_metaObject".}
proc fcQAudioOutputSelectorControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QAudioOutputSelectorControl_metacast".}
proc fcQAudioOutputSelectorControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAudioOutputSelectorControl_metacall".}
proc fcQAudioOutputSelectorControl_trS(s: cstring): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_tr_s".}
proc fcQAudioOutputSelectorControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_trUtf8_s".}
proc fcQAudioOutputSelectorControl_availableOutputs(self: pointer): struct_seaqt_array {.importc: "QAudioOutputSelectorControl_availableOutputs".}
proc fcQAudioOutputSelectorControl_outputDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_outputDescription".}
proc fcQAudioOutputSelectorControl_defaultOutput(self: pointer): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_defaultOutput".}
proc fcQAudioOutputSelectorControl_activeOutput(self: pointer): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_activeOutput".}
proc fcQAudioOutputSelectorControl_setActiveOutput(self: pointer, name: struct_seaqt_string): void {.importc: "QAudioOutputSelectorControl_setActiveOutput".}
proc fcQAudioOutputSelectorControl_activeOutputChanged(self: pointer, name: struct_seaqt_string): void {.importc: "QAudioOutputSelectorControl_activeOutputChanged".}
proc fcQAudioOutputSelectorControl_connect_activeOutputChanged(self: pointer, slot: int, callback: proc (slot: int, name: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAudioOutputSelectorControl_connect_activeOutputChanged".}
proc fcQAudioOutputSelectorControl_availableOutputsChanged(self: pointer): void {.importc: "QAudioOutputSelectorControl_availableOutputsChanged".}
proc fcQAudioOutputSelectorControl_connect_availableOutputsChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAudioOutputSelectorControl_connect_availableOutputsChanged".}
proc fcQAudioOutputSelectorControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_tr_s_c".}
proc fcQAudioOutputSelectorControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_tr_s_c_n".}
proc fcQAudioOutputSelectorControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_trUtf8_s_c".}
proc fcQAudioOutputSelectorControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioOutputSelectorControl_trUtf8_s_c_n".}
proc fcQAudioOutputSelectorControl_protectedbase_sender(self: pointer): pointer {.importc: "QAudioOutputSelectorControl_protectedbase_sender".}
proc fcQAudioOutputSelectorControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QAudioOutputSelectorControl_protectedbase_senderSignalIndex".}
proc fcQAudioOutputSelectorControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QAudioOutputSelectorControl_protectedbase_receivers".}
proc fcQAudioOutputSelectorControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QAudioOutputSelectorControl_protectedbase_isSignalConnected".}
proc fcQAudioOutputSelectorControl_staticMetaObject(): pointer {.importc: "QAudioOutputSelectorControl_staticMetaObject".}
proc fcQAudioOutputSelectorControl_delete(self: pointer) {.importc: "QAudioOutputSelectorControl_delete".}

proc metaObject*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioOutputSelectorControl_metaObject(self.h))

proc metacast*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, param1: cstring): pointer =
  fcQAudioOutputSelectorControl_metacast(self.h, param1)

proc metacall*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQAudioOutputSelectorControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring): string =
  let v_ms = fcQAudioOutputSelectorControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring): string =
  let v_ms = fcQAudioOutputSelectorControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc availableOutputs*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): seq[string] =
  var v_ma = fcQAudioOutputSelectorControl_availableOutputs(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc outputDescription*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, name: openArray[char]): string =
  let v_ms = fcQAudioOutputSelectorControl_outputDescription(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc defaultOutput*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): string =
  let v_ms = fcQAudioOutputSelectorControl_defaultOutput(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc activeOutput*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): string =
  let v_ms = fcQAudioOutputSelectorControl_activeOutput(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setActiveOutput*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, name: openArray[char]): void =
  fcQAudioOutputSelectorControl_setActiveOutput(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc activeOutputChanged*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, name: openArray[char]): void =
  fcQAudioOutputSelectorControl_activeOutputChanged(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

type QAudioOutputSelectorControlactiveOutputChangedSlot* = proc(name: openArray[char])
proc fcQAudioOutputSelectorControl_slot_callback_activeOutputChanged(slot: int, name: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QAudioOutputSelectorControlactiveOutputChangedSlot](cast[pointer](slot))
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret

  nimfunc[](slotval1)

proc fcQAudioOutputSelectorControl_slot_callback_activeOutputChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAudioOutputSelectorControlactiveOutputChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActiveOutputChanged*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, slot: QAudioOutputSelectorControlactiveOutputChangedSlot) =
  var tmp = new QAudioOutputSelectorControlactiveOutputChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAudioOutputSelectorControl_connect_activeOutputChanged(self.h, cast[int](addr tmp[]), fcQAudioOutputSelectorControl_slot_callback_activeOutputChanged, fcQAudioOutputSelectorControl_slot_callback_activeOutputChanged_release)

proc availableOutputsChanged*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): void =
  fcQAudioOutputSelectorControl_availableOutputsChanged(self.h)

type QAudioOutputSelectorControlavailableOutputsChangedSlot* = proc()
proc fcQAudioOutputSelectorControl_slot_callback_availableOutputsChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QAudioOutputSelectorControlavailableOutputsChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQAudioOutputSelectorControl_slot_callback_availableOutputsChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAudioOutputSelectorControlavailableOutputsChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onAvailableOutputsChanged*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, slot: QAudioOutputSelectorControlavailableOutputsChangedSlot) =
  var tmp = new QAudioOutputSelectorControlavailableOutputsChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAudioOutputSelectorControl_connect_availableOutputsChanged(self.h, cast[int](addr tmp[]), fcQAudioOutputSelectorControl_slot_callback_availableOutputsChanged, fcQAudioOutputSelectorControl_slot_callback_availableOutputsChanged_release)

proc tr*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioOutputSelectorControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioOutputSelectorControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioOutputSelectorControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioOutputSelectorControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAudioOutputSelectorControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): cint =
  fcQAudioOutputSelectorControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, signal: cstring): cint =
  fcQAudioOutputSelectorControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQAudioOutputSelectorControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioOutputSelectorControl_staticMetaObject())
proc delete*(self: gen_qaudiooutputselectorcontrol_types.QAudioOutputSelectorControl) =
  fcQAudioOutputSelectorControl_delete(self.h)
