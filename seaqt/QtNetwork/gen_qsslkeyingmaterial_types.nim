type QSslKeyingMaterial* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

import ./qtnetwork_pkg

{.compile("gen_qsslkeyingmaterial.cpp", QtNetworkCFlags).}

proc fcQSslKeyingMaterial_delete(self: pointer) {.importc: "QSslKeyingMaterial_delete".}
proc `=destroy`(self: var QSslKeyingMaterial) =
  if self.owned: fcQSslKeyingMaterial_delete(self.h)

proc `=sink`(dest: var QSslKeyingMaterial, source: QSslKeyingMaterial) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QSslKeyingMaterial, source: QSslKeyingMaterial) {.error.}
proc delete*(self: sink QSslKeyingMaterial) =
  let h = self.h
  wasMoved(self)
  fcQSslKeyingMaterial_delete(h)

