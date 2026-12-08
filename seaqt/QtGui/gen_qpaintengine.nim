import ./qtgui_pkg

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


type QTextItemRenderFlagEnum* = distinct cint
template RightToLeft*(_: type QTextItemRenderFlagEnum): untyped = 1
template Overline*(_: type QTextItemRenderFlagEnum): untyped = 16
template Underline*(_: type QTextItemRenderFlagEnum): untyped = 32
template StrikeOut*(_: type QTextItemRenderFlagEnum): untyped = 64
template Dummy*(_: type QTextItemRenderFlagEnum): untyped = 4294967295


type QPaintEnginePaintEngineFeatureEnum* = distinct cint
template PrimitiveTransform*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 1
template PatternTransform*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 2
template PixmapTransform*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 4
template PatternBrush*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 8
template LinearGradientFill*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 16
template RadialGradientFill*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 32
template ConicalGradientFill*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 64
template AlphaBlend*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 128
template PorterDuff*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 256
template PainterPaths*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 512
template Antialiasing*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 1024
template BrushStroke*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 2048
template ConstantOpacity*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 4096
template MaskedBrush*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 8192
template PerspectiveTransform*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 16384
template BlendModes*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 32768
template ObjectBoundingModeGradients*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 65536
template RasterOpModes*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 131072
template PaintOutsidePaintEvent*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 536870912
template AllFeatures*(_: type QPaintEnginePaintEngineFeatureEnum): untyped = 4294967295


type QPaintEngineDirtyFlagEnum* = distinct cint
template DirtyPen*(_: type QPaintEngineDirtyFlagEnum): untyped = 1
template DirtyBrush*(_: type QPaintEngineDirtyFlagEnum): untyped = 2
template DirtyBrushOrigin*(_: type QPaintEngineDirtyFlagEnum): untyped = 4
template DirtyFont*(_: type QPaintEngineDirtyFlagEnum): untyped = 8
template DirtyBackground*(_: type QPaintEngineDirtyFlagEnum): untyped = 16
template DirtyBackgroundMode*(_: type QPaintEngineDirtyFlagEnum): untyped = 32
template DirtyTransform*(_: type QPaintEngineDirtyFlagEnum): untyped = 64
template DirtyClipRegion*(_: type QPaintEngineDirtyFlagEnum): untyped = 128
template DirtyClipPath*(_: type QPaintEngineDirtyFlagEnum): untyped = 256
template DirtyHints*(_: type QPaintEngineDirtyFlagEnum): untyped = 512
template DirtyCompositionMode*(_: type QPaintEngineDirtyFlagEnum): untyped = 1024
template DirtyClipEnabled*(_: type QPaintEngineDirtyFlagEnum): untyped = 2048
template DirtyOpacity*(_: type QPaintEngineDirtyFlagEnum): untyped = 4096
template AllDirty*(_: type QPaintEngineDirtyFlagEnum): untyped = 65535


type QPaintEnginePolygonDrawModeEnum* = distinct cint
template OddEvenMode*(_: type QPaintEnginePolygonDrawModeEnum): untyped = 0
template WindingMode*(_: type QPaintEnginePolygonDrawModeEnum): untyped = 1
template ConvexMode*(_: type QPaintEnginePolygonDrawModeEnum): untyped = 2
template PolylineMode*(_: type QPaintEnginePolygonDrawModeEnum): untyped = 3


type QPaintEngineTypeEnum* = distinct cint
template X11*(_: type QPaintEngineTypeEnum): untyped = 0
template Windows*(_: type QPaintEngineTypeEnum): untyped = 1
template QuickDraw*(_: type QPaintEngineTypeEnum): untyped = 2
template CoreGraphics*(_: type QPaintEngineTypeEnum): untyped = 3
template MacPrinter*(_: type QPaintEngineTypeEnum): untyped = 4
template QWindowSystem*(_: type QPaintEngineTypeEnum): untyped = 5
template OpenGL*(_: type QPaintEngineTypeEnum): untyped = 6
template Picture*(_: type QPaintEngineTypeEnum): untyped = 7
template SVG*(_: type QPaintEngineTypeEnum): untyped = 8
template Raster*(_: type QPaintEngineTypeEnum): untyped = 9
template Direct3D*(_: type QPaintEngineTypeEnum): untyped = 10
template Pdf*(_: type QPaintEngineTypeEnum): untyped = 11
template OpenVG*(_: type QPaintEngineTypeEnum): untyped = 12
template OpenGL2*(_: type QPaintEngineTypeEnum): untyped = 13
template PaintBuffer*(_: type QPaintEngineTypeEnum): untyped = 14
template Blitter*(_: type QPaintEngineTypeEnum): untyped = 15
template Direct2D*(_: type QPaintEngineTypeEnum): untyped = 16
template User*(_: type QPaintEngineTypeEnum): untyped = 50
template MaxUser*(_: type QPaintEngineTypeEnum): untyped = 100


import ./gen_qpaintengine_types
export gen_qpaintengine_types

import
  ../QtCore/gen_qline_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ./gen_qbrush_types,
  ./gen_qfont_types,
  ./gen_qimage_types,
  ./gen_qpaintdevice_types,
  ./gen_qpainter_types,
  ./gen_qpainterpath_types,
  ./gen_qpen_types,
  ./gen_qpixmap_types,
  ./gen_qregion_types,
  ./gen_qtransform_types
export
  gen_qline_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qbrush_types,
  gen_qfont_types,
  gen_qimage_types,
  gen_qpaintdevice_types,
  gen_qpainter_types,
  gen_qpainterpath_types,
  gen_qpen_types,
  gen_qpixmap_types,
  gen_qregion_types,
  gen_qtransform_types

type cQTextItem*{.exportc: "QTextItem", incompleteStruct.} = object
type cQPaintEngine*{.exportc: "QPaintEngine", incompleteStruct.} = object
type cQPaintEngineState*{.exportc: "QPaintEngineState", incompleteStruct.} = object

proc fcQTextItem_descent(self: pointer): float64 {.importc: "QTextItem_descent".}
proc fcQTextItem_ascent(self: pointer): float64 {.importc: "QTextItem_ascent".}
proc fcQTextItem_width(self: pointer): float64 {.importc: "QTextItem_width".}
proc fcQTextItem_renderFlags(self: pointer): cint {.importc: "QTextItem_renderFlags".}
proc fcQTextItem_text(self: pointer): struct_seaqt_string {.importc: "QTextItem_text".}
proc fcQTextItem_font(self: pointer): pointer {.importc: "QTextItem_font".}
proc fcQTextItem_new(): ptr cQTextItem {.importc: "QTextItem_new".}
proc fcQTextItem_new2(fromVal: pointer): ptr cQTextItem {.importc: "QTextItem_new_from".}
proc fcQPaintEngine_isActive(self: pointer): bool {.importc: "QPaintEngine_isActive".}
proc fcQPaintEngine_setActive(self: pointer, newState: bool): void {.importc: "QPaintEngine_setActive".}
proc fcQPaintEngine_begin(self: pointer, pdev: pointer): bool {.importc: "QPaintEngine_begin".}
proc fcQPaintEngine_endX(self: pointer): bool {.importc: "QPaintEngine_end".}
proc fcQPaintEngine_updateState(self: pointer, state: pointer): void {.importc: "QPaintEngine_updateState".}
proc fcQPaintEngine_drawRects_QRectInt(self: pointer, rects: pointer, rectCount: cint): void {.importc: "QPaintEngine_drawRects_QRect_int".}
proc fcQPaintEngine_drawRects_QRectFInt(self: pointer, rects: pointer, rectCount: cint): void {.importc: "QPaintEngine_drawRects_QRectF_int".}
proc fcQPaintEngine_drawLines_QLineInt(self: pointer, lines: pointer, lineCount: cint): void {.importc: "QPaintEngine_drawLines_QLine_int".}
proc fcQPaintEngine_drawLines_QLineFInt(self: pointer, lines: pointer, lineCount: cint): void {.importc: "QPaintEngine_drawLines_QLineF_int".}
proc fcQPaintEngine_drawEllipse_QRectF(self: pointer, r: pointer): void {.importc: "QPaintEngine_drawEllipse_QRectF".}
proc fcQPaintEngine_drawEllipse_QRect(self: pointer, r: pointer): void {.importc: "QPaintEngine_drawEllipse_QRect".}
proc fcQPaintEngine_drawPath(self: pointer, path: pointer): void {.importc: "QPaintEngine_drawPath".}
proc fcQPaintEngine_drawPoints_QPointFInt(self: pointer, points: pointer, pointCount: cint): void {.importc: "QPaintEngine_drawPoints_QPointF_int".}
proc fcQPaintEngine_drawPoints_QPointInt(self: pointer, points: pointer, pointCount: cint): void {.importc: "QPaintEngine_drawPoints_QPoint_int".}
proc fcQPaintEngine_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.importc: "QPaintEngine_drawPolygon_QPointF_int_QPaintEngine_PolygonDrawMode".}
proc fcQPaintEngine_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.importc: "QPaintEngine_drawPolygon_QPoint_int_QPaintEngine_PolygonDrawMode".}
proc fcQPaintEngine_drawPixmap(self: pointer, r: pointer, pm: pointer, sr: pointer): void {.importc: "QPaintEngine_drawPixmap".}
proc fcQPaintEngine_drawTextItem(self: pointer, p: pointer, textItem: pointer): void {.importc: "QPaintEngine_drawTextItem".}
proc fcQPaintEngine_drawTiledPixmap(self: pointer, r: pointer, pixmap: pointer, s: pointer): void {.importc: "QPaintEngine_drawTiledPixmap".}
proc fcQPaintEngine_drawImage(self: pointer, r: pointer, pm: pointer, sr: pointer, flags: cint): void {.importc: "QPaintEngine_drawImage".}
proc fcQPaintEngine_setPaintDevice(self: pointer, device: pointer): void {.importc: "QPaintEngine_setPaintDevice".}
proc fcQPaintEngine_paintDevice(self: pointer): pointer {.importc: "QPaintEngine_paintDevice".}
proc fcQPaintEngine_setSystemClip(self: pointer, baseClip: pointer): void {.importc: "QPaintEngine_setSystemClip".}
proc fcQPaintEngine_systemClip(self: pointer): pointer {.importc: "QPaintEngine_systemClip".}
proc fcQPaintEngine_setSystemRect(self: pointer, rect: pointer): void {.importc: "QPaintEngine_setSystemRect".}
proc fcQPaintEngine_systemRect(self: pointer): pointer {.importc: "QPaintEngine_systemRect".}
proc fcQPaintEngine_coordinateOffset(self: pointer): pointer {.importc: "QPaintEngine_coordinateOffset".}
proc fcQPaintEngine_typeX(self: pointer): cint {.importc: "QPaintEngine_type".}
proc fcQPaintEngine_fixNegRect(self: pointer, x: ptr cint, y: ptr cint, w: ptr cint, h: ptr cint): void {.importc: "QPaintEngine_fix_neg_rect".}
proc fcQPaintEngine_testDirty(self: pointer, df: cint): bool {.importc: "QPaintEngine_testDirty".}
proc fcQPaintEngine_setDirty(self: pointer, df: cint): void {.importc: "QPaintEngine_setDirty".}
proc fcQPaintEngine_clearDirty(self: pointer, df: cint): void {.importc: "QPaintEngine_clearDirty".}
proc fcQPaintEngine_hasFeature(self: pointer, feature: cint): bool {.importc: "QPaintEngine_hasFeature".}
proc fcQPaintEngine_painter(self: pointer): pointer {.importc: "QPaintEngine_painter".}
proc fcQPaintEngine_syncState(self: pointer): void {.importc: "QPaintEngine_syncState".}
proc fcQPaintEngine_isExtended(self: pointer): bool {.importc: "QPaintEngine_isExtended".}
proc fcQPaintEngine_createPixmap(self: pointer, size: pointer): pointer {.importc: "QPaintEngine_createPixmap".}
proc fcQPaintEngine_createPixmapFromImage(self: pointer, image: pointer, flags: cint): pointer {.importc: "QPaintEngine_createPixmapFromImage".}
proc fcQPaintEngine_vdata(self: pointer): ptr pointer {.importc: "QPaintEngine_vdata".}
proc fvdata_cQPaintEngine(self: pointer): pointer {.importc: "vdata_QPaintEngine".}

type cQPaintEngineVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  begin*: proc(self: pointer, pdev: pointer): bool {.cdecl, raises: [], gcsafe.}
  endX*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  updateState*: proc(self: pointer, state: pointer): void {.cdecl, raises: [], gcsafe.}
  drawRects_QRectInt*: proc(self: pointer, rects: pointer, rectCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawRects_QRectFInt*: proc(self: pointer, rects: pointer, rectCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawLines_QLineInt*: proc(self: pointer, lines: pointer, lineCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawLines_QLineFInt*: proc(self: pointer, lines: pointer, lineCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawEllipse_QRectF*: proc(self: pointer, r: pointer): void {.cdecl, raises: [], gcsafe.}
  drawEllipse_QRect*: proc(self: pointer, r: pointer): void {.cdecl, raises: [], gcsafe.}
  drawPath*: proc(self: pointer, path: pointer): void {.cdecl, raises: [], gcsafe.}
  drawPoints_QPointFInt*: proc(self: pointer, points: pointer, pointCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawPoints_QPointInt*: proc(self: pointer, points: pointer, pointCount: cint): void {.cdecl, raises: [], gcsafe.}
  drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode*: proc(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl, raises: [], gcsafe.}
  drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode*: proc(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl, raises: [], gcsafe.}
  drawPixmap*: proc(self: pointer, r: pointer, pm: pointer, sr: pointer): void {.cdecl, raises: [], gcsafe.}
  drawTextItem*: proc(self: pointer, p: pointer, textItem: pointer): void {.cdecl, raises: [], gcsafe.}
  drawTiledPixmap*: proc(self: pointer, r: pointer, pixmap: pointer, s: pointer): void {.cdecl, raises: [], gcsafe.}
  drawImage*: proc(self: pointer, r: pointer, pm: pointer, sr: pointer, flags: cint): void {.cdecl, raises: [], gcsafe.}
  coordinateOffset*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  typeX*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  createPixmap*: proc(self: pointer, size: pointer): pointer {.cdecl, raises: [], gcsafe.}
  createPixmapFromImage*: proc(self: pointer, image: pointer, flags: cint): pointer {.cdecl, raises: [], gcsafe.}
proc fcQPaintEngine_virtualbase_drawRects_QRectInt(self: pointer, rects: pointer, rectCount: cint): void {.importc: "QPaintEngine_virtualbase_drawRects_QRect_int".}
proc fcQPaintEngine_virtualbase_drawRects_QRectFInt(self: pointer, rects: pointer, rectCount: cint): void {.importc: "QPaintEngine_virtualbase_drawRects_QRectF_int".}
proc fcQPaintEngine_virtualbase_drawLines_QLineInt(self: pointer, lines: pointer, lineCount: cint): void {.importc: "QPaintEngine_virtualbase_drawLines_QLine_int".}
proc fcQPaintEngine_virtualbase_drawLines_QLineFInt(self: pointer, lines: pointer, lineCount: cint): void {.importc: "QPaintEngine_virtualbase_drawLines_QLineF_int".}
proc fcQPaintEngine_virtualbase_drawEllipse_QRectF(self: pointer, r: pointer): void {.importc: "QPaintEngine_virtualbase_drawEllipse_QRectF".}
proc fcQPaintEngine_virtualbase_drawEllipse_QRect(self: pointer, r: pointer): void {.importc: "QPaintEngine_virtualbase_drawEllipse_QRect".}
proc fcQPaintEngine_virtualbase_drawPath(self: pointer, path: pointer): void {.importc: "QPaintEngine_virtualbase_drawPath".}
proc fcQPaintEngine_virtualbase_drawPoints_QPointFInt(self: pointer, points: pointer, pointCount: cint): void {.importc: "QPaintEngine_virtualbase_drawPoints_QPointF_int".}
proc fcQPaintEngine_virtualbase_drawPoints_QPointInt(self: pointer, points: pointer, pointCount: cint): void {.importc: "QPaintEngine_virtualbase_drawPoints_QPoint_int".}
proc fcQPaintEngine_virtualbase_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.importc: "QPaintEngine_virtualbase_drawPolygon_QPointF_int_QPaintEngine_PolygonDrawMode".}
proc fcQPaintEngine_virtualbase_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.importc: "QPaintEngine_virtualbase_drawPolygon_QPoint_int_QPaintEngine_PolygonDrawMode".}
proc fcQPaintEngine_virtualbase_drawTextItem(self: pointer, p: pointer, textItem: pointer): void {.importc: "QPaintEngine_virtualbase_drawTextItem".}
proc fcQPaintEngine_virtualbase_drawTiledPixmap(self: pointer, r: pointer, pixmap: pointer, s: pointer): void {.importc: "QPaintEngine_virtualbase_drawTiledPixmap".}
proc fcQPaintEngine_virtualbase_drawImage(self: pointer, r: pointer, pm: pointer, sr: pointer, flags: cint): void {.importc: "QPaintEngine_virtualbase_drawImage".}
proc fcQPaintEngine_virtualbase_coordinateOffset(self: pointer): pointer {.importc: "QPaintEngine_virtualbase_coordinateOffset".}
proc fcQPaintEngine_virtualbase_createPixmap(self: pointer, size: pointer): pointer {.importc: "QPaintEngine_virtualbase_createPixmap".}
proc fcQPaintEngine_virtualbase_createPixmapFromImage(self: pointer, image: pointer, flags: cint): pointer {.importc: "QPaintEngine_virtualbase_createPixmapFromImage".}
proc fcQPaintEngine_new(vtbl: pointer, vdata: csize_t): ptr cQPaintEngine {.importc: "QPaintEngine_new".}
proc fcQPaintEngine_new2(vtbl: pointer, vdata: csize_t, features: cint): ptr cQPaintEngine {.importc: "QPaintEngine_new_features".}
proc fcQPaintEngineState_state(self: pointer): cint {.importc: "QPaintEngineState_state".}
proc fcQPaintEngineState_pen(self: pointer): pointer {.importc: "QPaintEngineState_pen".}
proc fcQPaintEngineState_brush(self: pointer): pointer {.importc: "QPaintEngineState_brush".}
proc fcQPaintEngineState_brushOrigin(self: pointer): pointer {.importc: "QPaintEngineState_brushOrigin".}
proc fcQPaintEngineState_backgroundBrush(self: pointer): pointer {.importc: "QPaintEngineState_backgroundBrush".}
proc fcQPaintEngineState_backgroundMode(self: pointer): cint {.importc: "QPaintEngineState_backgroundMode".}
proc fcQPaintEngineState_font(self: pointer): pointer {.importc: "QPaintEngineState_font".}
proc fcQPaintEngineState_transform(self: pointer): pointer {.importc: "QPaintEngineState_transform".}
proc fcQPaintEngineState_clipOperation(self: pointer): cint {.importc: "QPaintEngineState_clipOperation".}
proc fcQPaintEngineState_clipRegion(self: pointer): pointer {.importc: "QPaintEngineState_clipRegion".}
proc fcQPaintEngineState_clipPath(self: pointer): pointer {.importc: "QPaintEngineState_clipPath".}
proc fcQPaintEngineState_isClipEnabled(self: pointer): bool {.importc: "QPaintEngineState_isClipEnabled".}
proc fcQPaintEngineState_renderHints(self: pointer): cint {.importc: "QPaintEngineState_renderHints".}
proc fcQPaintEngineState_compositionMode(self: pointer): cint {.importc: "QPaintEngineState_compositionMode".}
proc fcQPaintEngineState_opacity(self: pointer): float64 {.importc: "QPaintEngineState_opacity".}
proc fcQPaintEngineState_painter(self: pointer): pointer {.importc: "QPaintEngineState_painter".}
proc fcQPaintEngineState_brushNeedsResolving(self: pointer): bool {.importc: "QPaintEngineState_brushNeedsResolving".}
proc fcQPaintEngineState_penNeedsResolving(self: pointer): bool {.importc: "QPaintEngineState_penNeedsResolving".}
proc fcQPaintEngineState_new(): ptr cQPaintEngineState {.importc: "QPaintEngineState_new".}

proc descent*(self: gen_qpaintengine_types.QTextItem): float64 =
  fcQTextItem_descent(self.h)

proc ascent*(self: gen_qpaintengine_types.QTextItem): float64 =
  fcQTextItem_ascent(self.h)

proc width*(self: gen_qpaintengine_types.QTextItem): float64 =
  fcQTextItem_width(self.h)

proc renderFlags*(self: gen_qpaintengine_types.QTextItem): cint =
  cint(fcQTextItem_renderFlags(self.h))

proc text*(self: gen_qpaintengine_types.QTextItem): string =
  let v_ms = fcQTextItem_text(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc font*(self: gen_qpaintengine_types.QTextItem): gen_qfont_types.QFont =
  gen_qfont_types.QFont(h: fcQTextItem_font(self.h), owned: true)

proc create*(T: type gen_qpaintengine_types.QTextItem): gen_qpaintengine_types.QTextItem =
  let tmp = gen_qpaintengine_types.QTextItem(h: fcQTextItem_new(), owned: true)
  tmp
proc create*(T: type gen_qpaintengine_types.QTextItem,
    fromVal: gen_qpaintengine_types.QTextItem): gen_qpaintengine_types.QTextItem =
  let tmp = gen_qpaintengine_types.QTextItem(h: fcQTextItem_new2(fromVal.h), owned: true)
  tmp
proc isActive*(self: gen_qpaintengine_types.QPaintEngine): bool =
  fcQPaintEngine_isActive(self.h)

proc setActive*(self: gen_qpaintengine_types.QPaintEngine, newState: bool): void =
  fcQPaintEngine_setActive(self.h, newState)

proc begin*(self: gen_qpaintengine_types.QPaintEngine, pdev: gen_qpaintdevice_types.QPaintDevice): bool =
  fcQPaintEngine_begin(self.h, pdev.h)

proc endX*(self: gen_qpaintengine_types.QPaintEngine): bool =
  fcQPaintEngine_endX(self.h)

proc updateState*(self: gen_qpaintengine_types.QPaintEngine, state: gen_qpaintengine_types.QPaintEngineState): void =
  fcQPaintEngine_updateState(self.h, state.h)

proc drawRects*(self: gen_qpaintengine_types.QPaintEngine, rects: gen_qrect_types.QRect, rectCount: cint): void =
  fcQPaintEngine_drawRects_QRectInt(self.h, rects.h, rectCount)

proc drawRects*(self: gen_qpaintengine_types.QPaintEngine, rects: gen_qrect_types.QRectF, rectCount: cint): void =
  fcQPaintEngine_drawRects_QRectFInt(self.h, rects.h, rectCount)

proc drawLines*(self: gen_qpaintengine_types.QPaintEngine, lines: gen_qline_types.QLine, lineCount: cint): void =
  fcQPaintEngine_drawLines_QLineInt(self.h, lines.h, lineCount)

proc drawLines*(self: gen_qpaintengine_types.QPaintEngine, lines: gen_qline_types.QLineF, lineCount: cint): void =
  fcQPaintEngine_drawLines_QLineFInt(self.h, lines.h, lineCount)

proc drawEllipse*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF): void =
  fcQPaintEngine_drawEllipse_QRectF(self.h, r.h)

proc drawEllipse*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRect): void =
  fcQPaintEngine_drawEllipse_QRect(self.h, r.h)

proc drawPath*(self: gen_qpaintengine_types.QPaintEngine, path: gen_qpainterpath_types.QPainterPath): void =
  fcQPaintEngine_drawPath(self.h, path.h)

proc drawPoints*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint): void =
  fcQPaintEngine_drawPoints_QPointFInt(self.h, points.h, pointCount)

proc drawPoints*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint): void =
  fcQPaintEngine_drawPoints_QPointInt(self.h, points.h, pointCount)

proc drawPolygon*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint, mode: cint): void =
  fcQPaintEngine_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self.h, points.h, pointCount, cint(mode))

proc drawPolygon*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint, mode: cint): void =
  fcQPaintEngine_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self.h, points.h, pointCount, cint(mode))

proc drawPixmap*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qpixmap_types.QPixmap, sr: gen_qrect_types.QRectF): void =
  fcQPaintEngine_drawPixmap(self.h, r.h, pm.h, sr.h)

proc drawTextItem*(self: gen_qpaintengine_types.QPaintEngine, p: gen_qpoint_types.QPointF, textItem: gen_qpaintengine_types.QTextItem): void =
  fcQPaintEngine_drawTextItem(self.h, p.h, textItem.h)

proc drawTiledPixmap*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF, pixmap: gen_qpixmap_types.QPixmap, s: gen_qpoint_types.QPointF): void =
  fcQPaintEngine_drawTiledPixmap(self.h, r.h, pixmap.h, s.h)

proc drawImage*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qimage_types.QImage, sr: gen_qrect_types.QRectF, flags: cint): void =
  fcQPaintEngine_drawImage(self.h, r.h, pm.h, sr.h, cint(flags))

proc setPaintDevice*(self: gen_qpaintengine_types.QPaintEngine, device: gen_qpaintdevice_types.QPaintDevice): void =
  fcQPaintEngine_setPaintDevice(self.h, device.h)

proc paintDevice*(self: gen_qpaintengine_types.QPaintEngine): gen_qpaintdevice_types.QPaintDevice =
  gen_qpaintdevice_types.QPaintDevice(h: fcQPaintEngine_paintDevice(self.h), owned: false)

proc setSystemClip*(self: gen_qpaintengine_types.QPaintEngine, baseClip: gen_qregion_types.QRegion): void =
  fcQPaintEngine_setSystemClip(self.h, baseClip.h)

proc systemClip*(self: gen_qpaintengine_types.QPaintEngine): gen_qregion_types.QRegion =
  gen_qregion_types.QRegion(h: fcQPaintEngine_systemClip(self.h), owned: true)

proc setSystemRect*(self: gen_qpaintengine_types.QPaintEngine, rect: gen_qrect_types.QRect): void =
  fcQPaintEngine_setSystemRect(self.h, rect.h)

proc systemRect*(self: gen_qpaintengine_types.QPaintEngine): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQPaintEngine_systemRect(self.h), owned: true)

proc coordinateOffset*(self: gen_qpaintengine_types.QPaintEngine): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQPaintEngine_coordinateOffset(self.h), owned: true)

proc typeX*(self: gen_qpaintengine_types.QPaintEngine): cint =
  cint(fcQPaintEngine_typeX(self.h))

proc fixNegRect*(self: gen_qpaintengine_types.QPaintEngine, x: ptr cint, y: ptr cint, w: ptr cint, h: ptr cint): void =
  fcQPaintEngine_fixNegRect(self.h, x, y, w, h)

proc testDirty*(self: gen_qpaintengine_types.QPaintEngine, df: cint): bool =
  fcQPaintEngine_testDirty(self.h, cint(df))

proc setDirty*(self: gen_qpaintengine_types.QPaintEngine, df: cint): void =
  fcQPaintEngine_setDirty(self.h, cint(df))

proc clearDirty*(self: gen_qpaintengine_types.QPaintEngine, df: cint): void =
  fcQPaintEngine_clearDirty(self.h, cint(df))

proc hasFeature*(self: gen_qpaintengine_types.QPaintEngine, feature: cint): bool =
  fcQPaintEngine_hasFeature(self.h, cint(feature))

proc painter*(self: gen_qpaintengine_types.QPaintEngine): gen_qpainter_types.QPainter =
  gen_qpainter_types.QPainter(h: fcQPaintEngine_painter(self.h), owned: false)

proc syncState*(self: gen_qpaintengine_types.QPaintEngine): void =
  fcQPaintEngine_syncState(self.h)

proc isExtended*(self: gen_qpaintengine_types.QPaintEngine): bool =
  fcQPaintEngine_isExtended(self.h)

proc createPixmap*(self: gen_qpaintengine_types.QPaintEngine, size: gen_qsize_types.QSize): gen_qpixmap_types.QPixmap =
  gen_qpixmap_types.QPixmap(h: fcQPaintEngine_createPixmap(self.h, size.h), owned: true)

proc createPixmapFromImage*(self: gen_qpaintengine_types.QPaintEngine, image: gen_qimage_types.QImage, flags: cint): gen_qpixmap_types.QPixmap =
  gen_qpixmap_types.QPixmap(h: fcQPaintEngine_createPixmapFromImage(self.h, image.h, cint(flags)), owned: true)

type QPaintEnginebeginProc* = proc(self: QPaintEngine, pdev: gen_qpaintdevice_types.QPaintDevice): bool {.raises: [], gcsafe.}
type QPaintEngineendXProc* = proc(self: QPaintEngine): bool {.raises: [], gcsafe.}
type QPaintEngineupdateStateProc* = proc(self: QPaintEngine, state: gen_qpaintengine_types.QPaintEngineState): void {.raises: [], gcsafe.}
type QPaintEnginedrawRects_QRectIntProc* = proc(self: QPaintEngine, rects: gen_qrect_types.QRect, rectCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawRects_QRectFIntProc* = proc(self: QPaintEngine, rects: gen_qrect_types.QRectF, rectCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawLines_QLineIntProc* = proc(self: QPaintEngine, lines: gen_qline_types.QLine, lineCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawLines_QLineFIntProc* = proc(self: QPaintEngine, lines: gen_qline_types.QLineF, lineCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawEllipse_QRectFProc* = proc(self: QPaintEngine, r: gen_qrect_types.QRectF): void {.raises: [], gcsafe.}
type QPaintEnginedrawEllipse_QRectProc* = proc(self: QPaintEngine, r: gen_qrect_types.QRect): void {.raises: [], gcsafe.}
type QPaintEnginedrawPathProc* = proc(self: QPaintEngine, path: gen_qpainterpath_types.QPainterPath): void {.raises: [], gcsafe.}
type QPaintEnginedrawPoints_QPointFIntProc* = proc(self: QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawPoints_QPointIntProc* = proc(self: QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawPolygon_QPointFInt_QPaintEngine_PolygonDrawModeProc* = proc(self: QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint, mode: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawPolygon_QPointInt_QPaintEngine_PolygonDrawModeProc* = proc(self: QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint, mode: cint): void {.raises: [], gcsafe.}
type QPaintEnginedrawPixmapProc* = proc(self: QPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qpixmap_types.QPixmap, sr: gen_qrect_types.QRectF): void {.raises: [], gcsafe.}
type QPaintEnginedrawTextItemProc* = proc(self: QPaintEngine, p: gen_qpoint_types.QPointF, textItem: gen_qpaintengine_types.QTextItem): void {.raises: [], gcsafe.}
type QPaintEnginedrawTiledPixmapProc* = proc(self: QPaintEngine, r: gen_qrect_types.QRectF, pixmap: gen_qpixmap_types.QPixmap, s: gen_qpoint_types.QPointF): void {.raises: [], gcsafe.}
type QPaintEnginedrawImageProc* = proc(self: QPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qimage_types.QImage, sr: gen_qrect_types.QRectF, flags: cint): void {.raises: [], gcsafe.}
type QPaintEnginecoordinateOffsetProc* = proc(self: QPaintEngine): gen_qpoint_types.QPoint {.raises: [], gcsafe.}
type QPaintEnginetypeXProc* = proc(self: QPaintEngine): cint {.raises: [], gcsafe.}
type QPaintEnginecreatePixmapProc* = proc(self: QPaintEngine, size: gen_qsize_types.QSize): gen_qpixmap_types.QPixmap {.raises: [], gcsafe.}
type QPaintEnginecreatePixmapFromImageProc* = proc(self: QPaintEngine, image: gen_qimage_types.QImage, flags: cint): gen_qpixmap_types.QPixmap {.raises: [], gcsafe.}

type QPaintEngineVTable* {.inheritable, pure.} = object
  vtbl: cQPaintEngineVTable
  begin*: QPaintEnginebeginProc
  endX*: QPaintEngineendXProc
  updateState*: QPaintEngineupdateStateProc
  drawRects_QRectInt*: QPaintEnginedrawRects_QRectIntProc
  drawRects_QRectFInt*: QPaintEnginedrawRects_QRectFIntProc
  drawLines_QLineInt*: QPaintEnginedrawLines_QLineIntProc
  drawLines_QLineFInt*: QPaintEnginedrawLines_QLineFIntProc
  drawEllipse_QRectF*: QPaintEnginedrawEllipse_QRectFProc
  drawEllipse_QRect*: QPaintEnginedrawEllipse_QRectProc
  drawPath*: QPaintEnginedrawPathProc
  drawPoints_QPointFInt*: QPaintEnginedrawPoints_QPointFIntProc
  drawPoints_QPointInt*: QPaintEnginedrawPoints_QPointIntProc
  drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode*: QPaintEnginedrawPolygon_QPointFInt_QPaintEngine_PolygonDrawModeProc
  drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode*: QPaintEnginedrawPolygon_QPointInt_QPaintEngine_PolygonDrawModeProc
  drawPixmap*: QPaintEnginedrawPixmapProc
  drawTextItem*: QPaintEnginedrawTextItemProc
  drawTiledPixmap*: QPaintEnginedrawTiledPixmapProc
  drawImage*: QPaintEnginedrawImageProc
  coordinateOffset*: QPaintEnginecoordinateOffsetProc
  typeX*: QPaintEnginetypeXProc
  createPixmap*: QPaintEnginecreatePixmapProc
  createPixmapFromImage*: QPaintEnginecreatePixmapFromImageProc

proc QPaintEnginedrawRects*(self: gen_qpaintengine_types.QPaintEngine, rects: gen_qrect_types.QRect, rectCount: cint): void =
  fcQPaintEngine_virtualbase_drawRects_QRectInt(self.h, rects.h, rectCount)

proc QPaintEnginedrawRects*(self: gen_qpaintengine_types.QPaintEngine, rects: gen_qrect_types.QRectF, rectCount: cint): void =
  fcQPaintEngine_virtualbase_drawRects_QRectFInt(self.h, rects.h, rectCount)

proc QPaintEnginedrawLines*(self: gen_qpaintengine_types.QPaintEngine, lines: gen_qline_types.QLine, lineCount: cint): void =
  fcQPaintEngine_virtualbase_drawLines_QLineInt(self.h, lines.h, lineCount)

proc QPaintEnginedrawLines*(self: gen_qpaintengine_types.QPaintEngine, lines: gen_qline_types.QLineF, lineCount: cint): void =
  fcQPaintEngine_virtualbase_drawLines_QLineFInt(self.h, lines.h, lineCount)

proc QPaintEnginedrawEllipse*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF): void =
  fcQPaintEngine_virtualbase_drawEllipse_QRectF(self.h, r.h)

proc QPaintEnginedrawEllipse*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRect): void =
  fcQPaintEngine_virtualbase_drawEllipse_QRect(self.h, r.h)

proc QPaintEnginedrawPath*(self: gen_qpaintengine_types.QPaintEngine, path: gen_qpainterpath_types.QPainterPath): void =
  fcQPaintEngine_virtualbase_drawPath(self.h, path.h)

proc QPaintEnginedrawPoints*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint): void =
  fcQPaintEngine_virtualbase_drawPoints_QPointFInt(self.h, points.h, pointCount)

proc QPaintEnginedrawPoints*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint): void =
  fcQPaintEngine_virtualbase_drawPoints_QPointInt(self.h, points.h, pointCount)

proc QPaintEnginedrawPolygon*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint, mode: cint): void =
  fcQPaintEngine_virtualbase_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self.h, points.h, pointCount, cint(mode))

proc QPaintEnginedrawPolygon*(self: gen_qpaintengine_types.QPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint, mode: cint): void =
  fcQPaintEngine_virtualbase_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self.h, points.h, pointCount, cint(mode))

proc QPaintEnginedrawTextItem*(self: gen_qpaintengine_types.QPaintEngine, p: gen_qpoint_types.QPointF, textItem: gen_qpaintengine_types.QTextItem): void =
  fcQPaintEngine_virtualbase_drawTextItem(self.h, p.h, textItem.h)

proc QPaintEnginedrawTiledPixmap*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF, pixmap: gen_qpixmap_types.QPixmap, s: gen_qpoint_types.QPointF): void =
  fcQPaintEngine_virtualbase_drawTiledPixmap(self.h, r.h, pixmap.h, s.h)

proc QPaintEnginedrawImage*(self: gen_qpaintengine_types.QPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qimage_types.QImage, sr: gen_qrect_types.QRectF, flags: cint): void =
  fcQPaintEngine_virtualbase_drawImage(self.h, r.h, pm.h, sr.h, cint(flags))

proc QPaintEnginecoordinateOffset*(self: gen_qpaintengine_types.QPaintEngine): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQPaintEngine_virtualbase_coordinateOffset(self.h), owned: true)

proc QPaintEnginecreatePixmap*(self: gen_qpaintengine_types.QPaintEngine, size: gen_qsize_types.QSize): gen_qpixmap_types.QPixmap =
  gen_qpixmap_types.QPixmap(h: fcQPaintEngine_virtualbase_createPixmap(self.h, size.h), owned: true)

proc QPaintEnginecreatePixmapFromImage*(self: gen_qpaintengine_types.QPaintEngine, image: gen_qimage_types.QImage, flags: cint): gen_qpixmap_types.QPixmap =
  gen_qpixmap_types.QPixmap(h: fcQPaintEngine_virtualbase_createPixmapFromImage(self.h, image.h, cint(flags)), owned: true)


proc fcQPaintEngine_vtable_callback_begin(self: pointer, pdev: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpaintdevice_types.QPaintDevice(h: pdev, owned: false)
  var virtualReturn = vtbl[].begin(self, slotval1)
  virtualReturn

proc fcQPaintEngine_vtable_callback_endX(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  var virtualReturn = vtbl[].endX(self)
  virtualReturn

proc fcQPaintEngine_vtable_callback_updateState(self: pointer, state: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpaintengine_types.QPaintEngineState(h: state, owned: false)
  vtbl[].updateState(self, slotval1)

proc fcQPaintEngine_vtable_callback_drawRects_QRectInt(self: pointer, rects: pointer, rectCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRect(h: rects, owned: false)
  let slotval2 = rectCount
  vtbl[].drawRects_QRectInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawRects_QRectFInt(self: pointer, rects: pointer, rectCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRectF(h: rects, owned: false)
  let slotval2 = rectCount
  vtbl[].drawRects_QRectFInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawLines_QLineInt(self: pointer, lines: pointer, lineCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qline_types.QLine(h: lines, owned: false)
  let slotval2 = lineCount
  vtbl[].drawLines_QLineInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawLines_QLineFInt(self: pointer, lines: pointer, lineCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qline_types.QLineF(h: lines, owned: false)
  let slotval2 = lineCount
  vtbl[].drawLines_QLineFInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawEllipse_QRectF(self: pointer, r: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  vtbl[].drawEllipse_QRectF(self, slotval1)

proc fcQPaintEngine_vtable_callback_drawEllipse_QRect(self: pointer, r: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRect(h: r, owned: false)
  vtbl[].drawEllipse_QRect(self, slotval1)

proc fcQPaintEngine_vtable_callback_drawPath(self: pointer, path: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpainterpath_types.QPainterPath(h: path, owned: false)
  vtbl[].drawPath(self, slotval1)

proc fcQPaintEngine_vtable_callback_drawPoints_QPointFInt(self: pointer, points: pointer, pointCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpoint_types.QPointF(h: points, owned: false)
  let slotval2 = pointCount
  vtbl[].drawPoints_QPointFInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawPoints_QPointInt(self: pointer, points: pointer, pointCount: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: points, owned: false)
  let slotval2 = pointCount
  vtbl[].drawPoints_QPointInt(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpoint_types.QPointF(h: points, owned: false)
  let slotval2 = pointCount
  let slotval3 = cint(mode)
  vtbl[].drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self, slotval1, slotval2, slotval3)

proc fcQPaintEngine_vtable_callback_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: points, owned: false)
  let slotval2 = pointCount
  let slotval3 = cint(mode)
  vtbl[].drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self, slotval1, slotval2, slotval3)

proc fcQPaintEngine_vtable_callback_drawPixmap(self: pointer, r: pointer, pm: pointer, sr: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qpixmap_types.QPixmap(h: pm, owned: false)
  let slotval3 = gen_qrect_types.QRectF(h: sr, owned: false)
  vtbl[].drawPixmap(self, slotval1, slotval2, slotval3)

proc fcQPaintEngine_vtable_callback_drawTextItem(self: pointer, p: pointer, textItem: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qpoint_types.QPointF(h: p, owned: false)
  let slotval2 = gen_qpaintengine_types.QTextItem(h: textItem, owned: false)
  vtbl[].drawTextItem(self, slotval1, slotval2)

proc fcQPaintEngine_vtable_callback_drawTiledPixmap(self: pointer, r: pointer, pixmap: pointer, s: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qpixmap_types.QPixmap(h: pixmap, owned: false)
  let slotval3 = gen_qpoint_types.QPointF(h: s, owned: false)
  vtbl[].drawTiledPixmap(self, slotval1, slotval2, slotval3)

proc fcQPaintEngine_vtable_callback_drawImage(self: pointer, r: pointer, pm: pointer, sr: pointer, flags: cint): void {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qimage_types.QImage(h: pm, owned: false)
  let slotval3 = gen_qrect_types.QRectF(h: sr, owned: false)
  let slotval4 = cint(flags)
  vtbl[].drawImage(self, slotval1, slotval2, slotval3, slotval4)

proc fcQPaintEngine_vtable_callback_coordinateOffset(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  var virtualReturn = vtbl[].coordinateOffset(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQPaintEngine_vtable_callback_typeX(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  var virtualReturn = vtbl[].typeX(self)
  cint(virtualReturn)

proc fcQPaintEngine_vtable_callback_createPixmap(self: pointer, size: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qsize_types.QSize(h: size, owned: true)
  var virtualReturn = vtbl[].createPixmap(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQPaintEngine_vtable_callback_createPixmapFromImage(self: pointer, image: pointer, flags: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
  let self = QPaintEngine(h: self)
  let slotval1 = gen_qimage_types.QImage(h: image, owned: true)
  let slotval2 = cint(flags)
  var virtualReturn = vtbl[].createPixmapFromImage(self, slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

type VirtualQPaintEngine* {.inheritable.} = ref object of QPaintEngine
  vtbl*: cQPaintEngineVTable

method begin*(self: VirtualQPaintEngine, pdev: gen_qpaintdevice_types.QPaintDevice): bool {.base.} =
  raiseAssert("missing implementation of QPaintEngine.begin")
method endX*(self: VirtualQPaintEngine): bool {.base.} =
  raiseAssert("missing implementation of QPaintEngine.endX")
method updateState*(self: VirtualQPaintEngine, state: gen_qpaintengine_types.QPaintEngineState): void {.base.} =
  raiseAssert("missing implementation of QPaintEngine.updateState")
method drawRects*(self: VirtualQPaintEngine, rects: gen_qrect_types.QRect, rectCount: cint): void {.base.} =
  QPaintEnginedrawRects(self[], rects, rectCount)
method drawRects*(self: VirtualQPaintEngine, rects: gen_qrect_types.QRectF, rectCount: cint): void {.base.} =
  QPaintEnginedrawRects(self[], rects, rectCount)
method drawLines*(self: VirtualQPaintEngine, lines: gen_qline_types.QLine, lineCount: cint): void {.base.} =
  QPaintEnginedrawLines(self[], lines, lineCount)
method drawLines*(self: VirtualQPaintEngine, lines: gen_qline_types.QLineF, lineCount: cint): void {.base.} =
  QPaintEnginedrawLines(self[], lines, lineCount)
method drawEllipse*(self: VirtualQPaintEngine, r: gen_qrect_types.QRectF): void {.base.} =
  QPaintEnginedrawEllipse(self[], r)
method drawEllipse*(self: VirtualQPaintEngine, r: gen_qrect_types.QRect): void {.base.} =
  QPaintEnginedrawEllipse(self[], r)
method drawPath*(self: VirtualQPaintEngine, path: gen_qpainterpath_types.QPainterPath): void {.base.} =
  QPaintEnginedrawPath(self[], path)
method drawPoints*(self: VirtualQPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint): void {.base.} =
  QPaintEnginedrawPoints(self[], points, pointCount)
method drawPoints*(self: VirtualQPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint): void {.base.} =
  QPaintEnginedrawPoints(self[], points, pointCount)
method drawPolygon*(self: VirtualQPaintEngine, points: gen_qpoint_types.QPointF, pointCount: cint, mode: cint): void {.base.} =
  QPaintEnginedrawPolygon(self[], points, pointCount, mode)
method drawPolygon*(self: VirtualQPaintEngine, points: gen_qpoint_types.QPoint, pointCount: cint, mode: cint): void {.base.} =
  QPaintEnginedrawPolygon(self[], points, pointCount, mode)
method drawPixmap*(self: VirtualQPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qpixmap_types.QPixmap, sr: gen_qrect_types.QRectF): void {.base.} =
  raiseAssert("missing implementation of QPaintEngine.drawPixmap")
method drawTextItem*(self: VirtualQPaintEngine, p: gen_qpoint_types.QPointF, textItem: gen_qpaintengine_types.QTextItem): void {.base.} =
  QPaintEnginedrawTextItem(self[], p, textItem)
method drawTiledPixmap*(self: VirtualQPaintEngine, r: gen_qrect_types.QRectF, pixmap: gen_qpixmap_types.QPixmap, s: gen_qpoint_types.QPointF): void {.base.} =
  QPaintEnginedrawTiledPixmap(self[], r, pixmap, s)
method drawImage*(self: VirtualQPaintEngine, r: gen_qrect_types.QRectF, pm: gen_qimage_types.QImage, sr: gen_qrect_types.QRectF, flags: cint): void {.base.} =
  QPaintEnginedrawImage(self[], r, pm, sr, flags)
method coordinateOffset*(self: VirtualQPaintEngine): gen_qpoint_types.QPoint {.base.} =
  QPaintEnginecoordinateOffset(self[])
method typeX*(self: VirtualQPaintEngine): cint {.base.} =
  raiseAssert("missing implementation of QPaintEngine.typeX")
method createPixmap*(self: VirtualQPaintEngine, size: gen_qsize_types.QSize): gen_qpixmap_types.QPixmap {.base.} =
  QPaintEnginecreatePixmap(self[], size)
method createPixmapFromImage*(self: VirtualQPaintEngine, image: gen_qimage_types.QImage, flags: cint): gen_qpixmap_types.QPixmap {.base.} =
  QPaintEnginecreatePixmapFromImage(self[], image, flags)

proc fcQPaintEngine_method_callback_begin(self: pointer, pdev: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpaintdevice_types.QPaintDevice(h: pdev, owned: false)
  var virtualReturn = inst.begin(slotval1)
  virtualReturn

proc fcQPaintEngine_method_callback_endX(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  var virtualReturn = inst.endX()
  virtualReturn

proc fcQPaintEngine_method_callback_updateState(self: pointer, state: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpaintengine_types.QPaintEngineState(h: state, owned: false)
  inst.updateState(slotval1)

proc fcQPaintEngine_method_callback_drawRects_QRectInt(self: pointer, rects: pointer, rectCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRect(h: rects, owned: false)
  let slotval2 = rectCount
  inst.drawRects(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawRects_QRectFInt(self: pointer, rects: pointer, rectCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRectF(h: rects, owned: false)
  let slotval2 = rectCount
  inst.drawRects(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawLines_QLineInt(self: pointer, lines: pointer, lineCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qline_types.QLine(h: lines, owned: false)
  let slotval2 = lineCount
  inst.drawLines(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawLines_QLineFInt(self: pointer, lines: pointer, lineCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qline_types.QLineF(h: lines, owned: false)
  let slotval2 = lineCount
  inst.drawLines(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawEllipse_QRectF(self: pointer, r: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  inst.drawEllipse(slotval1)

proc fcQPaintEngine_method_callback_drawEllipse_QRect(self: pointer, r: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRect(h: r, owned: false)
  inst.drawEllipse(slotval1)

proc fcQPaintEngine_method_callback_drawPath(self: pointer, path: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpainterpath_types.QPainterPath(h: path, owned: false)
  inst.drawPath(slotval1)

proc fcQPaintEngine_method_callback_drawPoints_QPointFInt(self: pointer, points: pointer, pointCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPointF(h: points, owned: false)
  let slotval2 = pointCount
  inst.drawPoints(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawPoints_QPointInt(self: pointer, points: pointer, pointCount: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: points, owned: false)
  let slotval2 = pointCount
  inst.drawPoints(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPointF(h: points, owned: false)
  let slotval2 = pointCount
  let slotval3 = cint(mode)
  inst.drawPolygon(slotval1, slotval2, slotval3)

proc fcQPaintEngine_method_callback_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode(self: pointer, points: pointer, pointCount: cint, mode: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: points, owned: false)
  let slotval2 = pointCount
  let slotval3 = cint(mode)
  inst.drawPolygon(slotval1, slotval2, slotval3)

proc fcQPaintEngine_method_callback_drawPixmap(self: pointer, r: pointer, pm: pointer, sr: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qpixmap_types.QPixmap(h: pm, owned: false)
  let slotval3 = gen_qrect_types.QRectF(h: sr, owned: false)
  inst.drawPixmap(slotval1, slotval2, slotval3)

proc fcQPaintEngine_method_callback_drawTextItem(self: pointer, p: pointer, textItem: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPointF(h: p, owned: false)
  let slotval2 = gen_qpaintengine_types.QTextItem(h: textItem, owned: false)
  inst.drawTextItem(slotval1, slotval2)

proc fcQPaintEngine_method_callback_drawTiledPixmap(self: pointer, r: pointer, pixmap: pointer, s: pointer): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qpixmap_types.QPixmap(h: pixmap, owned: false)
  let slotval3 = gen_qpoint_types.QPointF(h: s, owned: false)
  inst.drawTiledPixmap(slotval1, slotval2, slotval3)

proc fcQPaintEngine_method_callback_drawImage(self: pointer, r: pointer, pm: pointer, sr: pointer, flags: cint): void {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qrect_types.QRectF(h: r, owned: false)
  let slotval2 = gen_qimage_types.QImage(h: pm, owned: false)
  let slotval3 = gen_qrect_types.QRectF(h: sr, owned: false)
  let slotval4 = cint(flags)
  inst.drawImage(slotval1, slotval2, slotval3, slotval4)

proc fcQPaintEngine_method_callback_coordinateOffset(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  var virtualReturn = inst.coordinateOffset()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQPaintEngine_method_callback_typeX(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  var virtualReturn = inst.typeX()
  cint(virtualReturn)

proc fcQPaintEngine_method_callback_createPixmap(self: pointer, size: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qsize_types.QSize(h: size, owned: true)
  var virtualReturn = inst.createPixmap(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQPaintEngine_method_callback_createPixmapFromImage(self: pointer, image: pointer, flags: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQPaintEngine](fcQPaintEngine_vdata(self)[])
  let slotval1 = gen_qimage_types.QImage(h: image, owned: true)
  let slotval2 = cint(flags)
  var virtualReturn = inst.createPixmapFromImage(slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h


proc create*(T: type gen_qpaintengine_types.QPaintEngine,
    vtbl: ref QPaintEngineVTable = nil): gen_qpaintengine_types.QPaintEngine =
  let vtbl = if vtbl == nil: new QPaintEngineVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].begin):
    vtbl[].vtbl.begin = fcQPaintEngine_vtable_callback_begin
  if not isNil(vtbl[].endX):
    vtbl[].vtbl.endX = fcQPaintEngine_vtable_callback_endX
  if not isNil(vtbl[].updateState):
    vtbl[].vtbl.updateState = fcQPaintEngine_vtable_callback_updateState
  if not isNil(vtbl[].drawRects_QRectInt):
    vtbl[].vtbl.drawRects_QRectInt = fcQPaintEngine_vtable_callback_drawRects_QRectInt
  if not isNil(vtbl[].drawRects_QRectFInt):
    vtbl[].vtbl.drawRects_QRectFInt = fcQPaintEngine_vtable_callback_drawRects_QRectFInt
  if not isNil(vtbl[].drawLines_QLineInt):
    vtbl[].vtbl.drawLines_QLineInt = fcQPaintEngine_vtable_callback_drawLines_QLineInt
  if not isNil(vtbl[].drawLines_QLineFInt):
    vtbl[].vtbl.drawLines_QLineFInt = fcQPaintEngine_vtable_callback_drawLines_QLineFInt
  if not isNil(vtbl[].drawEllipse_QRectF):
    vtbl[].vtbl.drawEllipse_QRectF = fcQPaintEngine_vtable_callback_drawEllipse_QRectF
  if not isNil(vtbl[].drawEllipse_QRect):
    vtbl[].vtbl.drawEllipse_QRect = fcQPaintEngine_vtable_callback_drawEllipse_QRect
  if not isNil(vtbl[].drawPath):
    vtbl[].vtbl.drawPath = fcQPaintEngine_vtable_callback_drawPath
  if not isNil(vtbl[].drawPoints_QPointFInt):
    vtbl[].vtbl.drawPoints_QPointFInt = fcQPaintEngine_vtable_callback_drawPoints_QPointFInt
  if not isNil(vtbl[].drawPoints_QPointInt):
    vtbl[].vtbl.drawPoints_QPointInt = fcQPaintEngine_vtable_callback_drawPoints_QPointInt
  if not isNil(vtbl[].drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode):
    vtbl[].vtbl.drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode = fcQPaintEngine_vtable_callback_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode
  if not isNil(vtbl[].drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode):
    vtbl[].vtbl.drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode = fcQPaintEngine_vtable_callback_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode
  if not isNil(vtbl[].drawPixmap):
    vtbl[].vtbl.drawPixmap = fcQPaintEngine_vtable_callback_drawPixmap
  if not isNil(vtbl[].drawTextItem):
    vtbl[].vtbl.drawTextItem = fcQPaintEngine_vtable_callback_drawTextItem
  if not isNil(vtbl[].drawTiledPixmap):
    vtbl[].vtbl.drawTiledPixmap = fcQPaintEngine_vtable_callback_drawTiledPixmap
  if not isNil(vtbl[].drawImage):
    vtbl[].vtbl.drawImage = fcQPaintEngine_vtable_callback_drawImage
  if not isNil(vtbl[].coordinateOffset):
    vtbl[].vtbl.coordinateOffset = fcQPaintEngine_vtable_callback_coordinateOffset
  if not isNil(vtbl[].typeX):
    vtbl[].vtbl.typeX = fcQPaintEngine_vtable_callback_typeX
  if not isNil(vtbl[].createPixmap):
    vtbl[].vtbl.createPixmap = fcQPaintEngine_vtable_callback_createPixmap
  if not isNil(vtbl[].createPixmapFromImage):
    vtbl[].vtbl.createPixmapFromImage = fcQPaintEngine_vtable_callback_createPixmapFromImage
  let tmp = gen_qpaintengine_types.QPaintEngine(h: fcQPaintEngine_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQPaintEngine_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qpaintengine_types.QPaintEngine,
    features: cint,
    vtbl: ref QPaintEngineVTable = nil): gen_qpaintengine_types.QPaintEngine =
  let vtbl = if vtbl == nil: new QPaintEngineVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QPaintEngineVTable](fcQPaintEngine_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].begin):
    vtbl[].vtbl.begin = fcQPaintEngine_vtable_callback_begin
  if not isNil(vtbl[].endX):
    vtbl[].vtbl.endX = fcQPaintEngine_vtable_callback_endX
  if not isNil(vtbl[].updateState):
    vtbl[].vtbl.updateState = fcQPaintEngine_vtable_callback_updateState
  if not isNil(vtbl[].drawRects_QRectInt):
    vtbl[].vtbl.drawRects_QRectInt = fcQPaintEngine_vtable_callback_drawRects_QRectInt
  if not isNil(vtbl[].drawRects_QRectFInt):
    vtbl[].vtbl.drawRects_QRectFInt = fcQPaintEngine_vtable_callback_drawRects_QRectFInt
  if not isNil(vtbl[].drawLines_QLineInt):
    vtbl[].vtbl.drawLines_QLineInt = fcQPaintEngine_vtable_callback_drawLines_QLineInt
  if not isNil(vtbl[].drawLines_QLineFInt):
    vtbl[].vtbl.drawLines_QLineFInt = fcQPaintEngine_vtable_callback_drawLines_QLineFInt
  if not isNil(vtbl[].drawEllipse_QRectF):
    vtbl[].vtbl.drawEllipse_QRectF = fcQPaintEngine_vtable_callback_drawEllipse_QRectF
  if not isNil(vtbl[].drawEllipse_QRect):
    vtbl[].vtbl.drawEllipse_QRect = fcQPaintEngine_vtable_callback_drawEllipse_QRect
  if not isNil(vtbl[].drawPath):
    vtbl[].vtbl.drawPath = fcQPaintEngine_vtable_callback_drawPath
  if not isNil(vtbl[].drawPoints_QPointFInt):
    vtbl[].vtbl.drawPoints_QPointFInt = fcQPaintEngine_vtable_callback_drawPoints_QPointFInt
  if not isNil(vtbl[].drawPoints_QPointInt):
    vtbl[].vtbl.drawPoints_QPointInt = fcQPaintEngine_vtable_callback_drawPoints_QPointInt
  if not isNil(vtbl[].drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode):
    vtbl[].vtbl.drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode = fcQPaintEngine_vtable_callback_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode
  if not isNil(vtbl[].drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode):
    vtbl[].vtbl.drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode = fcQPaintEngine_vtable_callback_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode
  if not isNil(vtbl[].drawPixmap):
    vtbl[].vtbl.drawPixmap = fcQPaintEngine_vtable_callback_drawPixmap
  if not isNil(vtbl[].drawTextItem):
    vtbl[].vtbl.drawTextItem = fcQPaintEngine_vtable_callback_drawTextItem
  if not isNil(vtbl[].drawTiledPixmap):
    vtbl[].vtbl.drawTiledPixmap = fcQPaintEngine_vtable_callback_drawTiledPixmap
  if not isNil(vtbl[].drawImage):
    vtbl[].vtbl.drawImage = fcQPaintEngine_vtable_callback_drawImage
  if not isNil(vtbl[].coordinateOffset):
    vtbl[].vtbl.coordinateOffset = fcQPaintEngine_vtable_callback_coordinateOffset
  if not isNil(vtbl[].typeX):
    vtbl[].vtbl.typeX = fcQPaintEngine_vtable_callback_typeX
  if not isNil(vtbl[].createPixmap):
    vtbl[].vtbl.createPixmap = fcQPaintEngine_vtable_callback_createPixmap
  if not isNil(vtbl[].createPixmapFromImage):
    vtbl[].vtbl.createPixmapFromImage = fcQPaintEngine_vtable_callback_createPixmapFromImage
  let tmp = gen_qpaintengine_types.QPaintEngine(h: fcQPaintEngine_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), cint(features)), owned: true)
  fcQPaintEngine_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQPaintEngine_mvtbl = cQPaintEngineVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQPaintEngine()[])](self.fcQPaintEngine_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  begin: fcQPaintEngine_method_callback_begin,
  endX: fcQPaintEngine_method_callback_endX,
  updateState: fcQPaintEngine_method_callback_updateState,
  drawRects_QRectInt: fcQPaintEngine_method_callback_drawRects_QRectInt,
  drawRects_QRectFInt: fcQPaintEngine_method_callback_drawRects_QRectFInt,
  drawLines_QLineInt: fcQPaintEngine_method_callback_drawLines_QLineInt,
  drawLines_QLineFInt: fcQPaintEngine_method_callback_drawLines_QLineFInt,
  drawEllipse_QRectF: fcQPaintEngine_method_callback_drawEllipse_QRectF,
  drawEllipse_QRect: fcQPaintEngine_method_callback_drawEllipse_QRect,
  drawPath: fcQPaintEngine_method_callback_drawPath,
  drawPoints_QPointFInt: fcQPaintEngine_method_callback_drawPoints_QPointFInt,
  drawPoints_QPointInt: fcQPaintEngine_method_callback_drawPoints_QPointInt,
  drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode: fcQPaintEngine_method_callback_drawPolygon_QPointFInt_QPaintEngine_PolygonDrawMode,
  drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode: fcQPaintEngine_method_callback_drawPolygon_QPointInt_QPaintEngine_PolygonDrawMode,
  drawPixmap: fcQPaintEngine_method_callback_drawPixmap,
  drawTextItem: fcQPaintEngine_method_callback_drawTextItem,
  drawTiledPixmap: fcQPaintEngine_method_callback_drawTiledPixmap,
  drawImage: fcQPaintEngine_method_callback_drawImage,
  coordinateOffset: fcQPaintEngine_method_callback_coordinateOffset,
  typeX: fcQPaintEngine_method_callback_typeX,
  createPixmap: fcQPaintEngine_method_callback_createPixmap,
  createPixmapFromImage: fcQPaintEngine_method_callback_createPixmapFromImage,
)
proc create*(T: type gen_qpaintengine_types.QPaintEngine,
    inst: VirtualQPaintEngine) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQPaintEngine_new(addr(cQPaintEngine_mvtbl), csize_t(sizeof(pointer)))
  fcQPaintEngine_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qpaintengine_types.QPaintEngine,
    features: cint,
    inst: VirtualQPaintEngine) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQPaintEngine_new2(addr(cQPaintEngine_mvtbl), csize_t(sizeof(pointer)), cint(features))
  fcQPaintEngine_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc state*(self: gen_qpaintengine_types.QPaintEngineState): cint =
  cint(fcQPaintEngineState_state(self.h))

proc pen*(self: gen_qpaintengine_types.QPaintEngineState): gen_qpen_types.QPen =
  gen_qpen_types.QPen(h: fcQPaintEngineState_pen(self.h), owned: true)

proc brush*(self: gen_qpaintengine_types.QPaintEngineState): gen_qbrush_types.QBrush =
  gen_qbrush_types.QBrush(h: fcQPaintEngineState_brush(self.h), owned: true)

proc brushOrigin*(self: gen_qpaintengine_types.QPaintEngineState): gen_qpoint_types.QPointF =
  gen_qpoint_types.QPointF(h: fcQPaintEngineState_brushOrigin(self.h), owned: true)

proc backgroundBrush*(self: gen_qpaintengine_types.QPaintEngineState): gen_qbrush_types.QBrush =
  gen_qbrush_types.QBrush(h: fcQPaintEngineState_backgroundBrush(self.h), owned: true)

proc backgroundMode*(self: gen_qpaintengine_types.QPaintEngineState): cint =
  cint(fcQPaintEngineState_backgroundMode(self.h))

proc font*(self: gen_qpaintengine_types.QPaintEngineState): gen_qfont_types.QFont =
  gen_qfont_types.QFont(h: fcQPaintEngineState_font(self.h), owned: true)

proc transform*(self: gen_qpaintengine_types.QPaintEngineState): gen_qtransform_types.QTransform =
  gen_qtransform_types.QTransform(h: fcQPaintEngineState_transform(self.h), owned: true)

proc clipOperation*(self: gen_qpaintengine_types.QPaintEngineState): cint =
  cint(fcQPaintEngineState_clipOperation(self.h))

proc clipRegion*(self: gen_qpaintengine_types.QPaintEngineState): gen_qregion_types.QRegion =
  gen_qregion_types.QRegion(h: fcQPaintEngineState_clipRegion(self.h), owned: true)

proc clipPath*(self: gen_qpaintengine_types.QPaintEngineState): gen_qpainterpath_types.QPainterPath =
  gen_qpainterpath_types.QPainterPath(h: fcQPaintEngineState_clipPath(self.h), owned: true)

proc isClipEnabled*(self: gen_qpaintengine_types.QPaintEngineState): bool =
  fcQPaintEngineState_isClipEnabled(self.h)

proc renderHints*(self: gen_qpaintengine_types.QPaintEngineState): cint =
  cint(fcQPaintEngineState_renderHints(self.h))

proc compositionMode*(self: gen_qpaintengine_types.QPaintEngineState): cint =
  cint(fcQPaintEngineState_compositionMode(self.h))

proc opacity*(self: gen_qpaintengine_types.QPaintEngineState): float64 =
  fcQPaintEngineState_opacity(self.h)

proc painter*(self: gen_qpaintengine_types.QPaintEngineState): gen_qpainter_types.QPainter =
  gen_qpainter_types.QPainter(h: fcQPaintEngineState_painter(self.h), owned: false)

proc brushNeedsResolving*(self: gen_qpaintengine_types.QPaintEngineState): bool =
  fcQPaintEngineState_brushNeedsResolving(self.h)

proc penNeedsResolving*(self: gen_qpaintengine_types.QPaintEngineState): bool =
  fcQPaintEngineState_penNeedsResolving(self.h)

proc create*(T: type gen_qpaintengine_types.QPaintEngineState): gen_qpaintengine_types.QPaintEngineState =
  let tmp = gen_qpaintengine_types.QPaintEngineState(h: fcQPaintEngineState_new(), owned: true)
  tmp
