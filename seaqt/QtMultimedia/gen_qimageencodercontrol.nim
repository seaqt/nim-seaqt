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


{.compile("gen_qimageencodercontrol.cpp", QtMultimediaCFlags).}


import ./gen_qimageencodercontrol_types
export gen_qimageencodercontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qsize_types,
  ./gen_qmediacontrol,
  ./gen_qmediaencodersettings_types
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qsize_types,
  gen_qmediacontrol,
  gen_qmediaencodersettings_types

type cQImageEncoderControl*{.exportc: "QImageEncoderControl", incompleteStruct.} = object

proc fcQImageEncoderControl_metaObject(self: pointer): pointer {.importc: "QImageEncoderControl_metaObject".}
proc fcQImageEncoderControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QImageEncoderControl_metacast".}
proc fcQImageEncoderControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QImageEncoderControl_metacall".}
proc fcQImageEncoderControl_trS(s: cstring): struct_seaqt_string {.importc: "QImageEncoderControl_tr_s".}
proc fcQImageEncoderControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QImageEncoderControl_trUtf8_s".}
proc fcQImageEncoderControl_supportedImageCodecs(self: pointer): struct_seaqt_array {.importc: "QImageEncoderControl_supportedImageCodecs".}
proc fcQImageEncoderControl_imageCodecDescription(self: pointer, codec: struct_seaqt_string): struct_seaqt_string {.importc: "QImageEncoderControl_imageCodecDescription".}
proc fcQImageEncoderControl_supportedResolutions(self: pointer, settings: pointer, continuous: ptr bool): struct_seaqt_array {.importc: "QImageEncoderControl_supportedResolutions".}
proc fcQImageEncoderControl_imageSettings(self: pointer): pointer {.importc: "QImageEncoderControl_imageSettings".}
proc fcQImageEncoderControl_setImageSettings(self: pointer, settings: pointer): void {.importc: "QImageEncoderControl_setImageSettings".}
proc fcQImageEncoderControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QImageEncoderControl_tr_s_c".}
proc fcQImageEncoderControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QImageEncoderControl_tr_s_c_n".}
proc fcQImageEncoderControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QImageEncoderControl_trUtf8_s_c".}
proc fcQImageEncoderControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QImageEncoderControl_trUtf8_s_c_n".}
proc fcQImageEncoderControl_protectedbase_sender(self: pointer): pointer {.importc: "QImageEncoderControl_protectedbase_sender".}
proc fcQImageEncoderControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QImageEncoderControl_protectedbase_senderSignalIndex".}
proc fcQImageEncoderControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QImageEncoderControl_protectedbase_receivers".}
proc fcQImageEncoderControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QImageEncoderControl_protectedbase_isSignalConnected".}
proc fcQImageEncoderControl_staticMetaObject(): pointer {.importc: "QImageEncoderControl_staticMetaObject".}
proc fcQImageEncoderControl_delete(self: pointer) {.importc: "QImageEncoderControl_delete".}

proc metaObject*(self: gen_qimageencodercontrol_types.QImageEncoderControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQImageEncoderControl_metaObject(self.h))

proc metacast*(self: gen_qimageencodercontrol_types.QImageEncoderControl, param1: cstring): pointer =
  fcQImageEncoderControl_metacast(self.h, param1)

proc metacall*(self: gen_qimageencodercontrol_types.QImageEncoderControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQImageEncoderControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring): string =
  let v_ms = fcQImageEncoderControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring): string =
  let v_ms = fcQImageEncoderControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedImageCodecs*(self: gen_qimageencodercontrol_types.QImageEncoderControl): seq[string] =
  var v_ma = fcQImageEncoderControl_supportedImageCodecs(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc imageCodecDescription*(self: gen_qimageencodercontrol_types.QImageEncoderControl, codec: openArray[char]): string =
  let v_ms = fcQImageEncoderControl_imageCodecDescription(self.h, struct_seaqt_string(data: if len(codec) > 0: addr codec[0] else: nil, len: csize_t(len(codec))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedResolutions*(self: gen_qimageencodercontrol_types.QImageEncoderControl, settings: gen_qmediaencodersettings_types.QImageEncoderSettings, continuous: ptr bool): seq[gen_qsize_types.QSize] =
  var v_ma = fcQImageEncoderControl_supportedResolutions(self.h, settings.h, continuous)
  var vx_ret = newSeq[gen_qsize_types.QSize](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qsize_types.QSize(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc imageSettings*(self: gen_qimageencodercontrol_types.QImageEncoderControl): gen_qmediaencodersettings_types.QImageEncoderSettings =
  gen_qmediaencodersettings_types.QImageEncoderSettings(h: fcQImageEncoderControl_imageSettings(self.h))

proc setImageSettings*(self: gen_qimageencodercontrol_types.QImageEncoderControl, settings: gen_qmediaencodersettings_types.QImageEncoderSettings): void =
  fcQImageEncoderControl_setImageSettings(self.h, settings.h)

proc tr*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring, c: cstring): string =
  let v_ms = fcQImageEncoderControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQImageEncoderControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring, c: cstring): string =
  let v_ms = fcQImageEncoderControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qimageencodercontrol_types.QImageEncoderControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQImageEncoderControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qimageencodercontrol_types.QImageEncoderControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQImageEncoderControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qimageencodercontrol_types.QImageEncoderControl): cint =
  fcQImageEncoderControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qimageencodercontrol_types.QImageEncoderControl, signal: cstring): cint =
  fcQImageEncoderControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qimageencodercontrol_types.QImageEncoderControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQImageEncoderControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qimageencodercontrol_types.QImageEncoderControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQImageEncoderControl_staticMetaObject())
proc delete*(self: gen_qimageencodercontrol_types.QImageEncoderControl) =
  fcQImageEncoderControl_delete(self.h)
