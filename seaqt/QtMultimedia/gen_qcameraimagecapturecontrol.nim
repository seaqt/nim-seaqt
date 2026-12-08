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


{.compile("gen_qcameraimagecapturecontrol.cpp", QtMultimediaCFlags).}


import ./gen_qcameraimagecapturecontrol_types
export gen_qcameraimagecapturecontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qvariant_types,
  ../QtGui/gen_qimage_types,
  ./gen_qmediacontrol,
  ./gen_qvideoframe_types
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qvariant_types,
  gen_qimage_types,
  gen_qmediacontrol,
  gen_qvideoframe_types

type cQCameraImageCaptureControl*{.exportc: "QCameraImageCaptureControl", incompleteStruct.} = object

proc fcQCameraImageCaptureControl_metaObject(self: pointer): pointer {.importc: "QCameraImageCaptureControl_metaObject".}
proc fcQCameraImageCaptureControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraImageCaptureControl_metacast".}
proc fcQCameraImageCaptureControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraImageCaptureControl_metacall".}
proc fcQCameraImageCaptureControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraImageCaptureControl_tr_s".}
proc fcQCameraImageCaptureControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraImageCaptureControl_trUtf8_s".}
proc fcQCameraImageCaptureControl_isReadyForCapture(self: pointer): bool {.importc: "QCameraImageCaptureControl_isReadyForCapture".}
proc fcQCameraImageCaptureControl_driveMode(self: pointer): cint {.importc: "QCameraImageCaptureControl_driveMode".}
proc fcQCameraImageCaptureControl_setDriveMode(self: pointer, mode: cint): void {.importc: "QCameraImageCaptureControl_setDriveMode".}
proc fcQCameraImageCaptureControl_capture(self: pointer, fileName: struct_seaqt_string): cint {.importc: "QCameraImageCaptureControl_capture".}
proc fcQCameraImageCaptureControl_cancelCapture(self: pointer): void {.importc: "QCameraImageCaptureControl_cancelCapture".}
proc fcQCameraImageCaptureControl_readyForCaptureChanged(self: pointer, ready: bool): void {.importc: "QCameraImageCaptureControl_readyForCaptureChanged".}
proc fcQCameraImageCaptureControl_connect_readyForCaptureChanged(self: pointer, slot: int, callback: proc (slot: int, ready: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_readyForCaptureChanged".}
proc fcQCameraImageCaptureControl_imageExposed(self: pointer, requestId: cint): void {.importc: "QCameraImageCaptureControl_imageExposed".}
proc fcQCameraImageCaptureControl_connect_imageExposed(self: pointer, slot: int, callback: proc (slot: int, requestId: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_imageExposed".}
proc fcQCameraImageCaptureControl_imageCaptured(self: pointer, requestId: cint, preview: pointer): void {.importc: "QCameraImageCaptureControl_imageCaptured".}
proc fcQCameraImageCaptureControl_connect_imageCaptured(self: pointer, slot: int, callback: proc (slot: int, requestId: cint, preview: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_imageCaptured".}
proc fcQCameraImageCaptureControl_imageMetadataAvailable(self: pointer, id: cint, key: struct_seaqt_string, value: pointer): void {.importc: "QCameraImageCaptureControl_imageMetadataAvailable".}
proc fcQCameraImageCaptureControl_connect_imageMetadataAvailable(self: pointer, slot: int, callback: proc (slot: int, id: cint, key: struct_seaqt_string, value: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_imageMetadataAvailable".}
proc fcQCameraImageCaptureControl_imageAvailable(self: pointer, requestId: cint, buffer: pointer): void {.importc: "QCameraImageCaptureControl_imageAvailable".}
proc fcQCameraImageCaptureControl_connect_imageAvailable(self: pointer, slot: int, callback: proc (slot: int, requestId: cint, buffer: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_imageAvailable".}
proc fcQCameraImageCaptureControl_imageSaved(self: pointer, requestId: cint, fileName: struct_seaqt_string): void {.importc: "QCameraImageCaptureControl_imageSaved".}
proc fcQCameraImageCaptureControl_connect_imageSaved(self: pointer, slot: int, callback: proc (slot: int, requestId: cint, fileName: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_imageSaved".}
proc fcQCameraImageCaptureControl_error(self: pointer, id: cint, error: cint, errorString: struct_seaqt_string): void {.importc: "QCameraImageCaptureControl_error".}
proc fcQCameraImageCaptureControl_connect_error(self: pointer, slot: int, callback: proc (slot: int, id: cint, error: cint, errorString: struct_seaqt_string) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QCameraImageCaptureControl_connect_error".}
proc fcQCameraImageCaptureControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraImageCaptureControl_tr_s_c".}
proc fcQCameraImageCaptureControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraImageCaptureControl_tr_s_c_n".}
proc fcQCameraImageCaptureControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraImageCaptureControl_trUtf8_s_c".}
proc fcQCameraImageCaptureControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraImageCaptureControl_trUtf8_s_c_n".}
proc fcQCameraImageCaptureControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraImageCaptureControl_protectedbase_sender".}
proc fcQCameraImageCaptureControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraImageCaptureControl_protectedbase_senderSignalIndex".}
proc fcQCameraImageCaptureControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraImageCaptureControl_protectedbase_receivers".}
proc fcQCameraImageCaptureControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraImageCaptureControl_protectedbase_isSignalConnected".}
proc fcQCameraImageCaptureControl_staticMetaObject(): pointer {.importc: "QCameraImageCaptureControl_staticMetaObject".}
proc fcQCameraImageCaptureControl_delete(self: pointer) {.importc: "QCameraImageCaptureControl_delete".}

proc metaObject*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraImageCaptureControl_metaObject(self.h))

proc metacast*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, param1: cstring): pointer =
  fcQCameraImageCaptureControl_metacast(self.h, param1)

proc metacall*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraImageCaptureControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring): string =
  let v_ms = fcQCameraImageCaptureControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring): string =
  let v_ms = fcQCameraImageCaptureControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isReadyForCapture*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): bool =
  fcQCameraImageCaptureControl_isReadyForCapture(self.h)

proc driveMode*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): cint =
  cint(fcQCameraImageCaptureControl_driveMode(self.h))

proc setDriveMode*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, mode: cint): void =
  fcQCameraImageCaptureControl_setDriveMode(self.h, cint(mode))

proc capture*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, fileName: openArray[char]): cint =
  fcQCameraImageCaptureControl_capture(self.h, struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

proc cancelCapture*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): void =
  fcQCameraImageCaptureControl_cancelCapture(self.h)

proc readyForCaptureChanged*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, ready: bool): void =
  fcQCameraImageCaptureControl_readyForCaptureChanged(self.h, ready)

type QCameraImageCaptureControlreadyForCaptureChangedSlot* = proc(ready: bool)
proc fcQCameraImageCaptureControl_slot_callback_readyForCaptureChanged(slot: int, ready: bool) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlreadyForCaptureChangedSlot](cast[pointer](slot))
  let slotval1 = ready

  nimfunc[](slotval1)

proc fcQCameraImageCaptureControl_slot_callback_readyForCaptureChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlreadyForCaptureChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onReadyForCaptureChanged*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlreadyForCaptureChangedSlot) =
  var tmp = new QCameraImageCaptureControlreadyForCaptureChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_readyForCaptureChanged(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_readyForCaptureChanged, fcQCameraImageCaptureControl_slot_callback_readyForCaptureChanged_release)

proc imageExposed*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, requestId: cint): void =
  fcQCameraImageCaptureControl_imageExposed(self.h, requestId)

type QCameraImageCaptureControlimageExposedSlot* = proc(requestId: cint)
proc fcQCameraImageCaptureControl_slot_callback_imageExposed(slot: int, requestId: cint) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlimageExposedSlot](cast[pointer](slot))
  let slotval1 = requestId

  nimfunc[](slotval1)

proc fcQCameraImageCaptureControl_slot_callback_imageExposed_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlimageExposedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onImageExposed*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlimageExposedSlot) =
  var tmp = new QCameraImageCaptureControlimageExposedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_imageExposed(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_imageExposed, fcQCameraImageCaptureControl_slot_callback_imageExposed_release)

proc imageCaptured*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, requestId: cint, preview: gen_qimage_types.QImage): void =
  fcQCameraImageCaptureControl_imageCaptured(self.h, requestId, preview.h)

type QCameraImageCaptureControlimageCapturedSlot* = proc(requestId: cint, preview: gen_qimage_types.QImage)
proc fcQCameraImageCaptureControl_slot_callback_imageCaptured(slot: int, requestId: cint, preview: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlimageCapturedSlot](cast[pointer](slot))
  let slotval1 = requestId

  let slotval2 = gen_qimage_types.QImage(h: preview)

  nimfunc[](slotval1, slotval2)

proc fcQCameraImageCaptureControl_slot_callback_imageCaptured_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlimageCapturedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onImageCaptured*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlimageCapturedSlot) =
  var tmp = new QCameraImageCaptureControlimageCapturedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_imageCaptured(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_imageCaptured, fcQCameraImageCaptureControl_slot_callback_imageCaptured_release)

proc imageMetadataAvailable*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, id: cint, key: openArray[char], value: gen_qvariant_types.QVariant): void =
  fcQCameraImageCaptureControl_imageMetadataAvailable(self.h, id, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), value.h)

type QCameraImageCaptureControlimageMetadataAvailableSlot* = proc(id: cint, key: openArray[char], value: gen_qvariant_types.QVariant)
proc fcQCameraImageCaptureControl_slot_callback_imageMetadataAvailable(slot: int, id: cint, key: struct_seaqt_string, value: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlimageMetadataAvailableSlot](cast[pointer](slot))
  let slotval1 = id

  let vkey_ms = key
  let vkeyx_ret = string.fromBytes(vkey_ms)
  c_free(vkey_ms.data)
  let slotval2 = vkeyx_ret

  let slotval3 = gen_qvariant_types.QVariant(h: value)

  nimfunc[](slotval1, slotval2, slotval3)

proc fcQCameraImageCaptureControl_slot_callback_imageMetadataAvailable_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlimageMetadataAvailableSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onImageMetadataAvailable*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlimageMetadataAvailableSlot) =
  var tmp = new QCameraImageCaptureControlimageMetadataAvailableSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_imageMetadataAvailable(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_imageMetadataAvailable, fcQCameraImageCaptureControl_slot_callback_imageMetadataAvailable_release)

proc imageAvailable*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, requestId: cint, buffer: gen_qvideoframe_types.QVideoFrame): void =
  fcQCameraImageCaptureControl_imageAvailable(self.h, requestId, buffer.h)

type QCameraImageCaptureControlimageAvailableSlot* = proc(requestId: cint, buffer: gen_qvideoframe_types.QVideoFrame)
proc fcQCameraImageCaptureControl_slot_callback_imageAvailable(slot: int, requestId: cint, buffer: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlimageAvailableSlot](cast[pointer](slot))
  let slotval1 = requestId

  let slotval2 = gen_qvideoframe_types.QVideoFrame(h: buffer)

  nimfunc[](slotval1, slotval2)

proc fcQCameraImageCaptureControl_slot_callback_imageAvailable_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlimageAvailableSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onImageAvailable*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlimageAvailableSlot) =
  var tmp = new QCameraImageCaptureControlimageAvailableSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_imageAvailable(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_imageAvailable, fcQCameraImageCaptureControl_slot_callback_imageAvailable_release)

proc imageSaved*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, requestId: cint, fileName: openArray[char]): void =
  fcQCameraImageCaptureControl_imageSaved(self.h, requestId, struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

type QCameraImageCaptureControlimageSavedSlot* = proc(requestId: cint, fileName: openArray[char])
proc fcQCameraImageCaptureControl_slot_callback_imageSaved(slot: int, requestId: cint, fileName: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlimageSavedSlot](cast[pointer](slot))
  let slotval1 = requestId

  let vfileName_ms = fileName
  let vfileNamex_ret = string.fromBytes(vfileName_ms)
  c_free(vfileName_ms.data)
  let slotval2 = vfileNamex_ret

  nimfunc[](slotval1, slotval2)

proc fcQCameraImageCaptureControl_slot_callback_imageSaved_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlimageSavedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onImageSaved*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlimageSavedSlot) =
  var tmp = new QCameraImageCaptureControlimageSavedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_imageSaved(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_imageSaved, fcQCameraImageCaptureControl_slot_callback_imageSaved_release)

proc error*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, id: cint, error: cint, errorString: openArray[char]): void =
  fcQCameraImageCaptureControl_error(self.h, id, error, struct_seaqt_string(data: if len(errorString) > 0: addr errorString[0] else: nil, len: csize_t(len(errorString))))

type QCameraImageCaptureControlerrorSlot* = proc(id: cint, error: cint, errorString: openArray[char])
proc fcQCameraImageCaptureControl_slot_callback_error(slot: int, id: cint, error: cint, errorString: struct_seaqt_string) {.cdecl.} =
  let nimfunc = cast[ptr QCameraImageCaptureControlerrorSlot](cast[pointer](slot))
  let slotval1 = id

  let slotval2 = error

  let verrorString_ms = errorString
  let verrorStringx_ret = string.fromBytes(verrorString_ms)
  c_free(verrorString_ms.data)
  let slotval3 = verrorStringx_ret

  nimfunc[](slotval1, slotval2, slotval3)

proc fcQCameraImageCaptureControl_slot_callback_error_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QCameraImageCaptureControlerrorSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onError*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, slot: QCameraImageCaptureControlerrorSlot) =
  var tmp = new QCameraImageCaptureControlerrorSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQCameraImageCaptureControl_connect_error(self.h, cast[int](addr tmp[]), fcQCameraImageCaptureControl_slot_callback_error, fcQCameraImageCaptureControl_slot_callback_error_release)

proc tr*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraImageCaptureControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraImageCaptureControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraImageCaptureControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraImageCaptureControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraImageCaptureControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): cint =
  fcQCameraImageCaptureControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, signal: cstring): cint =
  fcQCameraImageCaptureControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraImageCaptureControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraImageCaptureControl_staticMetaObject())
proc delete*(self: gen_qcameraimagecapturecontrol_types.QCameraImageCaptureControl) =
  fcQCameraImageCaptureControl_delete(self.h)
