import ./qtqml_pkg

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


{.compile("gen_qqml.cpp", QtQmlCFlags).}


type QQmlModuleImportSpecialVersionsEnum* = distinct cint
template QQmlModuleImportModuleAny*(_: type QQmlModuleImportSpecialVersionsEnum): untyped = -1
template QQmlModuleImportLatest*(_: type QQmlModuleImportSpecialVersionsEnum): untyped = -1
template QQmlModuleImportAuto*(_: type QQmlModuleImportSpecialVersionsEnum): untyped = -2


import ./gen_qqml_types
export gen_qqml_types

import
  ../QtCore/gen_qcoreevent_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types
export
  gen_qcoreevent_types,
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types

type cQQmlTypeNotAvailable*{.exportc: "QQmlTypeNotAvailable", incompleteStruct.} = object

proc fcQQmlTypeNotAvailable_metaObject(self: pointer): pointer {.importc: "QQmlTypeNotAvailable_metaObject".}
proc fcQQmlTypeNotAvailable_metacast(self: pointer, param1: cstring): pointer {.importc: "QQmlTypeNotAvailable_metacast".}
proc fcQQmlTypeNotAvailable_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QQmlTypeNotAvailable_metacall".}
proc fcQQmlTypeNotAvailable_trS(s: cstring): struct_seaqt_string {.importc: "QQmlTypeNotAvailable_tr_s".}
proc fcQQmlTypeNotAvailable_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QQmlTypeNotAvailable_tr_s_c".}
proc fcQQmlTypeNotAvailable_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QQmlTypeNotAvailable_tr_s_c_n".}
proc fcQQmlTypeNotAvailable_vdata(self: pointer): ptr pointer {.importc: "QQmlTypeNotAvailable_vdata".}
proc fvdata_cQQmlTypeNotAvailable(self: pointer): pointer {.importc: "vdata_QQmlTypeNotAvailable".}

type cQQmlTypeNotAvailableVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  metaObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  metacast*: proc(self: pointer, param1: cstring): pointer {.cdecl, raises: [], gcsafe.}
  metacall*: proc(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl, raises: [], gcsafe.}
  event*: proc(self: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  eventFilter*: proc(self: pointer, watched: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  timerEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  childEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  customEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  connectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
  disconnectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQQmlTypeNotAvailable_virtualbase_metaObject(self: pointer): pointer {.importc: "QQmlTypeNotAvailable_virtualbase_metaObject".}
proc fcQQmlTypeNotAvailable_virtualbase_metacast(self: pointer, param1: cstring): pointer {.importc: "QQmlTypeNotAvailable_virtualbase_metacast".}
proc fcQQmlTypeNotAvailable_virtualbase_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QQmlTypeNotAvailable_virtualbase_metacall".}
proc fcQQmlTypeNotAvailable_virtualbase_event(self: pointer, event: pointer): bool {.importc: "QQmlTypeNotAvailable_virtualbase_event".}
proc fcQQmlTypeNotAvailable_virtualbase_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.importc: "QQmlTypeNotAvailable_virtualbase_eventFilter".}
proc fcQQmlTypeNotAvailable_virtualbase_timerEvent(self: pointer, event: pointer): void {.importc: "QQmlTypeNotAvailable_virtualbase_timerEvent".}
proc fcQQmlTypeNotAvailable_virtualbase_childEvent(self: pointer, event: pointer): void {.importc: "QQmlTypeNotAvailable_virtualbase_childEvent".}
proc fcQQmlTypeNotAvailable_virtualbase_customEvent(self: pointer, event: pointer): void {.importc: "QQmlTypeNotAvailable_virtualbase_customEvent".}
proc fcQQmlTypeNotAvailable_virtualbase_connectNotify(self: pointer, signal: pointer): void {.importc: "QQmlTypeNotAvailable_virtualbase_connectNotify".}
proc fcQQmlTypeNotAvailable_virtualbase_disconnectNotify(self: pointer, signal: pointer): void {.importc: "QQmlTypeNotAvailable_virtualbase_disconnectNotify".}
proc fcQQmlTypeNotAvailable_protectedbase_sender(self: pointer): pointer {.importc: "QQmlTypeNotAvailable_protectedbase_sender".}
proc fcQQmlTypeNotAvailable_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QQmlTypeNotAvailable_protectedbase_senderSignalIndex".}
proc fcQQmlTypeNotAvailable_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QQmlTypeNotAvailable_protectedbase_receivers".}
proc fcQQmlTypeNotAvailable_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QQmlTypeNotAvailable_protectedbase_isSignalConnected".}
proc fcQQmlTypeNotAvailable_new(vtbl: pointer, vdata: csize_t): ptr cQQmlTypeNotAvailable {.importc: "QQmlTypeNotAvailable_new".}
proc fcQQmlTypeNotAvailable_staticMetaObject(): pointer {.importc: "QQmlTypeNotAvailable_staticMetaObject".}

proc metaObject*(self: gen_qqml_types.QQmlTypeNotAvailable): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQQmlTypeNotAvailable_metaObject(self.h), owned: false)

proc metacast*(self: gen_qqml_types.QQmlTypeNotAvailable, param1: cstring): pointer =
  fcQQmlTypeNotAvailable_metacast(self.h, param1)

proc metacall*(self: gen_qqml_types.QQmlTypeNotAvailable, param1: cint, param2: cint, param3: pointer): cint =
  fcQQmlTypeNotAvailable_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qqml_types.QQmlTypeNotAvailable, s: cstring): string =
  let v_ms = fcQQmlTypeNotAvailable_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qqml_types.QQmlTypeNotAvailable, s: cstring, c: cstring): string =
  let v_ms = fcQQmlTypeNotAvailable_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qqml_types.QQmlTypeNotAvailable, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQQmlTypeNotAvailable_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

type QQmlTypeNotAvailablemetaObjectProc* = proc(self: QQmlTypeNotAvailable): gen_qobjectdefs_types.QMetaObject {.raises: [], gcsafe.}
type QQmlTypeNotAvailablemetacastProc* = proc(self: QQmlTypeNotAvailable, param1: cstring): pointer {.raises: [], gcsafe.}
type QQmlTypeNotAvailablemetacallProc* = proc(self: QQmlTypeNotAvailable, param1: cint, param2: cint, param3: pointer): cint {.raises: [], gcsafe.}
type QQmlTypeNotAvailableeventProc* = proc(self: QQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QQmlTypeNotAvailableeventFilterProc* = proc(self: QQmlTypeNotAvailable, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QQmlTypeNotAvailabletimerEventProc* = proc(self: QQmlTypeNotAvailable, event: gen_qcoreevent_types.QTimerEvent): void {.raises: [], gcsafe.}
type QQmlTypeNotAvailablechildEventProc* = proc(self: QQmlTypeNotAvailable, event: gen_qcoreevent_types.QChildEvent): void {.raises: [], gcsafe.}
type QQmlTypeNotAvailablecustomEventProc* = proc(self: QQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QQmlTypeNotAvailableconnectNotifyProc* = proc(self: QQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}
type QQmlTypeNotAvailabledisconnectNotifyProc* = proc(self: QQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}

type QQmlTypeNotAvailableVTable* {.inheritable, pure.} = object
  vtbl: cQQmlTypeNotAvailableVTable
  metaObject*: QQmlTypeNotAvailablemetaObjectProc
  metacast*: QQmlTypeNotAvailablemetacastProc
  metacall*: QQmlTypeNotAvailablemetacallProc
  event*: QQmlTypeNotAvailableeventProc
  eventFilter*: QQmlTypeNotAvailableeventFilterProc
  timerEvent*: QQmlTypeNotAvailabletimerEventProc
  childEvent*: QQmlTypeNotAvailablechildEventProc
  customEvent*: QQmlTypeNotAvailablecustomEventProc
  connectNotify*: QQmlTypeNotAvailableconnectNotifyProc
  disconnectNotify*: QQmlTypeNotAvailabledisconnectNotifyProc

proc QQmlTypeNotAvailablemetaObject*(self: gen_qqml_types.QQmlTypeNotAvailable): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQQmlTypeNotAvailable_virtualbase_metaObject(self.h), owned: false)

proc QQmlTypeNotAvailablemetacast*(self: gen_qqml_types.QQmlTypeNotAvailable, param1: cstring): pointer =
  fcQQmlTypeNotAvailable_virtualbase_metacast(self.h, param1)

proc QQmlTypeNotAvailablemetacall*(self: gen_qqml_types.QQmlTypeNotAvailable, param1: cint, param2: cint, param3: pointer): cint =
  fcQQmlTypeNotAvailable_virtualbase_metacall(self.h, cint(param1), param2, param3)

proc QQmlTypeNotAvailableevent*(self: gen_qqml_types.QQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): bool =
  fcQQmlTypeNotAvailable_virtualbase_event(self.h, event.h)

proc QQmlTypeNotAvailableeventFilter*(self: gen_qqml_types.QQmlTypeNotAvailable, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool =
  fcQQmlTypeNotAvailable_virtualbase_eventFilter(self.h, watched.h, event.h)

proc QQmlTypeNotAvailabletimerEvent*(self: gen_qqml_types.QQmlTypeNotAvailable, event: gen_qcoreevent_types.QTimerEvent): void =
  fcQQmlTypeNotAvailable_virtualbase_timerEvent(self.h, event.h)

proc QQmlTypeNotAvailablechildEvent*(self: gen_qqml_types.QQmlTypeNotAvailable, event: gen_qcoreevent_types.QChildEvent): void =
  fcQQmlTypeNotAvailable_virtualbase_childEvent(self.h, event.h)

proc QQmlTypeNotAvailablecustomEvent*(self: gen_qqml_types.QQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): void =
  fcQQmlTypeNotAvailable_virtualbase_customEvent(self.h, event.h)

proc QQmlTypeNotAvailableconnectNotify*(self: gen_qqml_types.QQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQQmlTypeNotAvailable_virtualbase_connectNotify(self.h, signal.h)

proc QQmlTypeNotAvailabledisconnectNotify*(self: gen_qqml_types.QQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQQmlTypeNotAvailable_virtualbase_disconnectNotify(self.h, signal.h)


proc fcQQmlTypeNotAvailable_vtable_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  var virtualReturn = vtbl[].metaObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQQmlTypeNotAvailable_vtable_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = (param1)
  var virtualReturn = vtbl[].metacast(self, slotval1)
  virtualReturn

proc fcQQmlTypeNotAvailable_vtable_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = vtbl[].metacall(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQQmlTypeNotAvailable_vtable_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].event(self, slotval1)
  virtualReturn

proc fcQQmlTypeNotAvailable_vtable_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].eventFilter(self, slotval1, slotval2)
  virtualReturn

proc fcQQmlTypeNotAvailable_vtable_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  vtbl[].timerEvent(self, slotval1)

proc fcQQmlTypeNotAvailable_vtable_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  vtbl[].childEvent(self, slotval1)

proc fcQQmlTypeNotAvailable_vtable_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].customEvent(self, slotval1)

proc fcQQmlTypeNotAvailable_vtable_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].connectNotify(self, slotval1)

proc fcQQmlTypeNotAvailable_vtable_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
  let self = QQmlTypeNotAvailable(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].disconnectNotify(self, slotval1)

type VirtualQQmlTypeNotAvailable* {.inheritable.} = ref object of QQmlTypeNotAvailable
  vtbl*: cQQmlTypeNotAvailableVTable

method metaObject*(self: VirtualQQmlTypeNotAvailable): gen_qobjectdefs_types.QMetaObject {.base.} =
  QQmlTypeNotAvailablemetaObject(self[])
method metacast*(self: VirtualQQmlTypeNotAvailable, param1: cstring): pointer {.base.} =
  QQmlTypeNotAvailablemetacast(self[], param1)
method metacall*(self: VirtualQQmlTypeNotAvailable, param1: cint, param2: cint, param3: pointer): cint {.base.} =
  QQmlTypeNotAvailablemetacall(self[], param1, param2, param3)
method event*(self: VirtualQQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QQmlTypeNotAvailableevent(self[], event)
method eventFilter*(self: VirtualQQmlTypeNotAvailable, watched: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QQmlTypeNotAvailableeventFilter(self[], watched, event)
method timerEvent*(self: VirtualQQmlTypeNotAvailable, event: gen_qcoreevent_types.QTimerEvent): void {.base.} =
  QQmlTypeNotAvailabletimerEvent(self[], event)
method childEvent*(self: VirtualQQmlTypeNotAvailable, event: gen_qcoreevent_types.QChildEvent): void {.base.} =
  QQmlTypeNotAvailablechildEvent(self[], event)
method customEvent*(self: VirtualQQmlTypeNotAvailable, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QQmlTypeNotAvailablecustomEvent(self[], event)
method connectNotify*(self: VirtualQQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QQmlTypeNotAvailableconnectNotify(self[], signal)
method disconnectNotify*(self: VirtualQQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QQmlTypeNotAvailabledisconnectNotify(self[], signal)

proc fcQQmlTypeNotAvailable_method_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  var virtualReturn = inst.metaObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQQmlTypeNotAvailable_method_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = (param1)
  var virtualReturn = inst.metacast(slotval1)
  virtualReturn

proc fcQQmlTypeNotAvailable_method_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = inst.metacall(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQQmlTypeNotAvailable_method_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.event(slotval1)
  virtualReturn

proc fcQQmlTypeNotAvailable_method_callback_eventFilter(self: pointer, watched: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: watched, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.eventFilter(slotval1, slotval2)
  virtualReturn

proc fcQQmlTypeNotAvailable_method_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  inst.timerEvent(slotval1)

proc fcQQmlTypeNotAvailable_method_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  inst.childEvent(slotval1)

proc fcQQmlTypeNotAvailable_method_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.customEvent(slotval1)

proc fcQQmlTypeNotAvailable_method_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.connectNotify(slotval1)

proc fcQQmlTypeNotAvailable_method_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQQmlTypeNotAvailable](fcQQmlTypeNotAvailable_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.disconnectNotify(slotval1)


proc sender*(self: gen_qqml_types.QQmlTypeNotAvailable): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQQmlTypeNotAvailable_protectedbase_sender(self.h), owned: false)

proc senderSignalIndex*(self: gen_qqml_types.QQmlTypeNotAvailable): cint =
  fcQQmlTypeNotAvailable_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qqml_types.QQmlTypeNotAvailable, signal: cstring): cint =
  fcQQmlTypeNotAvailable_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qqml_types.QQmlTypeNotAvailable, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQQmlTypeNotAvailable_protectedbase_isSignalConnected(self.h, signal.h)

proc create*(T: type gen_qqml_types.QQmlTypeNotAvailable,
    vtbl: ref QQmlTypeNotAvailableVTable = nil): gen_qqml_types.QQmlTypeNotAvailable =
  let vtbl = if vtbl == nil: new QQmlTypeNotAvailableVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QQmlTypeNotAvailableVTable](fcQQmlTypeNotAvailable_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQQmlTypeNotAvailable_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQQmlTypeNotAvailable_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQQmlTypeNotAvailable_vtable_callback_metacall
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQQmlTypeNotAvailable_vtable_callback_event
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQQmlTypeNotAvailable_vtable_callback_eventFilter
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQQmlTypeNotAvailable_vtable_callback_timerEvent
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQQmlTypeNotAvailable_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQQmlTypeNotAvailable_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQQmlTypeNotAvailable_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQQmlTypeNotAvailable_vtable_callback_disconnectNotify
  let tmp = gen_qqml_types.QQmlTypeNotAvailable(h: fcQQmlTypeNotAvailable_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQQmlTypeNotAvailable_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQQmlTypeNotAvailable_mvtbl = cQQmlTypeNotAvailableVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQQmlTypeNotAvailable()[])](self.fcQQmlTypeNotAvailable_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  metaObject: fcQQmlTypeNotAvailable_method_callback_metaObject,
  metacast: fcQQmlTypeNotAvailable_method_callback_metacast,
  metacall: fcQQmlTypeNotAvailable_method_callback_metacall,
  event: fcQQmlTypeNotAvailable_method_callback_event,
  eventFilter: fcQQmlTypeNotAvailable_method_callback_eventFilter,
  timerEvent: fcQQmlTypeNotAvailable_method_callback_timerEvent,
  childEvent: fcQQmlTypeNotAvailable_method_callback_childEvent,
  customEvent: fcQQmlTypeNotAvailable_method_callback_customEvent,
  connectNotify: fcQQmlTypeNotAvailable_method_callback_connectNotify,
  disconnectNotify: fcQQmlTypeNotAvailable_method_callback_disconnectNotify,
)
proc create*(T: type gen_qqml_types.QQmlTypeNotAvailable,
    inst: VirtualQQmlTypeNotAvailable) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQQmlTypeNotAvailable_new(addr(cQQmlTypeNotAvailable_mvtbl), csize_t(sizeof(pointer)))
  fcQQmlTypeNotAvailable_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc staticMetaObject*(_: type gen_qqml_types.QQmlTypeNotAvailable): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQQmlTypeNotAvailable_staticMetaObject())
