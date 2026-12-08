import ./qtcore_pkg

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


type QOperatingSystemVersionOSTypeEnum* = distinct cint
template Unknown*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 0
template Windows*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 1
template MacOS*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 2
template IOS*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 3
template TvOS*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 4
template WatchOS*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 5
template Android*(_: type QOperatingSystemVersionOSTypeEnum): untyped = 6


import ./gen_qoperatingsystemversion_types
export gen_qoperatingsystemversion_types


type cQOperatingSystemVersion*{.exportc: "QOperatingSystemVersion", incompleteStruct.} = object

proc fcQOperatingSystemVersion_current(): pointer {.importc: "QOperatingSystemVersion_current".}
proc fcQOperatingSystemVersion_currentType(): cint {.importc: "QOperatingSystemVersion_currentType".}
proc fcQOperatingSystemVersion_majorVersion(self: pointer): cint {.importc: "QOperatingSystemVersion_majorVersion".}
proc fcQOperatingSystemVersion_minorVersion(self: pointer): cint {.importc: "QOperatingSystemVersion_minorVersion".}
proc fcQOperatingSystemVersion_microVersion(self: pointer): cint {.importc: "QOperatingSystemVersion_microVersion".}
proc fcQOperatingSystemVersion_segmentCount(self: pointer): cint {.importc: "QOperatingSystemVersion_segmentCount".}
proc fcQOperatingSystemVersion_typeX(self: pointer): cint {.importc: "QOperatingSystemVersion_type".}
proc fcQOperatingSystemVersion_name(self: pointer): struct_seaqt_string {.importc: "QOperatingSystemVersion_name".}
proc fcQOperatingSystemVersion_new(osType: cint, vmajor: cint): ptr cQOperatingSystemVersion {.importc: "QOperatingSystemVersion_new_osType_vmajor".}
proc fcQOperatingSystemVersion_new2(osType: cint, vmajor: cint, vminor: cint): ptr cQOperatingSystemVersion {.importc: "QOperatingSystemVersion_new_osType_vmajor_vminor".}
proc fcQOperatingSystemVersion_new3(osType: cint, vmajor: cint, vminor: cint, vmicro: cint): ptr cQOperatingSystemVersion {.importc: "QOperatingSystemVersion_new_osType_vmajor_vminor_vmicro".}
proc fcQOperatingSystemVersion_delete(self: pointer) {.importc: "QOperatingSystemVersion_delete".}

proc current*(_: type gen_qoperatingsystemversion_types.QOperatingSystemVersion): gen_qoperatingsystemversion_types.QOperatingSystemVersion =
  gen_qoperatingsystemversion_types.QOperatingSystemVersion(h: fcQOperatingSystemVersion_current())

proc currentType*(_: type gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  cint(fcQOperatingSystemVersion_currentType())

proc majorVersion*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  fcQOperatingSystemVersion_majorVersion(self.h)

proc minorVersion*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  fcQOperatingSystemVersion_minorVersion(self.h)

proc microVersion*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  fcQOperatingSystemVersion_microVersion(self.h)

proc segmentCount*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  fcQOperatingSystemVersion_segmentCount(self.h)

proc typeX*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): cint =
  cint(fcQOperatingSystemVersion_typeX(self.h))

proc name*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion): string =
  let v_ms = fcQOperatingSystemVersion_name(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc create*(T: type gen_qoperatingsystemversion_types.QOperatingSystemVersion,
    osType: cint, vmajor: cint): gen_qoperatingsystemversion_types.QOperatingSystemVersion =
  let tmp = gen_qoperatingsystemversion_types.QOperatingSystemVersion(h: fcQOperatingSystemVersion_new(cint(osType), vmajor))
  tmp
proc create*(T: type gen_qoperatingsystemversion_types.QOperatingSystemVersion,
    osType: cint, vmajor: cint, vminor: cint): gen_qoperatingsystemversion_types.QOperatingSystemVersion =
  let tmp = gen_qoperatingsystemversion_types.QOperatingSystemVersion(h: fcQOperatingSystemVersion_new2(cint(osType), vmajor, vminor))
  tmp
proc create*(T: type gen_qoperatingsystemversion_types.QOperatingSystemVersion,
    osType: cint, vmajor: cint, vminor: cint, vmicro: cint): gen_qoperatingsystemversion_types.QOperatingSystemVersion =
  let tmp = gen_qoperatingsystemversion_types.QOperatingSystemVersion(h: fcQOperatingSystemVersion_new3(cint(osType), vmajor, vminor, vmicro))
  tmp
proc delete*(self: gen_qoperatingsystemversion_types.QOperatingSystemVersion) =
  fcQOperatingSystemVersion_delete(self.h)
