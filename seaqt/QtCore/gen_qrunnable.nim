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


import ./gen_qrunnable_types
export gen_qrunnable_types


type cQRunnable*{.exportc: "QRunnable", incompleteStruct.} = object

proc fcQRunnable_run(self: pointer): void {.importc: "QRunnable_run".}
proc fcQRunnable_autoDelete(self: pointer): bool {.importc: "QRunnable_autoDelete".}
proc fcQRunnable_setAutoDelete(self: pointer, x_autoDelete: bool): void {.importc: "QRunnable_setAutoDelete".}
proc fcQRunnable_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QRunnable_operatorAssign".}
proc fcQRunnable_vdata(self: pointer): ptr pointer {.importc: "QRunnable_vdata".}
proc fvdata_cQRunnable(self: pointer): pointer {.importc: "vdata_QRunnable".}

type cQRunnableVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  run*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQRunnable_new(vtbl: pointer, vdata: csize_t): ptr cQRunnable {.importc: "QRunnable_new".}
proc fcQRunnable_delete(self: pointer) {.importc: "QRunnable_delete".}

proc run*(self: gen_qrunnable_types.QRunnable): void =
  fcQRunnable_run(self.h)

proc autoDelete*(self: gen_qrunnable_types.QRunnable): bool =
  fcQRunnable_autoDelete(self.h)

proc setAutoDelete*(self: gen_qrunnable_types.QRunnable, x_autoDelete: bool): void =
  fcQRunnable_setAutoDelete(self.h, x_autoDelete)

proc operatorAssign*(self: gen_qrunnable_types.QRunnable, fromVal: gen_qrunnable_types.QRunnable): void =
  fcQRunnable_operatorAssign(self.h, fromVal.h)

type QRunnablerunProc* = proc(self: QRunnable): void {.raises: [], gcsafe.}
type QRunnableVTable* = object
  vtbl: cQRunnableVTable
  run*: QRunnablerunProc


proc fcQRunnable_vtable_callback_run(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QRunnableVTable](fcQRunnable_vdata(self)[])
  let self = QRunnable(h: self)
  vtbl[].run(self)

type VirtualQRunnable* {.inheritable.} = ref object of QRunnable
  vtbl*: cQRunnableVTable

method run*(self: VirtualQRunnable): void {.base.} =
  raiseAssert("missing implementation of QRunnable.run")

proc fcQRunnable_method_callback_run(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQRunnable](fcQRunnable_vdata(self)[])
  inst.run()


proc create*(T: type gen_qrunnable_types.QRunnable,
    vtbl: ref QRunnableVTable = nil): gen_qrunnable_types.QRunnable =
  let vtbl = if vtbl == nil: new QRunnableVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QRunnableVTable](fcQRunnable_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].run):
    vtbl[].vtbl.run = fcQRunnable_vtable_callback_run
  let tmp = gen_qrunnable_types.QRunnable(h: fcQRunnable_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))))
  fcQRunnable_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQRunnable_mvtbl = cQRunnableVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQRunnable()[])](self.fcQRunnable_vdata()[])
    inst[].h = nil,

  run: fcQRunnable_method_callback_run,
)
proc create*(T: type gen_qrunnable_types.QRunnable,
    inst: VirtualQRunnable) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQRunnable_new(addr(cQRunnable_mvtbl), csize_t(sizeof(pointer)))
  fcQRunnable_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc delete*(self: gen_qrunnable_types.QRunnable) =
  fcQRunnable_delete(self.h)
