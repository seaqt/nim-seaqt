import ./qtquick_pkg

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


type QSGMaterialFlagEnum* = distinct cint
template Blending*(_: type QSGMaterialFlagEnum): untyped = 1
template RequiresDeterminant*(_: type QSGMaterialFlagEnum): untyped = 2
template RequiresFullMatrixExceptTranslate*(_: type QSGMaterialFlagEnum): untyped = 6
template RequiresFullMatrix*(_: type QSGMaterialFlagEnum): untyped = 14
template CustomCompileStep*(_: type QSGMaterialFlagEnum): untyped = 16
template SupportsRhiShader*(_: type QSGMaterialFlagEnum): untyped = 32
template RhiShaderWanted*(_: type QSGMaterialFlagEnum): untyped = 4096


import ./gen_qsgmaterial_types
export gen_qsgmaterial_types

import
  ./gen_qsgmaterialshader_types
export
  gen_qsgmaterialshader_types

type cQSGMaterial*{.exportc: "QSGMaterial", incompleteStruct.} = object

proc fcQSGMaterial_createShader(self: pointer): pointer {.importc: "QSGMaterial_createShader".}
proc fcQSGMaterial_flags(self: pointer): cint {.importc: "QSGMaterial_flags".}
proc fcQSGMaterial_setFlagFlags(self: pointer, flags: cint): void {.importc: "QSGMaterial_setFlag_flags".}
proc fcQSGMaterial_setFlagFlagsOn(self: pointer, flags: cint, on: bool): void {.importc: "QSGMaterial_setFlag_flags_on".}
proc fcQSGMaterial_delete(self: pointer) {.importc: "QSGMaterial_delete".}

proc createShader*(self: gen_qsgmaterial_types.QSGMaterial): gen_qsgmaterialshader_types.QSGMaterialShader =
  gen_qsgmaterialshader_types.QSGMaterialShader(h: fcQSGMaterial_createShader(self.h))

proc flags*(self: gen_qsgmaterial_types.QSGMaterial): cint =
  cint(fcQSGMaterial_flags(self.h))

proc setFlag*(self: gen_qsgmaterial_types.QSGMaterial, flags: cint): void =
  fcQSGMaterial_setFlagFlags(self.h, cint(flags))

proc setFlag*(self: gen_qsgmaterial_types.QSGMaterial, flags: cint, on: bool): void =
  fcQSGMaterial_setFlagFlagsOn(self.h, cint(flags), on)

proc delete*(self: gen_qsgmaterial_types.QSGMaterial) =
  fcQSGMaterial_delete(self.h)
