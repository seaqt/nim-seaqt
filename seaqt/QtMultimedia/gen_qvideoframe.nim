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


type QVideoFrameHandleTypeEnum* = distinct cint
template NoHandle*(_: type QVideoFrameHandleTypeEnum): untyped = 0
template RhiTextureHandle*(_: type QVideoFrameHandleTypeEnum): untyped = 1


type QVideoFrameMapModeEnum* = distinct cint
template NotMapped*(_: type QVideoFrameMapModeEnum): untyped = 0
template ReadOnly*(_: type QVideoFrameMapModeEnum): untyped = 1
template WriteOnly*(_: type QVideoFrameMapModeEnum): untyped = 2
template ReadWrite*(_: type QVideoFrameMapModeEnum): untyped = 3


type QVideoFrameRotationAngleEnum* = distinct cint
template Rotation0*(_: type QVideoFrameRotationAngleEnum): untyped = 0
template Rotation90*(_: type QVideoFrameRotationAngleEnum): untyped = 90
template Rotation180*(_: type QVideoFrameRotationAngleEnum): untyped = 180
template Rotation270*(_: type QVideoFrameRotationAngleEnum): untyped = 270


type QVideoFramePaintOptionsPaintFlagEnum* = distinct cint
template DontDrawSubtitles*(_: type QVideoFramePaintOptionsPaintFlagEnum): untyped = 1


import ./gen_qvideoframe_types
export gen_qvideoframe_types

import
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ../QtGui/gen_qcolor_types,
  ../QtGui/gen_qimage_types,
  ../QtGui/gen_qpainter_types,
  ./gen_qvideoframeformat_types
export
  gen_qobjectdefs_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qcolor_types,
  gen_qimage_types,
  gen_qpainter_types,
  gen_qvideoframeformat_types

type cQVideoFrame*{.exportc: "QVideoFrame", incompleteStruct.} = object
type cQVideoFramePaintOptions*{.exportc: "QVideoFrame__PaintOptions", incompleteStruct.} = object

proc fcQVideoFrame_swap(self: pointer, other: pointer): void {.importc: "QVideoFrame_swap".}
proc fcQVideoFrame_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QVideoFrame_operatorAssign".}
proc fcQVideoFrame_operatorEqual(self: pointer, other: pointer): bool {.importc: "QVideoFrame_operatorEqual".}
proc fcQVideoFrame_operatorNotEqual(self: pointer, other: pointer): bool {.importc: "QVideoFrame_operatorNotEqual".}
proc fcQVideoFrame_isValid(self: pointer): bool {.importc: "QVideoFrame_isValid".}
proc fcQVideoFrame_pixelFormat(self: pointer): cint {.importc: "QVideoFrame_pixelFormat".}
proc fcQVideoFrame_surfaceFormat(self: pointer): pointer {.importc: "QVideoFrame_surfaceFormat".}
proc fcQVideoFrame_handleType(self: pointer): cint {.importc: "QVideoFrame_handleType".}
proc fcQVideoFrame_size(self: pointer): pointer {.importc: "QVideoFrame_size".}
proc fcQVideoFrame_width(self: pointer): cint {.importc: "QVideoFrame_width".}
proc fcQVideoFrame_height(self: pointer): cint {.importc: "QVideoFrame_height".}
proc fcQVideoFrame_isMapped(self: pointer): bool {.importc: "QVideoFrame_isMapped".}
proc fcQVideoFrame_isReadable(self: pointer): bool {.importc: "QVideoFrame_isReadable".}
proc fcQVideoFrame_isWritable(self: pointer): bool {.importc: "QVideoFrame_isWritable".}
proc fcQVideoFrame_mapMode(self: pointer): cint {.importc: "QVideoFrame_mapMode".}
proc fcQVideoFrame_map(self: pointer, mode: cint): bool {.importc: "QVideoFrame_map".}
proc fcQVideoFrame_unmap(self: pointer): void {.importc: "QVideoFrame_unmap".}
proc fcQVideoFrame_bytesPerLine(self: pointer, plane: cint): cint {.importc: "QVideoFrame_bytesPerLine".}
proc fcQVideoFrame_bitsInt(self: pointer, plane: cint): ptr uint8 {.importc: "QVideoFrame_bits_int".}
proc fcQVideoFrame_bitsConstInt(self: pointer, plane: cint): ptr uint8 {.importc: "QVideoFrame_bits_const_int".}
proc fcQVideoFrame_mappedBytes(self: pointer, plane: cint): cint {.importc: "QVideoFrame_mappedBytes".}
proc fcQVideoFrame_planeCount(self: pointer): cint {.importc: "QVideoFrame_planeCount".}
proc fcQVideoFrame_startTime(self: pointer): clonglong {.importc: "QVideoFrame_startTime".}
proc fcQVideoFrame_setStartTime(self: pointer, time: clonglong): void {.importc: "QVideoFrame_setStartTime".}
proc fcQVideoFrame_endTime(self: pointer): clonglong {.importc: "QVideoFrame_endTime".}
proc fcQVideoFrame_setEndTime(self: pointer, time: clonglong): void {.importc: "QVideoFrame_setEndTime".}
proc fcQVideoFrame_setRotationAngle(self: pointer, angle: cint): void {.importc: "QVideoFrame_setRotationAngle".}
proc fcQVideoFrame_rotationAngle(self: pointer): cint {.importc: "QVideoFrame_rotationAngle".}
proc fcQVideoFrame_setRotation(self: pointer, angle: cint): void {.importc: "QVideoFrame_setRotation".}
proc fcQVideoFrame_rotation(self: pointer): cint {.importc: "QVideoFrame_rotation".}
proc fcQVideoFrame_setMirrored(self: pointer, mirrored: bool): void {.importc: "QVideoFrame_setMirrored".}
proc fcQVideoFrame_mirrored(self: pointer): bool {.importc: "QVideoFrame_mirrored".}
proc fcQVideoFrame_setStreamFrameRate(self: pointer, rate: float64): void {.importc: "QVideoFrame_setStreamFrameRate".}
proc fcQVideoFrame_streamFrameRate(self: pointer): float64 {.importc: "QVideoFrame_streamFrameRate".}
proc fcQVideoFrame_toImage(self: pointer): pointer {.importc: "QVideoFrame_toImage".}
proc fcQVideoFrame_subtitleText(self: pointer): struct_seaqt_string {.importc: "QVideoFrame_subtitleText".}
proc fcQVideoFrame_setSubtitleText(self: pointer, text: struct_seaqt_string): void {.importc: "QVideoFrame_setSubtitleText".}
proc fcQVideoFrame_paint(self: pointer, painter: pointer, rect: pointer, options: pointer): void {.importc: "QVideoFrame_paint".}
proc fcQVideoFrame_new(): ptr cQVideoFrame {.importc: "QVideoFrame_new".}
proc fcQVideoFrame_new2(format: pointer): ptr cQVideoFrame {.importc: "QVideoFrame_new_format".}
proc fcQVideoFrame_new3(image: pointer): ptr cQVideoFrame {.importc: "QVideoFrame_new_image".}
proc fcQVideoFrame_new4(fromVal: pointer): ptr cQVideoFrame {.importc: "QVideoFrame_new_from".}
proc fcQVideoFrame_staticMetaObject(): pointer {.importc: "QVideoFrame_staticMetaObject".}
proc fcQVideoFrame_delete(self: pointer) {.importc: "QVideoFrame_delete".}
proc fcQVideoFramePaintOptions_backgroundColor(self: pointer): pointer {.importc: "QVideoFrame__PaintOptions_backgroundColor".}
proc fcQVideoFramePaintOptions_setBackgroundColor(self: pointer, backgroundColor: pointer): void {.importc: "QVideoFrame__PaintOptions_setBackgroundColor".}
proc fcQVideoFramePaintOptions_aspectRatioMode(self: pointer): cint {.importc: "QVideoFrame__PaintOptions_aspectRatioMode".}
proc fcQVideoFramePaintOptions_setAspectRatioMode(self: pointer, aspectRatioMode: cint): void {.importc: "QVideoFrame__PaintOptions_setAspectRatioMode".}
proc fcQVideoFramePaintOptions_paintFlags(self: pointer): cint {.importc: "QVideoFrame__PaintOptions_paintFlags".}
proc fcQVideoFramePaintOptions_setPaintFlags(self: pointer, paintFlags: cint): void {.importc: "QVideoFrame__PaintOptions_setPaintFlags".}
proc fcQVideoFramePaintOptions_new(): ptr cQVideoFramePaintOptions {.importc: "QVideoFrame__PaintOptions_new".}
proc fcQVideoFramePaintOptions_delete(self: pointer) {.importc: "QVideoFrame__PaintOptions_delete".}

proc swap*(self: gen_qvideoframe_types.QVideoFrame, other: gen_qvideoframe_types.QVideoFrame): void =
  fcQVideoFrame_swap(self.h, other.h)

proc operatorAssign*(self: gen_qvideoframe_types.QVideoFrame, fromVal: gen_qvideoframe_types.QVideoFrame): void =
  fcQVideoFrame_operatorAssign(self.h, fromVal.h)

proc operatorEqual*(self: gen_qvideoframe_types.QVideoFrame, other: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_operatorEqual(self.h, other.h)

proc operatorNotEqual*(self: gen_qvideoframe_types.QVideoFrame, other: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_operatorNotEqual(self.h, other.h)

proc isValid*(self: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_isValid(self.h)

proc pixelFormat*(self: gen_qvideoframe_types.QVideoFrame): cint =
  cint(fcQVideoFrame_pixelFormat(self.h))

proc surfaceFormat*(self: gen_qvideoframe_types.QVideoFrame): gen_qvideoframeformat_types.QVideoFrameFormat =
  gen_qvideoframeformat_types.QVideoFrameFormat(h: fcQVideoFrame_surfaceFormat(self.h))

proc handleType*(self: gen_qvideoframe_types.QVideoFrame): cint =
  cint(fcQVideoFrame_handleType(self.h))

proc size*(self: gen_qvideoframe_types.QVideoFrame): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQVideoFrame_size(self.h))

proc width*(self: gen_qvideoframe_types.QVideoFrame): cint =
  fcQVideoFrame_width(self.h)

proc height*(self: gen_qvideoframe_types.QVideoFrame): cint =
  fcQVideoFrame_height(self.h)

proc isMapped*(self: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_isMapped(self.h)

proc isReadable*(self: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_isReadable(self.h)

proc isWritable*(self: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_isWritable(self.h)

proc mapMode*(self: gen_qvideoframe_types.QVideoFrame): cint =
  cint(fcQVideoFrame_mapMode(self.h))

proc map*(self: gen_qvideoframe_types.QVideoFrame, mode: cint): bool =
  fcQVideoFrame_map(self.h, cint(mode))

proc unmap*(self: gen_qvideoframe_types.QVideoFrame): void =
  fcQVideoFrame_unmap(self.h)

proc bytesPerLine*(self: gen_qvideoframe_types.QVideoFrame, plane: cint): cint =
  fcQVideoFrame_bytesPerLine(self.h, plane)

proc bits*(self: gen_qvideoframe_types.QVideoFrame, plane: cint): ptr uint8 =
  fcQVideoFrame_bitsInt(self.h, plane)

proc bits2*(self: gen_qvideoframe_types.QVideoFrame, plane: cint): ptr uint8 =
  fcQVideoFrame_bitsConstInt(self.h, plane)

proc mappedBytes*(self: gen_qvideoframe_types.QVideoFrame, plane: cint): cint =
  fcQVideoFrame_mappedBytes(self.h, plane)

proc planeCount*(self: gen_qvideoframe_types.QVideoFrame): cint =
  fcQVideoFrame_planeCount(self.h)

proc startTime*(self: gen_qvideoframe_types.QVideoFrame): clonglong =
  fcQVideoFrame_startTime(self.h)

proc setStartTime*(self: gen_qvideoframe_types.QVideoFrame, time: clonglong): void =
  fcQVideoFrame_setStartTime(self.h, time)

proc endTime*(self: gen_qvideoframe_types.QVideoFrame): clonglong =
  fcQVideoFrame_endTime(self.h)

proc setEndTime*(self: gen_qvideoframe_types.QVideoFrame, time: clonglong): void =
  fcQVideoFrame_setEndTime(self.h, time)

proc setRotationAngle*(self: gen_qvideoframe_types.QVideoFrame, angle: cint): void =
  fcQVideoFrame_setRotationAngle(self.h, cint(angle))

proc rotationAngle*(self: gen_qvideoframe_types.QVideoFrame): cint =
  cint(fcQVideoFrame_rotationAngle(self.h))

proc setRotation*(self: gen_qvideoframe_types.QVideoFrame, angle: cint): void =
  fcQVideoFrame_setRotation(self.h, cint(angle))

proc rotation*(self: gen_qvideoframe_types.QVideoFrame): cint =
  cint(fcQVideoFrame_rotation(self.h))

proc setMirrored*(self: gen_qvideoframe_types.QVideoFrame, mirrored: bool): void =
  fcQVideoFrame_setMirrored(self.h, mirrored)

proc mirrored*(self: gen_qvideoframe_types.QVideoFrame): bool =
  fcQVideoFrame_mirrored(self.h)

proc setStreamFrameRate*(self: gen_qvideoframe_types.QVideoFrame, rate: float64): void =
  fcQVideoFrame_setStreamFrameRate(self.h, rate)

proc streamFrameRate*(self: gen_qvideoframe_types.QVideoFrame): float64 =
  fcQVideoFrame_streamFrameRate(self.h)

proc toImage*(self: gen_qvideoframe_types.QVideoFrame): gen_qimage_types.QImage =
  gen_qimage_types.QImage(h: fcQVideoFrame_toImage(self.h))

proc subtitleText*(self: gen_qvideoframe_types.QVideoFrame): string =
  let v_ms = fcQVideoFrame_subtitleText(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setSubtitleText*(self: gen_qvideoframe_types.QVideoFrame, text: openArray[char]): void =
  fcQVideoFrame_setSubtitleText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc paint*(self: gen_qvideoframe_types.QVideoFrame, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRectF, options: gen_qvideoframe_types.QVideoFramePaintOptions): void =
  fcQVideoFrame_paint(self.h, painter.h, rect.h, options.h)

proc create*(T: type gen_qvideoframe_types.QVideoFrame): gen_qvideoframe_types.QVideoFrame =
  let tmp = gen_qvideoframe_types.QVideoFrame(h: fcQVideoFrame_new())
  tmp
proc create*(T: type gen_qvideoframe_types.QVideoFrame,
    format: gen_qvideoframeformat_types.QVideoFrameFormat): gen_qvideoframe_types.QVideoFrame =
  let tmp = gen_qvideoframe_types.QVideoFrame(h: fcQVideoFrame_new2(format.h))
  tmp
proc create*(T: type gen_qvideoframe_types.QVideoFrame,
    image: gen_qimage_types.QImage): gen_qvideoframe_types.QVideoFrame =
  let tmp = gen_qvideoframe_types.QVideoFrame(h: fcQVideoFrame_new3(image.h))
  tmp
proc create*(T: type gen_qvideoframe_types.QVideoFrame,
    fromVal: gen_qvideoframe_types.QVideoFrame): gen_qvideoframe_types.QVideoFrame =
  let tmp = gen_qvideoframe_types.QVideoFrame(h: fcQVideoFrame_new4(fromVal.h))
  tmp
proc staticMetaObject*(_: type gen_qvideoframe_types.QVideoFrame): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQVideoFrame_staticMetaObject())
proc delete*(self: gen_qvideoframe_types.QVideoFrame) =
  fcQVideoFrame_delete(self.h)
proc backgroundColor*(self: gen_qvideoframe_types.QVideoFramePaintOptions): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQVideoFramePaintOptions_backgroundColor(self.h))

proc setBackgroundColor*(self: gen_qvideoframe_types.QVideoFramePaintOptions, backgroundColor: gen_qcolor_types.QColor): void =
  fcQVideoFramePaintOptions_setBackgroundColor(self.h, backgroundColor.h)

proc aspectRatioMode*(self: gen_qvideoframe_types.QVideoFramePaintOptions): cint =
  cint(fcQVideoFramePaintOptions_aspectRatioMode(self.h))

proc setAspectRatioMode*(self: gen_qvideoframe_types.QVideoFramePaintOptions, aspectRatioMode: cint): void =
  fcQVideoFramePaintOptions_setAspectRatioMode(self.h, cint(aspectRatioMode))

proc paintFlags*(self: gen_qvideoframe_types.QVideoFramePaintOptions): cint =
  cint(fcQVideoFramePaintOptions_paintFlags(self.h))

proc setPaintFlags*(self: gen_qvideoframe_types.QVideoFramePaintOptions, paintFlags: cint): void =
  fcQVideoFramePaintOptions_setPaintFlags(self.h, cint(paintFlags))

proc create*(T: type gen_qvideoframe_types.QVideoFramePaintOptions): gen_qvideoframe_types.QVideoFramePaintOptions =
  let tmp = gen_qvideoframe_types.QVideoFramePaintOptions(h: fcQVideoFramePaintOptions_new())
  tmp
proc delete*(self: gen_qvideoframe_types.QVideoFramePaintOptions) =
  fcQVideoFramePaintOptions_delete(self.h)
