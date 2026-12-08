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


{.compile("gen_qcameraexposurecontrol.cpp", QtMultimediaCFlags).}


type QCameraExposureControlExposureParameterEnum* = distinct cint
template ISO*(_: type QCameraExposureControlExposureParameterEnum): untyped = 0
template Aperture*(_: type QCameraExposureControlExposureParameterEnum): untyped = 1
template ShutterSpeed*(_: type QCameraExposureControlExposureParameterEnum): untyped = 2
template ExposureCompensation*(_: type QCameraExposureControlExposureParameterEnum): untyped = 3
template FlashPower*(_: type QCameraExposureControlExposureParameterEnum): untyped = 4
template FlashCompensation*(_: type QCameraExposureControlExposureParameterEnum): untyped = 5
template TorchPower*(_: type QCameraExposureControlExposureParameterEnum): untyped = 6
template SpotMeteringPoint*(_: type QCameraExposureControlExposureParameterEnum): untyped = 7
template ExposureMode*(_: type QCameraExposureControlExposureParameterEnum): untyped = 8
template MeteringMode*(_: type QCameraExposureControlExposureParameterEnum): untyped = 9
template ExtendedExposureParameter*(_: type QCameraExposureControlExposureParameterEnum): untyped = 1000


import ./gen_qcameraexposurecontrol_types
export gen_qcameraexposurecontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qvariant_types,
  ./gen_qmediacontrol
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qvariant_types,
  gen_qmediacontrol

type cQCameraExposureControl*{.exportc: "QCameraExposureControl", incompleteStruct.} = object

proc fcQCameraExposureControl_metaObject(self: pointer): pointer {.importc: "QCameraExposureControl_metaObject".}
proc fcQCameraExposureControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraExposureControl_metacast".}
proc fcQCameraExposureControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraExposureControl_metacall".}
proc fcQCameraExposureControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraExposureControl_tr_s".}
proc fcQCameraExposureControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraExposureControl_trUtf8_s".}
proc fcQCameraExposureControl_isParameterSupported(self: pointer, parameter: cint): bool {.importc: "QCameraExposureControl_isParameterSupported".}
proc fcQCameraExposureControl_supportedParameterRange(self: pointer, parameter: cint, continuous: ptr bool): struct_seaqt_array {.importc: "QCameraExposureControl_supportedParameterRange".}
proc fcQCameraExposureControl_requestedValue(self: pointer, parameter: cint): pointer {.importc: "QCameraExposureControl_requestedValue".}
proc fcQCameraExposureControl_actualValue(self: pointer, parameter: cint): pointer {.importc: "QCameraExposureControl_actualValue".}
proc fcQCameraExposureControl_setValue(self: pointer, parameter: cint, value: pointer): bool {.importc: "QCameraExposureControl_setValue".}
proc fcQCameraExposureControl_requestedValueChanged(self: pointer, parameter: cint): void {.importc: "QCameraExposureControl_requestedValueChanged".}
proc fcQCameraExposureControl_connect_requestedValueChanged(self: pointer, slot: int, callback: proc (slot: int, parameter: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraExposureControl_connect_requestedValueChanged".}
proc fcQCameraExposureControl_actualValueChanged(self: pointer, parameter: cint): void {.importc: "QCameraExposureControl_actualValueChanged".}
proc fcQCameraExposureControl_connect_actualValueChanged(self: pointer, slot: int, callback: proc (slot: int, parameter: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraExposureControl_connect_actualValueChanged".}
proc fcQCameraExposureControl_parameterRangeChanged(self: pointer, parameter: cint): void {.importc: "QCameraExposureControl_parameterRangeChanged".}
proc fcQCameraExposureControl_connect_parameterRangeChanged(self: pointer, slot: int, callback: proc (slot: int, parameter: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraExposureControl_connect_parameterRangeChanged".}
proc fcQCameraExposureControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraExposureControl_tr_s_c".}
proc fcQCameraExposureControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraExposureControl_tr_s_c_n".}
proc fcQCameraExposureControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraExposureControl_trUtf8_s_c".}
proc fcQCameraExposureControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraExposureControl_trUtf8_s_c_n".}
proc fcQCameraExposureControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraExposureControl_protectedbase_sender".}
proc fcQCameraExposureControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraExposureControl_protectedbase_senderSignalIndex".}
proc fcQCameraExposureControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraExposureControl_protectedbase_receivers".}
proc fcQCameraExposureControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraExposureControl_protectedbase_isSignalConnected".}
proc fcQCameraExposureControl_staticMetaObject(): pointer {.importc: "QCameraExposureControl_staticMetaObject".}
proc fcQCameraExposureControl_delete(self: pointer) {.importc: "QCameraExposureControl_delete".}

proc metaObject*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraExposureControl_metaObject(self.h))

proc metacast*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, param1: cstring): pointer =
  fcQCameraExposureControl_metacast(self.h, param1)

proc metacall*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraExposureControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring): string =
  let v_ms = fcQCameraExposureControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring): string =
  let v_ms = fcQCameraExposureControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isParameterSupported*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): bool =
  fcQCameraExposureControl_isParameterSupported(self.h, cint(parameter))

proc supportedParameterRange*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint, continuous: ptr bool): seq[gen_qvariant_types.QVariant] =
  var v_ma = fcQCameraExposureControl_supportedParameterRange(self.h, cint(parameter), continuous)
  var vx_ret = newSeq[gen_qvariant_types.QVariant](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qvariant_types.QVariant(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc requestedValue*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQCameraExposureControl_requestedValue(self.h, cint(parameter)))

proc actualValue*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQCameraExposureControl_actualValue(self.h, cint(parameter)))

proc setValue*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint, value: gen_qvariant_types.QVariant): bool =
  fcQCameraExposureControl_setValue(self.h, cint(parameter), value.h)

proc requestedValueChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): void =
  fcQCameraExposureControl_requestedValueChanged(self.h, parameter)

type QCameraExposureControlrequestedValueChangedSlot* = proc(parameter: cint)
proc fcQCameraExposureControl_slot_callback_requestedValueChanged(slot: int, parameter: cint) {.cdecl.} =
  let nimfunc = cast[ptr QCameraExposureControlrequestedValueChangedSlot](cast[pointer](slot))
  let slotval1 = parameter

  nimfunc[](slotval1)

proc fcQCameraExposureControl_slot_callback_requestedValueChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraExposureControlrequestedValueChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRequestedValueChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, slot: QCameraExposureControlrequestedValueChangedSlot) =
  var tmp = new QCameraExposureControlrequestedValueChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraExposureControl_connect_requestedValueChanged(self.h, cast[int](addr tmp[]), fcQCameraExposureControl_slot_callback_requestedValueChanged, fcQCameraExposureControl_slot_callback_requestedValueChanged_release)

proc actualValueChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): void =
  fcQCameraExposureControl_actualValueChanged(self.h, parameter)

type QCameraExposureControlactualValueChangedSlot* = proc(parameter: cint)
proc fcQCameraExposureControl_slot_callback_actualValueChanged(slot: int, parameter: cint) {.cdecl.} =
  let nimfunc = cast[ptr QCameraExposureControlactualValueChangedSlot](cast[pointer](slot))
  let slotval1 = parameter

  nimfunc[](slotval1)

proc fcQCameraExposureControl_slot_callback_actualValueChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraExposureControlactualValueChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActualValueChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, slot: QCameraExposureControlactualValueChangedSlot) =
  var tmp = new QCameraExposureControlactualValueChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraExposureControl_connect_actualValueChanged(self.h, cast[int](addr tmp[]), fcQCameraExposureControl_slot_callback_actualValueChanged, fcQCameraExposureControl_slot_callback_actualValueChanged_release)

proc parameterRangeChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, parameter: cint): void =
  fcQCameraExposureControl_parameterRangeChanged(self.h, parameter)

type QCameraExposureControlparameterRangeChangedSlot* = proc(parameter: cint)
proc fcQCameraExposureControl_slot_callback_parameterRangeChanged(slot: int, parameter: cint) {.cdecl.} =
  let nimfunc = cast[ptr QCameraExposureControlparameterRangeChangedSlot](cast[pointer](slot))
  let slotval1 = parameter

  nimfunc[](slotval1)

proc fcQCameraExposureControl_slot_callback_parameterRangeChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraExposureControlparameterRangeChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onParameterRangeChanged*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, slot: QCameraExposureControlparameterRangeChangedSlot) =
  var tmp = new QCameraExposureControlparameterRangeChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraExposureControl_connect_parameterRangeChanged(self.h, cast[int](addr tmp[]), fcQCameraExposureControl_slot_callback_parameterRangeChanged, fcQCameraExposureControl_slot_callback_parameterRangeChanged_release)

proc tr*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraExposureControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraExposureControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraExposureControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraExposureControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraExposureControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl): cint =
  fcQCameraExposureControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, signal: cstring): cint =
  fcQCameraExposureControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraExposureControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcameraexposurecontrol_types.QCameraExposureControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraExposureControl_staticMetaObject())
proc delete*(self: gen_qcameraexposurecontrol_types.QCameraExposureControl) =
  fcQCameraExposureControl_delete(self.h)
