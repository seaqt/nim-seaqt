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


import ./gen_qurlquery_types
export gen_qurlquery_types

import
  ./gen_qchar_types,
  ./gen_qurl_types
export
  gen_qchar_types,
  gen_qurl_types

type cQUrlQuery*{.exportc: "QUrlQuery", incompleteStruct.} = object

proc fcQUrlQuery_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QUrlQuery_operatorAssign".}
proc fcQUrlQuery_operatorEqual(self: pointer, other: pointer): bool {.importc: "QUrlQuery_operatorEqual".}
proc fcQUrlQuery_operatorNotEqual(self: pointer, other: pointer): bool {.importc: "QUrlQuery_operatorNotEqual".}
proc fcQUrlQuery_swap(self: pointer, other: pointer): void {.importc: "QUrlQuery_swap".}
proc fcQUrlQuery_isEmpty(self: pointer): bool {.importc: "QUrlQuery_isEmpty".}
proc fcQUrlQuery_isDetached(self: pointer): bool {.importc: "QUrlQuery_isDetached".}
proc fcQUrlQuery_clear(self: pointer): void {.importc: "QUrlQuery_clear".}
proc fcQUrlQuery_query(self: pointer): struct_seaqt_string {.importc: "QUrlQuery_query".}
proc fcQUrlQuery_setQuery(self: pointer, queryString: struct_seaqt_string): void {.importc: "QUrlQuery_setQuery".}
proc fcQUrlQuery_toString(self: pointer): struct_seaqt_string {.importc: "QUrlQuery_toString".}
proc fcQUrlQuery_setQueryDelimiters(self: pointer, valueDelimiter: pointer, pairDelimiter: pointer): void {.importc: "QUrlQuery_setQueryDelimiters".}
proc fcQUrlQuery_queryValueDelimiter(self: pointer): pointer {.importc: "QUrlQuery_queryValueDelimiter".}
proc fcQUrlQuery_queryPairDelimiter(self: pointer): pointer {.importc: "QUrlQuery_queryPairDelimiter".}
proc fcQUrlQuery_setQueryItems(self: pointer, query: struct_seaqt_array): void {.importc: "QUrlQuery_setQueryItems".}
proc fcQUrlQuery_queryItems(self: pointer): struct_seaqt_array {.importc: "QUrlQuery_queryItems".}
proc fcQUrlQuery_hasQueryItem(self: pointer, key: struct_seaqt_string): bool {.importc: "QUrlQuery_hasQueryItem".}
proc fcQUrlQuery_addQueryItem(self: pointer, key: struct_seaqt_string, value: struct_seaqt_string): void {.importc: "QUrlQuery_addQueryItem".}
proc fcQUrlQuery_removeQueryItem(self: pointer, key: struct_seaqt_string): void {.importc: "QUrlQuery_removeQueryItem".}
proc fcQUrlQuery_queryItemValueKey(self: pointer, key: struct_seaqt_string): struct_seaqt_string {.importc: "QUrlQuery_queryItemValue_key".}
proc fcQUrlQuery_allQueryItemValuesKey(self: pointer, key: struct_seaqt_string): struct_seaqt_array {.importc: "QUrlQuery_allQueryItemValues_key".}
proc fcQUrlQuery_removeAllQueryItems(self: pointer, key: struct_seaqt_string): void {.importc: "QUrlQuery_removeAllQueryItems".}
proc fcQUrlQuery_defaultQueryValueDelimiter(): pointer {.importc: "QUrlQuery_defaultQueryValueDelimiter".}
proc fcQUrlQuery_defaultQueryPairDelimiter(): pointer {.importc: "QUrlQuery_defaultQueryPairDelimiter".}
proc fcQUrlQuery_queryEncoding(self: pointer, encoding: cint): struct_seaqt_string {.importc: "QUrlQuery_query_encoding".}
proc fcQUrlQuery_toStringEncoding(self: pointer, encoding: cint): struct_seaqt_string {.importc: "QUrlQuery_toString_encoding".}
proc fcQUrlQuery_queryItemsEncoding(self: pointer, encoding: cint): struct_seaqt_array {.importc: "QUrlQuery_queryItems_encoding".}
proc fcQUrlQuery_queryItemValueKeyEncoding(self: pointer, key: struct_seaqt_string, encoding: cint): struct_seaqt_string {.importc: "QUrlQuery_queryItemValue_key_encoding".}
proc fcQUrlQuery_allQueryItemValuesKeyEncoding(self: pointer, key: struct_seaqt_string, encoding: cint): struct_seaqt_array {.importc: "QUrlQuery_allQueryItemValues_key_encoding".}
proc fcQUrlQuery_new(): ptr cQUrlQuery {.importc: "QUrlQuery_new".}
proc fcQUrlQuery_new2(url: pointer): ptr cQUrlQuery {.importc: "QUrlQuery_new_url".}
proc fcQUrlQuery_new3(queryString: struct_seaqt_string): ptr cQUrlQuery {.importc: "QUrlQuery_new_queryString".}
proc fcQUrlQuery_new4(fromVal: pointer): ptr cQUrlQuery {.importc: "QUrlQuery_new_from".}
proc fcQUrlQuery_delete(self: pointer) {.importc: "QUrlQuery_delete".}

proc operatorAssign*(self: gen_qurlquery_types.QUrlQuery, fromVal: gen_qurlquery_types.QUrlQuery): void =
  fcQUrlQuery_operatorAssign(self.h, fromVal.h)

proc operatorEqual*(self: gen_qurlquery_types.QUrlQuery, other: gen_qurlquery_types.QUrlQuery): bool =
  fcQUrlQuery_operatorEqual(self.h, other.h)

proc operatorNotEqual*(self: gen_qurlquery_types.QUrlQuery, other: gen_qurlquery_types.QUrlQuery): bool =
  fcQUrlQuery_operatorNotEqual(self.h, other.h)

proc swap*(self: gen_qurlquery_types.QUrlQuery, other: gen_qurlquery_types.QUrlQuery): void =
  fcQUrlQuery_swap(self.h, other.h)

proc isEmpty*(self: gen_qurlquery_types.QUrlQuery): bool =
  fcQUrlQuery_isEmpty(self.h)

proc isDetached*(self: gen_qurlquery_types.QUrlQuery): bool =
  fcQUrlQuery_isDetached(self.h)

proc clear*(self: gen_qurlquery_types.QUrlQuery): void =
  fcQUrlQuery_clear(self.h)

proc query*(self: gen_qurlquery_types.QUrlQuery): string =
  let v_ms = fcQUrlQuery_query(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setQuery*(self: gen_qurlquery_types.QUrlQuery, queryString: openArray[char]): void =
  fcQUrlQuery_setQuery(self.h, struct_seaqt_string(data: if len(queryString) > 0: addr queryString[0] else: nil, len: csize_t(len(queryString))))

proc toString*(self: gen_qurlquery_types.QUrlQuery): string =
  let v_ms = fcQUrlQuery_toString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setQueryDelimiters*(self: gen_qurlquery_types.QUrlQuery, valueDelimiter: gen_qchar_types.QChar, pairDelimiter: gen_qchar_types.QChar): void =
  fcQUrlQuery_setQueryDelimiters(self.h, valueDelimiter.h, pairDelimiter.h)

proc queryValueDelimiter*(self: gen_qurlquery_types.QUrlQuery): gen_qchar_types.QChar =
  gen_qchar_types.QChar(h: fcQUrlQuery_queryValueDelimiter(self.h))

proc queryPairDelimiter*(self: gen_qurlquery_types.QUrlQuery): gen_qchar_types.QChar =
  gen_qchar_types.QChar(h: fcQUrlQuery_queryPairDelimiter(self.h))

proc setQueryItems*(self: gen_qurlquery_types.QUrlQuery, query: openArray[tuple[first: string, second: string]]): void =
  var query_CArray = newSeq[struct_seaqt_map](len(query))
  for i in 0..<len(query):
    var query_i_CArray_First: struct_seaqt_string
    var query_i_CArray_Second: struct_seaqt_string
    query_i_CArray_First = struct_seaqt_string(data: if len(query[i].first) > 0: addr query[i].first[0] else: nil, len: csize_t(len(query[i].first)))
    query_i_CArray_Second = struct_seaqt_string(data: if len(query[i].second) > 0: addr query[i].second[0] else: nil, len: csize_t(len(query[i].second)))
    query_CArray[i] = struct_seaqt_map(len: 1,keys: addr(query_i_CArray_First),values: addr(query_i_CArray_Second),)

  fcQUrlQuery_setQueryItems(self.h, struct_seaqt_array(len: csize_t(len(query)), data: if len(query) == 0: nil else: addr(query_CArray[0])))

proc queryItems*(self: gen_qurlquery_types.QUrlQuery): seq[tuple[first: string, second: string]] =
  var v_ma = fcQUrlQuery_queryItems(self.h)
  var vx_ret = newSeq[tuple[first: string, second: string]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_map]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_mm = v_outCast[i]
    var vx_lv_First_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.keys)
    var vx_lv_Second_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.values)
    let vx_lv_first_ms = vx_lv_First_CArray[0]
    let vx_lv_firstx_ret = string.fromBytes(vx_lv_first_ms)
    c_free(vx_lv_first_ms.data)
    var vx_lv_entry_First = vx_lv_firstx_ret

    let vx_lv_second_ms = vx_lv_Second_CArray[0]
    let vx_lv_secondx_ret = string.fromBytes(vx_lv_second_ms)
    c_free(vx_lv_second_ms.data)
    var vx_lv_entry_Second = vx_lv_secondx_ret

    c_free(vx_lv_mm.keys)
    c_free(vx_lv_mm.values)
    vx_ret[i] = (first: vx_lv_entry_First , second: vx_lv_entry_Second )
  c_free(v_ma.data)
  vx_ret

proc hasQueryItem*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char]): bool =
  fcQUrlQuery_hasQueryItem(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))

proc addQueryItem*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char], value: openArray[char]): void =
  fcQUrlQuery_addQueryItem(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc removeQueryItem*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char]): void =
  fcQUrlQuery_removeQueryItem(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))

proc queryItemValue*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char]): string =
  let v_ms = fcQUrlQuery_queryItemValueKey(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc allQueryItemValues*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char]): seq[string] =
  var v_ma = fcQUrlQuery_allQueryItemValuesKey(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc removeAllQueryItems*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char]): void =
  fcQUrlQuery_removeAllQueryItems(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))

proc defaultQueryValueDelimiter*(_: type gen_qurlquery_types.QUrlQuery): gen_qchar_types.QChar =
  gen_qchar_types.QChar(h: fcQUrlQuery_defaultQueryValueDelimiter())

proc defaultQueryPairDelimiter*(_: type gen_qurlquery_types.QUrlQuery): gen_qchar_types.QChar =
  gen_qchar_types.QChar(h: fcQUrlQuery_defaultQueryPairDelimiter())

proc query*(self: gen_qurlquery_types.QUrlQuery, encoding: cint): string =
  let v_ms = fcQUrlQuery_queryEncoding(self.h, cint(encoding))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toString*(self: gen_qurlquery_types.QUrlQuery, encoding: cint): string =
  let v_ms = fcQUrlQuery_toStringEncoding(self.h, cint(encoding))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc queryItems*(self: gen_qurlquery_types.QUrlQuery, encoding: cint): seq[tuple[first: string, second: string]] =
  var v_ma = fcQUrlQuery_queryItemsEncoding(self.h, cint(encoding))
  var vx_ret = newSeq[tuple[first: string, second: string]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_map]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_mm = v_outCast[i]
    var vx_lv_First_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.keys)
    var vx_lv_Second_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.values)
    let vx_lv_first_ms = vx_lv_First_CArray[0]
    let vx_lv_firstx_ret = string.fromBytes(vx_lv_first_ms)
    c_free(vx_lv_first_ms.data)
    var vx_lv_entry_First = vx_lv_firstx_ret

    let vx_lv_second_ms = vx_lv_Second_CArray[0]
    let vx_lv_secondx_ret = string.fromBytes(vx_lv_second_ms)
    c_free(vx_lv_second_ms.data)
    var vx_lv_entry_Second = vx_lv_secondx_ret

    c_free(vx_lv_mm.keys)
    c_free(vx_lv_mm.values)
    vx_ret[i] = (first: vx_lv_entry_First , second: vx_lv_entry_Second )
  c_free(v_ma.data)
  vx_ret

proc queryItemValue*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char], encoding: cint): string =
  let v_ms = fcQUrlQuery_queryItemValueKeyEncoding(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), cint(encoding))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc allQueryItemValues*(self: gen_qurlquery_types.QUrlQuery, key: openArray[char], encoding: cint): seq[string] =
  var v_ma = fcQUrlQuery_allQueryItemValuesKeyEncoding(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), cint(encoding))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc create*(T: type gen_qurlquery_types.QUrlQuery): gen_qurlquery_types.QUrlQuery =
  let tmp = gen_qurlquery_types.QUrlQuery(h: fcQUrlQuery_new())
  tmp
proc create*(T: type gen_qurlquery_types.QUrlQuery,
    url: gen_qurl_types.QUrl): gen_qurlquery_types.QUrlQuery =
  let tmp = gen_qurlquery_types.QUrlQuery(h: fcQUrlQuery_new2(url.h))
  tmp
proc create*(T: type gen_qurlquery_types.QUrlQuery,
    queryString: openArray[char]): gen_qurlquery_types.QUrlQuery =
  let tmp = gen_qurlquery_types.QUrlQuery(h: fcQUrlQuery_new3(struct_seaqt_string(data: if len(queryString) > 0: addr queryString[0] else: nil, len: csize_t(len(queryString)))))
  tmp
proc create*(T: type gen_qurlquery_types.QUrlQuery,
    fromVal: gen_qurlquery_types.QUrlQuery): gen_qurlquery_types.QUrlQuery =
  let tmp = gen_qurlquery_types.QUrlQuery(h: fcQUrlQuery_new4(fromVal.h))
  tmp
proc delete*(self: gen_qurlquery_types.QUrlQuery) =
  fcQUrlQuery_delete(self.h)
