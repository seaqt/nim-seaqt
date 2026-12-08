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


type QMediaServiceProviderHintTypeEnum* = distinct cint
template Null*(_: type QMediaServiceProviderHintTypeEnum): untyped = 0
template ContentType*(_: type QMediaServiceProviderHintTypeEnum): untyped = 1
template Device*(_: type QMediaServiceProviderHintTypeEnum): untyped = 2
template SupportedFeatures*(_: type QMediaServiceProviderHintTypeEnum): untyped = 3
template CameraPosition*(_: type QMediaServiceProviderHintTypeEnum): untyped = 4


type QMediaServiceProviderHintFeatureEnum* = distinct cint
template LowLatencyPlayback*(_: type QMediaServiceProviderHintFeatureEnum): untyped = 1
template RecordingSupport*(_: type QMediaServiceProviderHintFeatureEnum): untyped = 2
template StreamPlayback*(_: type QMediaServiceProviderHintFeatureEnum): untyped = 4
template VideoSurface*(_: type QMediaServiceProviderHintFeatureEnum): untyped = 8


import ./gen_qmediaserviceproviderplugin_types
export gen_qmediaserviceproviderplugin_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qmediaservice_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qmediaservice_types

type cQMediaServiceProviderHint*{.exportc: "QMediaServiceProviderHint", incompleteStruct.} = object
type cQMediaServiceProviderFactoryInterface*{.exportc: "QMediaServiceProviderFactoryInterface", incompleteStruct.} = object
type cQMediaServiceSupportedFormatsInterface*{.exportc: "QMediaServiceSupportedFormatsInterface", incompleteStruct.} = object
type cQMediaServiceSupportedDevicesInterface*{.exportc: "QMediaServiceSupportedDevicesInterface", incompleteStruct.} = object
type cQMediaServiceDefaultDeviceInterface*{.exportc: "QMediaServiceDefaultDeviceInterface", incompleteStruct.} = object
type cQMediaServiceCameraInfoInterface*{.exportc: "QMediaServiceCameraInfoInterface", incompleteStruct.} = object
type cQMediaServiceFeaturesInterface*{.exportc: "QMediaServiceFeaturesInterface", incompleteStruct.} = object
type cQMediaServiceProviderPlugin*{.exportc: "QMediaServiceProviderPlugin", incompleteStruct.} = object

proc fcQMediaServiceProviderHint_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceProviderHint_operatorAssign".}
proc fcQMediaServiceProviderHint_operatorEqual(self: pointer, other: pointer): bool {.importc: "QMediaServiceProviderHint_operatorEqual".}
proc fcQMediaServiceProviderHint_operatorNotEqual(self: pointer, other: pointer): bool {.importc: "QMediaServiceProviderHint_operatorNotEqual".}
proc fcQMediaServiceProviderHint_isNull(self: pointer): bool {.importc: "QMediaServiceProviderHint_isNull".}
proc fcQMediaServiceProviderHint_typeX(self: pointer): cint {.importc: "QMediaServiceProviderHint_type".}
proc fcQMediaServiceProviderHint_mimeType(self: pointer): struct_seaqt_string {.importc: "QMediaServiceProviderHint_mimeType".}
proc fcQMediaServiceProviderHint_codecs(self: pointer): struct_seaqt_array {.importc: "QMediaServiceProviderHint_codecs".}
proc fcQMediaServiceProviderHint_device(self: pointer): struct_seaqt_string {.importc: "QMediaServiceProviderHint_device".}
proc fcQMediaServiceProviderHint_cameraPosition(self: pointer): cint {.importc: "QMediaServiceProviderHint_cameraPosition".}
proc fcQMediaServiceProviderHint_features(self: pointer): cint {.importc: "QMediaServiceProviderHint_features".}
proc fcQMediaServiceProviderHint_new(): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new".}
proc fcQMediaServiceProviderHint_new2(mimeType: struct_seaqt_string, codecs: struct_seaqt_array): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new_mimeType_codecs".}
proc fcQMediaServiceProviderHint_new3(device: struct_seaqt_string): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new_device".}
proc fcQMediaServiceProviderHint_new4(position: cint): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new_position".}
proc fcQMediaServiceProviderHint_new5(features: cint): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new_features".}
proc fcQMediaServiceProviderHint_new6(fromVal: pointer): ptr cQMediaServiceProviderHint {.importc: "QMediaServiceProviderHint_new_from".}
proc fcQMediaServiceProviderHint_delete(self: pointer) {.importc: "QMediaServiceProviderHint_delete".}
proc fcQMediaServiceProviderFactoryInterface_createX(self: pointer, key: struct_seaqt_string): pointer {.importc: "QMediaServiceProviderFactoryInterface_create".}
proc fcQMediaServiceProviderFactoryInterface_release(self: pointer, service: pointer): void {.importc: "QMediaServiceProviderFactoryInterface_release".}
proc fcQMediaServiceProviderFactoryInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceProviderFactoryInterface_operatorAssign".}
proc fcQMediaServiceProviderFactoryInterface_delete(self: pointer) {.importc: "QMediaServiceProviderFactoryInterface_delete".}
proc fcQMediaServiceSupportedFormatsInterface_hasSupport(self: pointer, mimeType: struct_seaqt_string, codecs: struct_seaqt_array): cint {.importc: "QMediaServiceSupportedFormatsInterface_hasSupport".}
proc fcQMediaServiceSupportedFormatsInterface_supportedMimeTypes(self: pointer): struct_seaqt_array {.importc: "QMediaServiceSupportedFormatsInterface_supportedMimeTypes".}
proc fcQMediaServiceSupportedFormatsInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceSupportedFormatsInterface_operatorAssign".}
proc fcQMediaServiceSupportedFormatsInterface_delete(self: pointer) {.importc: "QMediaServiceSupportedFormatsInterface_delete".}
proc fcQMediaServiceSupportedDevicesInterface_devices(self: pointer, service: struct_seaqt_string): struct_seaqt_array {.importc: "QMediaServiceSupportedDevicesInterface_devices".}
proc fcQMediaServiceSupportedDevicesInterface_deviceDescription(self: pointer, service: struct_seaqt_string, device: struct_seaqt_string): struct_seaqt_string {.importc: "QMediaServiceSupportedDevicesInterface_deviceDescription".}
proc fcQMediaServiceSupportedDevicesInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceSupportedDevicesInterface_operatorAssign".}
proc fcQMediaServiceSupportedDevicesInterface_delete(self: pointer) {.importc: "QMediaServiceSupportedDevicesInterface_delete".}
proc fcQMediaServiceDefaultDeviceInterface_defaultDevice(self: pointer, service: struct_seaqt_string): struct_seaqt_string {.importc: "QMediaServiceDefaultDeviceInterface_defaultDevice".}
proc fcQMediaServiceDefaultDeviceInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceDefaultDeviceInterface_operatorAssign".}
proc fcQMediaServiceDefaultDeviceInterface_delete(self: pointer) {.importc: "QMediaServiceDefaultDeviceInterface_delete".}
proc fcQMediaServiceCameraInfoInterface_cameraPosition(self: pointer, device: struct_seaqt_string): cint {.importc: "QMediaServiceCameraInfoInterface_cameraPosition".}
proc fcQMediaServiceCameraInfoInterface_cameraOrientation(self: pointer, device: struct_seaqt_string): cint {.importc: "QMediaServiceCameraInfoInterface_cameraOrientation".}
proc fcQMediaServiceCameraInfoInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceCameraInfoInterface_operatorAssign".}
proc fcQMediaServiceCameraInfoInterface_delete(self: pointer) {.importc: "QMediaServiceCameraInfoInterface_delete".}
proc fcQMediaServiceFeaturesInterface_supportedFeatures(self: pointer, service: struct_seaqt_string): cint {.importc: "QMediaServiceFeaturesInterface_supportedFeatures".}
proc fcQMediaServiceFeaturesInterface_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QMediaServiceFeaturesInterface_operatorAssign".}
proc fcQMediaServiceFeaturesInterface_delete(self: pointer) {.importc: "QMediaServiceFeaturesInterface_delete".}
proc fcQMediaServiceProviderPlugin_metaObject(self: pointer): pointer {.importc: "QMediaServiceProviderPlugin_metaObject".}
proc fcQMediaServiceProviderPlugin_metacast(self: pointer, param1: cstring): pointer {.importc: "QMediaServiceProviderPlugin_metacast".}
proc fcQMediaServiceProviderPlugin_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QMediaServiceProviderPlugin_metacall".}
proc fcQMediaServiceProviderPlugin_trS(s: cstring): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_tr_s".}
proc fcQMediaServiceProviderPlugin_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_trUtf8_s".}
proc fcQMediaServiceProviderPlugin_createX(self: pointer, key: struct_seaqt_string): pointer {.importc: "QMediaServiceProviderPlugin_create".}
proc fcQMediaServiceProviderPlugin_release(self: pointer, service: pointer): void {.importc: "QMediaServiceProviderPlugin_release".}
proc fcQMediaServiceProviderPlugin_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_tr_s_c".}
proc fcQMediaServiceProviderPlugin_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_tr_s_c_n".}
proc fcQMediaServiceProviderPlugin_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_trUtf8_s_c".}
proc fcQMediaServiceProviderPlugin_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaServiceProviderPlugin_trUtf8_s_c_n".}
proc fcQMediaServiceProviderPlugin_protectedbase_sender(self: pointer): pointer {.importc: "QMediaServiceProviderPlugin_protectedbase_sender".}
proc fcQMediaServiceProviderPlugin_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QMediaServiceProviderPlugin_protectedbase_senderSignalIndex".}
proc fcQMediaServiceProviderPlugin_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QMediaServiceProviderPlugin_protectedbase_receivers".}
proc fcQMediaServiceProviderPlugin_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QMediaServiceProviderPlugin_protectedbase_isSignalConnected".}
proc fcQMediaServiceProviderPlugin_staticMetaObject(): pointer {.importc: "QMediaServiceProviderPlugin_staticMetaObject".}
proc fcQMediaServiceProviderPlugin_delete(self: pointer) {.importc: "QMediaServiceProviderPlugin_delete".}

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): void =
  fcQMediaServiceProviderHint_operatorAssign(self.h, fromVal.h)

proc operatorEqual*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint, other: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): bool =
  fcQMediaServiceProviderHint_operatorEqual(self.h, other.h)

proc operatorNotEqual*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint, other: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): bool =
  fcQMediaServiceProviderHint_operatorNotEqual(self.h, other.h)

proc isNull*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): bool =
  fcQMediaServiceProviderHint_isNull(self.h)

proc typeX*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): cint =
  cint(fcQMediaServiceProviderHint_typeX(self.h))

proc mimeType*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): string =
  let v_ms = fcQMediaServiceProviderHint_mimeType(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc codecs*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): seq[string] =
  var v_ma = fcQMediaServiceProviderHint_codecs(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc device*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): seq[byte] =
  var v_bytearray = fcQMediaServiceProviderHint_device(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc cameraPosition*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): cint =
  cint(fcQMediaServiceProviderHint_cameraPosition(self.h))

proc features*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): cint =
  cint(fcQMediaServiceProviderHint_features(self.h))

proc create*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new())
  tmp
proc create*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint,
    mimeType: openArray[char], codecs: openArray[string]): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  var codecs_CArray = newSeq[struct_seaqt_string](len(codecs))
  for i in 0..<len(codecs):
    codecs_CArray[i] = struct_seaqt_string(data: if len(codecs[i]) > 0: addr codecs[i][0] else: nil, len: csize_t(len(codecs[i])))

  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new2(struct_seaqt_string(data: if len(mimeType) > 0: addr mimeType[0] else: nil, len: csize_t(len(mimeType))), struct_seaqt_array(len: csize_t(len(codecs)), data: if len(codecs) == 0: nil else: addr(codecs_CArray[0]))))
  tmp
proc create*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint,
    device: openArray[byte]): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new3(struct_seaqt_string(data: if len(device) > 0: addr device[0] else: nil, len: csize_t(len(device)))))
  tmp
proc create*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint,
    position: cint): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new4(cint(position)))
  tmp
proc create2*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint,
    features: cint): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new5(cint(features)))
  tmp
proc create*(T: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint,
    fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint): gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint =
  let tmp = gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint(h: fcQMediaServiceProviderHint_new6(fromVal.h))
  tmp
proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderHint) =
  fcQMediaServiceProviderHint_delete(self.h)
proc createX*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderFactoryInterface, key: openArray[char]): gen_qmediaservice_types.QMediaService =
  gen_qmediaservice_types.QMediaService(h: fcQMediaServiceProviderFactoryInterface_createX(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))

proc release*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderFactoryInterface, service: gen_qmediaservice_types.QMediaService): void =
  fcQMediaServiceProviderFactoryInterface_release(self.h, service.h)

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderFactoryInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderFactoryInterface): void =
  fcQMediaServiceProviderFactoryInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderFactoryInterface) =
  fcQMediaServiceProviderFactoryInterface_delete(self.h)
proc hasSupport*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedFormatsInterface, mimeType: openArray[char], codecs: openArray[string]): cint =
  var codecs_CArray = newSeq[struct_seaqt_string](len(codecs))
  for i in 0..<len(codecs):
    codecs_CArray[i] = struct_seaqt_string(data: if len(codecs[i]) > 0: addr codecs[i][0] else: nil, len: csize_t(len(codecs[i])))

  cint(fcQMediaServiceSupportedFormatsInterface_hasSupport(self.h, struct_seaqt_string(data: if len(mimeType) > 0: addr mimeType[0] else: nil, len: csize_t(len(mimeType))), struct_seaqt_array(len: csize_t(len(codecs)), data: if len(codecs) == 0: nil else: addr(codecs_CArray[0]))))

proc supportedMimeTypes*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedFormatsInterface): seq[string] =
  var v_ma = fcQMediaServiceSupportedFormatsInterface_supportedMimeTypes(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedFormatsInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedFormatsInterface): void =
  fcQMediaServiceSupportedFormatsInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedFormatsInterface) =
  fcQMediaServiceSupportedFormatsInterface_delete(self.h)
proc devices*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedDevicesInterface, service: openArray[byte]): seq[seq[byte]] =
  var v_ma = fcQMediaServiceSupportedDevicesInterface_devices(self.h, struct_seaqt_string(data: if len(service) > 0: addr service[0] else: nil, len: csize_t(len(service))))
  var vx_ret = newSeq[seq[byte]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_bytearray = v_outCast[i]
    var vx_lvx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](vx_lv_bytearray.data), 0, int(vx_lv_bytearray.len)-1))
    c_free(vx_lv_bytearray.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc deviceDescription*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedDevicesInterface, service: openArray[byte], device: openArray[byte]): string =
  let v_ms = fcQMediaServiceSupportedDevicesInterface_deviceDescription(self.h, struct_seaqt_string(data: if len(service) > 0: addr service[0] else: nil, len: csize_t(len(service))), struct_seaqt_string(data: if len(device) > 0: addr device[0] else: nil, len: csize_t(len(device))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedDevicesInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedDevicesInterface): void =
  fcQMediaServiceSupportedDevicesInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceSupportedDevicesInterface) =
  fcQMediaServiceSupportedDevicesInterface_delete(self.h)
proc defaultDevice*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceDefaultDeviceInterface, service: openArray[byte]): seq[byte] =
  var v_bytearray = fcQMediaServiceDefaultDeviceInterface_defaultDevice(self.h, struct_seaqt_string(data: if len(service) > 0: addr service[0] else: nil, len: csize_t(len(service))))
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceDefaultDeviceInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceDefaultDeviceInterface): void =
  fcQMediaServiceDefaultDeviceInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceDefaultDeviceInterface) =
  fcQMediaServiceDefaultDeviceInterface_delete(self.h)
proc cameraPosition*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceCameraInfoInterface, device: openArray[byte]): cint =
  cint(fcQMediaServiceCameraInfoInterface_cameraPosition(self.h, struct_seaqt_string(data: if len(device) > 0: addr device[0] else: nil, len: csize_t(len(device)))))

proc cameraOrientation*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceCameraInfoInterface, device: openArray[byte]): cint =
  fcQMediaServiceCameraInfoInterface_cameraOrientation(self.h, struct_seaqt_string(data: if len(device) > 0: addr device[0] else: nil, len: csize_t(len(device))))

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceCameraInfoInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceCameraInfoInterface): void =
  fcQMediaServiceCameraInfoInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceCameraInfoInterface) =
  fcQMediaServiceCameraInfoInterface_delete(self.h)
proc supportedFeatures*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceFeaturesInterface, service: openArray[byte]): cint =
  cint(fcQMediaServiceFeaturesInterface_supportedFeatures(self.h, struct_seaqt_string(data: if len(service) > 0: addr service[0] else: nil, len: csize_t(len(service)))))

proc operatorAssign*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceFeaturesInterface, fromVal: gen_qmediaserviceproviderplugin_types.QMediaServiceFeaturesInterface): void =
  fcQMediaServiceFeaturesInterface_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceFeaturesInterface) =
  fcQMediaServiceFeaturesInterface_delete(self.h)
proc metaObject*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaServiceProviderPlugin_metaObject(self.h))

proc metacast*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, param1: cstring): pointer =
  fcQMediaServiceProviderPlugin_metacast(self.h, param1)

proc metacall*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, param1: cint, param2: cint, param3: pointer): cint =
  fcQMediaServiceProviderPlugin_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring): string =
  let v_ms = fcQMediaServiceProviderPlugin_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring): string =
  let v_ms = fcQMediaServiceProviderPlugin_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc createX*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, key: openArray[char]): gen_qmediaservice_types.QMediaService =
  gen_qmediaservice_types.QMediaService(h: fcQMediaServiceProviderPlugin_createX(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))

proc release*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, service: gen_qmediaservice_types.QMediaService): void =
  fcQMediaServiceProviderPlugin_release(self.h, service.h)

proc tr*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring, c: cstring): string =
  let v_ms = fcQMediaServiceProviderPlugin_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaServiceProviderPlugin_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring, c: cstring): string =
  let v_ms = fcQMediaServiceProviderPlugin_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaServiceProviderPlugin_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQMediaServiceProviderPlugin_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin): cint =
  fcQMediaServiceProviderPlugin_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, signal: cstring): cint =
  fcQMediaServiceProviderPlugin_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQMediaServiceProviderPlugin_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaServiceProviderPlugin_staticMetaObject())
proc delete*(self: gen_qmediaserviceproviderplugin_types.QMediaServiceProviderPlugin) =
  fcQMediaServiceProviderPlugin_delete(self.h)
