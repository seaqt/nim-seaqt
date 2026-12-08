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


{.compile("gen_qaudioinputselectorcontrol.cpp", QtMultimediaCFlags).}


import ./gen_qaudioinputselectorcontrol_types
export gen_qaudioinputselectorcontrol_types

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

type cQAudioInputSelectorControl*{.exportc: "QAudioInputSelectorControl", incompleteStruct.} = object

proc fcQAudioInputSelectorControl_metaObject(self: pointer): pointer {.importc: "QAudioInputSelectorControl_metaObject".}
proc fcQAudioInputSelectorControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QAudioInputSelectorControl_metacast".}
proc fcQAudioInputSelectorControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAudioInputSelectorControl_metacall".}
proc fcQAudioInputSelectorControl_trS(s: cstring): struct_seaqt_string {.importc: "QAudioInputSelectorControl_tr_s".}
proc fcQAudioInputSelectorControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QAudioInputSelectorControl_trUtf8_s".}
proc fcQAudioInputSelectorControl_availableInputs(self: pointer): struct_seaqt_array {.importc: "QAudioInputSelectorControl_availableInputs".}
proc fcQAudioInputSelectorControl_inputDescription(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QAudioInputSelectorControl_inputDescription".}
proc fcQAudioInputSelectorControl_defaultInput(self: pointer): struct_seaqt_string {.importc: "QAudioInputSelectorControl_defaultInput".}
proc fcQAudioInputSelectorControl_activeInput(self: pointer): struct_seaqt_string {.importc: "QAudioInputSelectorControl_activeInput".}
proc fcQAudioInputSelectorControl_setActiveInput(self: pointer, name: struct_seaqt_string): void {.importc: "QAudioInputSelectorControl_setActiveInput".}
proc fcQAudioInputSelectorControl_activeInputChanged(self: pointer, name: struct_seaqt_string): void {.importc: "QAudioInputSelectorControl_activeInputChanged".}
proc fcQAudioInputSelectorControl_connect_activeInputChanged(self: pointer, slot: int, callback: proc (slot: int, name: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAudioInputSelectorControl_connect_activeInputChanged".}
proc fcQAudioInputSelectorControl_availableInputsChanged(self: pointer): void {.importc: "QAudioInputSelectorControl_availableInputsChanged".}
proc fcQAudioInputSelectorControl_connect_availableInputsChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QAudioInputSelectorControl_connect_availableInputsChanged".}
proc fcQAudioInputSelectorControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioInputSelectorControl_tr_s_c".}
proc fcQAudioInputSelectorControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioInputSelectorControl_tr_s_c_n".}
proc fcQAudioInputSelectorControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioInputSelectorControl_trUtf8_s_c".}
proc fcQAudioInputSelectorControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioInputSelectorControl_trUtf8_s_c_n".}
proc fcQAudioInputSelectorControl_protectedbase_sender(self: pointer): pointer {.importc: "QAudioInputSelectorControl_protectedbase_sender".}
proc fcQAudioInputSelectorControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QAudioInputSelectorControl_protectedbase_senderSignalIndex".}
proc fcQAudioInputSelectorControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QAudioInputSelectorControl_protectedbase_receivers".}
proc fcQAudioInputSelectorControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QAudioInputSelectorControl_protectedbase_isSignalConnected".}
proc fcQAudioInputSelectorControl_staticMetaObject(): pointer {.importc: "QAudioInputSelectorControl_staticMetaObject".}
proc fcQAudioInputSelectorControl_delete(self: pointer) {.importc: "QAudioInputSelectorControl_delete".}

proc metaObject*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioInputSelectorControl_metaObject(self.h))

proc metacast*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, param1: cstring): pointer =
  fcQAudioInputSelectorControl_metacast(self.h, param1)

proc metacall*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQAudioInputSelectorControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring): string =
  let v_ms = fcQAudioInputSelectorControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring): string =
  let v_ms = fcQAudioInputSelectorControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc availableInputs*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): seq[string] =
  var v_ma = fcQAudioInputSelectorControl_availableInputs(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc inputDescription*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, name: openArray[char]): string =
  let v_ms = fcQAudioInputSelectorControl_inputDescription(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc defaultInput*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): string =
  let v_ms = fcQAudioInputSelectorControl_defaultInput(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc activeInput*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): string =
  let v_ms = fcQAudioInputSelectorControl_activeInput(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setActiveInput*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, name: openArray[char]): void =
  fcQAudioInputSelectorControl_setActiveInput(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc activeInputChanged*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, name: openArray[char]): void =
  fcQAudioInputSelectorControl_activeInputChanged(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

type QAudioInputSelectorControlactiveInputChangedSlot* = proc(name: openArray[char])
proc fcQAudioInputSelectorControl_slot_callback_activeInputChanged(slot: int, name: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QAudioInputSelectorControlactiveInputChangedSlot](cast[pointer](slot))
  let vname_ms = name
  let vnamex_ret = string.fromBytes(vname_ms)
  c_free(vname_ms.data)
  let slotval1 = vnamex_ret

  nimfunc[](slotval1)

proc fcQAudioInputSelectorControl_slot_callback_activeInputChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAudioInputSelectorControlactiveInputChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActiveInputChanged*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, slot: QAudioInputSelectorControlactiveInputChangedSlot) =
  var tmp = new QAudioInputSelectorControlactiveInputChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAudioInputSelectorControl_connect_activeInputChanged(self.h, cast[int](addr tmp[]), fcQAudioInputSelectorControl_slot_callback_activeInputChanged, fcQAudioInputSelectorControl_slot_callback_activeInputChanged_release)

proc availableInputsChanged*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): void =
  fcQAudioInputSelectorControl_availableInputsChanged(self.h)

type QAudioInputSelectorControlavailableInputsChangedSlot* = proc()
proc fcQAudioInputSelectorControl_slot_callback_availableInputsChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QAudioInputSelectorControlavailableInputsChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQAudioInputSelectorControl_slot_callback_availableInputsChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QAudioInputSelectorControlavailableInputsChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onAvailableInputsChanged*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, slot: QAudioInputSelectorControlavailableInputsChangedSlot) =
  var tmp = new QAudioInputSelectorControlavailableInputsChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQAudioInputSelectorControl_connect_availableInputsChanged(self.h, cast[int](addr tmp[]), fcQAudioInputSelectorControl_slot_callback_availableInputsChanged, fcQAudioInputSelectorControl_slot_callback_availableInputsChanged_release)

proc tr*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioInputSelectorControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioInputSelectorControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioInputSelectorControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioInputSelectorControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAudioInputSelectorControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): cint =
  fcQAudioInputSelectorControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, signal: cstring): cint =
  fcQAudioInputSelectorControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQAudioInputSelectorControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioInputSelectorControl_staticMetaObject())
proc delete*(self: gen_qaudioinputselectorcontrol_types.QAudioInputSelectorControl) =
  fcQAudioInputSelectorControl_delete(self.h)
