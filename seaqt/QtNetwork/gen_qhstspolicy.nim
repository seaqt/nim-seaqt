import ./qtnetwork_pkg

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


type QHstsPolicyPolicyFlagEnum* = distinct cint
template IncludeSubDomains*(_: type QHstsPolicyPolicyFlagEnum): untyped = 1


import ./gen_qhstspolicy_types
export gen_qhstspolicy_types

import
  ../QtCore/gen_qdatetime_types
export
  gen_qdatetime_types

type cQHstsPolicy*{.exportc: "QHstsPolicy", incompleteStruct.} = object

proc fcQHstsPolicy_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QHstsPolicy_operatorAssign".}
proc fcQHstsPolicy_swap(self: pointer, other: pointer): void {.importc: "QHstsPolicy_swap".}
proc fcQHstsPolicy_setHostHost(self: pointer, host: struct_seaqt_string): void {.importc: "QHstsPolicy_setHost_host".}
proc fcQHstsPolicy_host(self: pointer): struct_seaqt_string {.importc: "QHstsPolicy_host".}
proc fcQHstsPolicy_setExpiry(self: pointer, expiry: pointer): void {.importc: "QHstsPolicy_setExpiry".}
proc fcQHstsPolicy_expiry(self: pointer): pointer {.importc: "QHstsPolicy_expiry".}
proc fcQHstsPolicy_setIncludesSubDomains(self: pointer, includeVal: bool): void {.importc: "QHstsPolicy_setIncludesSubDomains".}
proc fcQHstsPolicy_includesSubDomains(self: pointer): bool {.importc: "QHstsPolicy_includesSubDomains".}
proc fcQHstsPolicy_isExpired(self: pointer): bool {.importc: "QHstsPolicy_isExpired".}
proc fcQHstsPolicy_setHostHostMode(self: pointer, host: struct_seaqt_string, mode: cint): void {.importc: "QHstsPolicy_setHost_host_mode".}
proc fcQHstsPolicy_hostOptions(self: pointer, options: cint): struct_seaqt_string {.importc: "QHstsPolicy_host_options".}
proc fcQHstsPolicy_new(): ptr cQHstsPolicy {.importc: "QHstsPolicy_new".}
proc fcQHstsPolicy_new2(expiry: pointer, flags: cint, host: struct_seaqt_string): ptr cQHstsPolicy {.importc: "QHstsPolicy_new_expiry_flags_host".}
proc fcQHstsPolicy_new3(fromVal: pointer): ptr cQHstsPolicy {.importc: "QHstsPolicy_new_from".}
proc fcQHstsPolicy_new4(expiry: pointer, flags: cint, host: struct_seaqt_string, mode: cint): ptr cQHstsPolicy {.importc: "QHstsPolicy_new_expiry_flags_host_mode".}
proc fcQHstsPolicy_delete(self: pointer) {.importc: "QHstsPolicy_delete".}

proc operatorAssign*(self: gen_qhstspolicy_types.QHstsPolicy, fromVal: gen_qhstspolicy_types.QHstsPolicy): void =
  fcQHstsPolicy_operatorAssign(self.h, fromVal.h)

proc swap*(self: gen_qhstspolicy_types.QHstsPolicy, other: gen_qhstspolicy_types.QHstsPolicy): void =
  fcQHstsPolicy_swap(self.h, other.h)

proc setHost*(self: gen_qhstspolicy_types.QHstsPolicy, host: openArray[char]): void =
  fcQHstsPolicy_setHostHost(self.h, struct_seaqt_string(data: if len(host) > 0: addr host[0] else: nil, len: csize_t(len(host))))

proc host*(self: gen_qhstspolicy_types.QHstsPolicy): string =
  let v_ms = fcQHstsPolicy_host(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setExpiry*(self: gen_qhstspolicy_types.QHstsPolicy, expiry: gen_qdatetime_types.QDateTime): void =
  fcQHstsPolicy_setExpiry(self.h, expiry.h)

proc expiry*(self: gen_qhstspolicy_types.QHstsPolicy): gen_qdatetime_types.QDateTime =
  gen_qdatetime_types.QDateTime(h: fcQHstsPolicy_expiry(self.h))

proc setIncludesSubDomains*(self: gen_qhstspolicy_types.QHstsPolicy, includeVal: bool): void =
  fcQHstsPolicy_setIncludesSubDomains(self.h, includeVal)

proc includesSubDomains*(self: gen_qhstspolicy_types.QHstsPolicy): bool =
  fcQHstsPolicy_includesSubDomains(self.h)

proc isExpired*(self: gen_qhstspolicy_types.QHstsPolicy): bool =
  fcQHstsPolicy_isExpired(self.h)

proc setHost*(self: gen_qhstspolicy_types.QHstsPolicy, host: openArray[char], mode: cint): void =
  fcQHstsPolicy_setHostHostMode(self.h, struct_seaqt_string(data: if len(host) > 0: addr host[0] else: nil, len: csize_t(len(host))), cint(mode))

proc host*(self: gen_qhstspolicy_types.QHstsPolicy, options: cint): string =
  let v_ms = fcQHstsPolicy_hostOptions(self.h, cint(options))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc create*(T: type gen_qhstspolicy_types.QHstsPolicy): gen_qhstspolicy_types.QHstsPolicy =
  let tmp = gen_qhstspolicy_types.QHstsPolicy(h: fcQHstsPolicy_new())
  tmp
proc create*(T: type gen_qhstspolicy_types.QHstsPolicy,
    expiry: gen_qdatetime_types.QDateTime, flags: cint, host: openArray[char]): gen_qhstspolicy_types.QHstsPolicy =
  let tmp = gen_qhstspolicy_types.QHstsPolicy(h: fcQHstsPolicy_new2(expiry.h, cint(flags), struct_seaqt_string(data: if len(host) > 0: addr host[0] else: nil, len: csize_t(len(host)))))
  tmp
proc create*(T: type gen_qhstspolicy_types.QHstsPolicy,
    fromVal: gen_qhstspolicy_types.QHstsPolicy): gen_qhstspolicy_types.QHstsPolicy =
  let tmp = gen_qhstspolicy_types.QHstsPolicy(h: fcQHstsPolicy_new3(fromVal.h))
  tmp
proc create*(T: type gen_qhstspolicy_types.QHstsPolicy,
    expiry: gen_qdatetime_types.QDateTime, flags: cint, host: openArray[char], mode: cint): gen_qhstspolicy_types.QHstsPolicy =
  let tmp = gen_qhstspolicy_types.QHstsPolicy(h: fcQHstsPolicy_new4(expiry.h, cint(flags), struct_seaqt_string(data: if len(host) > 0: addr host[0] else: nil, len: csize_t(len(host))), cint(mode)))
  tmp
proc delete*(self: gen_qhstspolicy_types.QHstsPolicy) =
  fcQHstsPolicy_delete(self.h)
