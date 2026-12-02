import ./qtwidgets_pkg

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


{.compile("gen_qtreeview.cpp", QtWidgetsCFlags).}


import ./gen_qtreeview_types
export gen_qtreeview_types

import
  ../QtCore/gen_qabstractitemmodel_types,
  ../QtCore/gen_qcoreevent_types,
  ../QtCore/gen_qitemselectionmodel_types,
  ../QtCore/gen_qmargins_types,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qsize_types,
  ../QtCore/gen_qvariant_types,
  ../QtGui/gen_qevent_types,
  ../QtGui/gen_qpaintdevice_types,
  ../QtGui/gen_qpaintengine_types,
  ../QtGui/gen_qpainter_types,
  ../QtGui/gen_qregion_types,
  ./gen_qabstractitemdelegate_types,
  ./gen_qabstractitemview,
  ./gen_qheaderview_types,
  ./gen_qstyleoption_types,
  ./gen_qwidget_types
export
  gen_qabstractitemmodel_types,
  gen_qcoreevent_types,
  gen_qitemselectionmodel_types,
  gen_qmargins_types,
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qpoint_types,
  gen_qrect_types,
  gen_qsize_types,
  gen_qvariant_types,
  gen_qevent_types,
  gen_qpaintdevice_types,
  gen_qpaintengine_types,
  gen_qpainter_types,
  gen_qregion_types,
  gen_qabstractitemdelegate_types,
  gen_qabstractitemview,
  gen_qheaderview_types,
  gen_qstyleoption_types,
  gen_qwidget_types

type cQTreeView*{.exportc: "QTreeView", incompleteStruct.} = object

proc fcQTreeView_metaObject(self: pointer): pointer {.importc: "QTreeView_metaObject".}
proc fcQTreeView_metacast(self: pointer, param1: cstring): pointer {.importc: "QTreeView_metacast".}
proc fcQTreeView_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QTreeView_metacall".}
proc fcQTreeView_trS(s: cstring): struct_seaqt_string {.importc: "QTreeView_tr_s".}
proc fcQTreeView_setModel(self: pointer, model: pointer): void {.importc: "QTreeView_setModel".}
proc fcQTreeView_setRootIndex(self: pointer, index: pointer): void {.importc: "QTreeView_setRootIndex".}
proc fcQTreeView_setSelectionModel(self: pointer, selectionModel: pointer): void {.importc: "QTreeView_setSelectionModel".}
proc fcQTreeView_header(self: pointer): pointer {.importc: "QTreeView_header".}
proc fcQTreeView_setHeader(self: pointer, header: pointer): void {.importc: "QTreeView_setHeader".}
proc fcQTreeView_autoExpandDelay(self: pointer): cint {.importc: "QTreeView_autoExpandDelay".}
proc fcQTreeView_setAutoExpandDelay(self: pointer, delay: cint): void {.importc: "QTreeView_setAutoExpandDelay".}
proc fcQTreeView_indentation(self: pointer): cint {.importc: "QTreeView_indentation".}
proc fcQTreeView_setIndentation(self: pointer, i: cint): void {.importc: "QTreeView_setIndentation".}
proc fcQTreeView_resetIndentation(self: pointer): void {.importc: "QTreeView_resetIndentation".}
proc fcQTreeView_rootIsDecorated(self: pointer): bool {.importc: "QTreeView_rootIsDecorated".}
proc fcQTreeView_setRootIsDecorated(self: pointer, show: bool): void {.importc: "QTreeView_setRootIsDecorated".}
proc fcQTreeView_uniformRowHeights(self: pointer): bool {.importc: "QTreeView_uniformRowHeights".}
proc fcQTreeView_setUniformRowHeights(self: pointer, uniform: bool): void {.importc: "QTreeView_setUniformRowHeights".}
proc fcQTreeView_itemsExpandable(self: pointer): bool {.importc: "QTreeView_itemsExpandable".}
proc fcQTreeView_setItemsExpandable(self: pointer, enable: bool): void {.importc: "QTreeView_setItemsExpandable".}
proc fcQTreeView_expandsOnDoubleClick(self: pointer): bool {.importc: "QTreeView_expandsOnDoubleClick".}
proc fcQTreeView_setExpandsOnDoubleClick(self: pointer, enable: bool): void {.importc: "QTreeView_setExpandsOnDoubleClick".}
proc fcQTreeView_columnViewportPosition(self: pointer, column: cint): cint {.importc: "QTreeView_columnViewportPosition".}
proc fcQTreeView_columnWidth(self: pointer, column: cint): cint {.importc: "QTreeView_columnWidth".}
proc fcQTreeView_setColumnWidth(self: pointer, column: cint, width: cint): void {.importc: "QTreeView_setColumnWidth".}
proc fcQTreeView_columnAt(self: pointer, x: cint): cint {.importc: "QTreeView_columnAt".}
proc fcQTreeView_isColumnHidden(self: pointer, column: cint): bool {.importc: "QTreeView_isColumnHidden".}
proc fcQTreeView_setColumnHidden(self: pointer, column: cint, hide: bool): void {.importc: "QTreeView_setColumnHidden".}
proc fcQTreeView_isHeaderHidden(self: pointer): bool {.importc: "QTreeView_isHeaderHidden".}
proc fcQTreeView_setHeaderHidden(self: pointer, hide: bool): void {.importc: "QTreeView_setHeaderHidden".}
proc fcQTreeView_isRowHidden(self: pointer, row: cint, parent: pointer): bool {.importc: "QTreeView_isRowHidden".}
proc fcQTreeView_setRowHidden(self: pointer, row: cint, parent: pointer, hide: bool): void {.importc: "QTreeView_setRowHidden".}
proc fcQTreeView_isFirstColumnSpanned(self: pointer, row: cint, parent: pointer): bool {.importc: "QTreeView_isFirstColumnSpanned".}
proc fcQTreeView_setFirstColumnSpanned(self: pointer, row: cint, parent: pointer, span: bool): void {.importc: "QTreeView_setFirstColumnSpanned".}
proc fcQTreeView_isExpanded(self: pointer, index: pointer): bool {.importc: "QTreeView_isExpanded".}
proc fcQTreeView_setExpanded(self: pointer, index: pointer, expand: bool): void {.importc: "QTreeView_setExpanded".}
proc fcQTreeView_setSortingEnabled(self: pointer, enable: bool): void {.importc: "QTreeView_setSortingEnabled".}
proc fcQTreeView_isSortingEnabled(self: pointer): bool {.importc: "QTreeView_isSortingEnabled".}
proc fcQTreeView_setAnimated(self: pointer, enable: bool): void {.importc: "QTreeView_setAnimated".}
proc fcQTreeView_isAnimated(self: pointer): bool {.importc: "QTreeView_isAnimated".}
proc fcQTreeView_setAllColumnsShowFocus(self: pointer, enable: bool): void {.importc: "QTreeView_setAllColumnsShowFocus".}
proc fcQTreeView_allColumnsShowFocus(self: pointer): bool {.importc: "QTreeView_allColumnsShowFocus".}
proc fcQTreeView_setWordWrap(self: pointer, on: bool): void {.importc: "QTreeView_setWordWrap".}
proc fcQTreeView_wordWrap(self: pointer): bool {.importc: "QTreeView_wordWrap".}
proc fcQTreeView_setTreePosition(self: pointer, logicalIndex: cint): void {.importc: "QTreeView_setTreePosition".}
proc fcQTreeView_treePosition(self: pointer): cint {.importc: "QTreeView_treePosition".}
proc fcQTreeView_keyboardSearch(self: pointer, search: struct_seaqt_string): void {.importc: "QTreeView_keyboardSearch".}
proc fcQTreeView_visualRect(self: pointer, index: pointer): pointer {.importc: "QTreeView_visualRect".}
proc fcQTreeView_itemDecorationRect(self: pointer, index: pointer): pointer {.importc: "QTreeView_itemDecorationRect".}
proc fcQTreeView_scrollTo(self: pointer, index: pointer, hint: cint): void {.importc: "QTreeView_scrollTo".}
proc fcQTreeView_indexAt(self: pointer, p: pointer): pointer {.importc: "QTreeView_indexAt".}
proc fcQTreeView_indexAbove(self: pointer, index: pointer): pointer {.importc: "QTreeView_indexAbove".}
proc fcQTreeView_indexBelow(self: pointer, index: pointer): pointer {.importc: "QTreeView_indexBelow".}
proc fcQTreeView_doItemsLayout(self: pointer): void {.importc: "QTreeView_doItemsLayout".}
proc fcQTreeView_reset(self: pointer): void {.importc: "QTreeView_reset".}
proc fcQTreeView_dataChanged(self: pointer, topLeft: pointer, bottomRight: pointer, roles: struct_seaqt_array): void {.importc: "QTreeView_dataChanged".}
proc fcQTreeView_selectAll(self: pointer): void {.importc: "QTreeView_selectAll".}
proc fcQTreeView_expanded(self: pointer, index: pointer): void {.importc: "QTreeView_expanded".}
proc fcQTreeView_connect_expanded(self: pointer, slot: int, callback: proc (slot: int, index: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTreeView_connect_expanded".}
proc fcQTreeView_collapsed(self: pointer, index: pointer): void {.importc: "QTreeView_collapsed".}
proc fcQTreeView_connect_collapsed(self: pointer, slot: int, callback: proc (slot: int, index: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QTreeView_connect_collapsed".}
proc fcQTreeView_hideColumn(self: pointer, column: cint): void {.importc: "QTreeView_hideColumn".}
proc fcQTreeView_showColumn(self: pointer, column: cint): void {.importc: "QTreeView_showColumn".}
proc fcQTreeView_expand(self: pointer, index: pointer): void {.importc: "QTreeView_expand".}
proc fcQTreeView_collapse(self: pointer, index: pointer): void {.importc: "QTreeView_collapse".}
proc fcQTreeView_resizeColumnToContents(self: pointer, column: cint): void {.importc: "QTreeView_resizeColumnToContents".}
proc fcQTreeView_sortByColumn(self: pointer, column: cint, order: cint): void {.importc: "QTreeView_sortByColumn".}
proc fcQTreeView_expandAll(self: pointer): void {.importc: "QTreeView_expandAll".}
proc fcQTreeView_expandRecursivelyIndex(self: pointer, index: pointer): void {.importc: "QTreeView_expandRecursively_index".}
proc fcQTreeView_collapseAll(self: pointer): void {.importc: "QTreeView_collapseAll".}
proc fcQTreeView_expandToDepth(self: pointer, depth: cint): void {.importc: "QTreeView_expandToDepth".}
proc fcQTreeView_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QTreeView_tr_s_c".}
proc fcQTreeView_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QTreeView_tr_s_c_n".}
proc fcQTreeView_expandRecursivelyIndexDepth(self: pointer, index: pointer, depth: cint): void {.importc: "QTreeView_expandRecursively_index_depth".}
proc fcQTreeView_vdata(self: pointer): ptr pointer {.importc: "QTreeView_vdata".}
proc fvdata_cQTreeView(self: pointer): pointer {.importc: "vdata_QTreeView".}

type cQTreeViewVTable {.pure.} = object
  destructor*: proc(self: pointer) {.cdecl, raises:[], gcsafe.}
  metaObject*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  metacast*: proc(self: pointer, param1: cstring): pointer {.cdecl, raises: [], gcsafe.}
  metacall*: proc(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl, raises: [], gcsafe.}
  setModel*: proc(self: pointer, model: pointer): void {.cdecl, raises: [], gcsafe.}
  setRootIndex*: proc(self: pointer, index: pointer): void {.cdecl, raises: [], gcsafe.}
  setSelectionModel*: proc(self: pointer, selectionModel: pointer): void {.cdecl, raises: [], gcsafe.}
  keyboardSearch*: proc(self: pointer, search: struct_seaqt_string): void {.cdecl, raises: [], gcsafe.}
  visualRect*: proc(self: pointer, index: pointer): pointer {.cdecl, raises: [], gcsafe.}
  scrollTo*: proc(self: pointer, index: pointer, hint: cint): void {.cdecl, raises: [], gcsafe.}
  indexAt*: proc(self: pointer, p: pointer): pointer {.cdecl, raises: [], gcsafe.}
  doItemsLayout*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  reset*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  dataChanged*: proc(self: pointer, topLeft: pointer, bottomRight: pointer, roles: struct_seaqt_array): void {.cdecl, raises: [], gcsafe.}
  selectAll*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  verticalScrollbarValueChanged*: proc(self: pointer, value: cint): void {.cdecl, raises: [], gcsafe.}
  scrollContentsBy*: proc(self: pointer, dx: cint, dy: cint): void {.cdecl, raises: [], gcsafe.}
  rowsInserted*: proc(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl, raises: [], gcsafe.}
  rowsAboutToBeRemoved*: proc(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl, raises: [], gcsafe.}
  moveCursor*: proc(self: pointer, cursorAction: cint, modifiers: cint): pointer {.cdecl, raises: [], gcsafe.}
  horizontalOffset*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  verticalOffset*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  setSelection*: proc(self: pointer, rect: pointer, command: cint): void {.cdecl, raises: [], gcsafe.}
  visualRegionForSelection*: proc(self: pointer, selection: pointer): pointer {.cdecl, raises: [], gcsafe.}
  selectedIndexes*: proc(self: pointer): struct_seaqt_array {.cdecl, raises: [], gcsafe.}
  changeEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  timerEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  paintEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  drawRow*: proc(self: pointer, painter: pointer, options: pointer, index: pointer): void {.cdecl, raises: [], gcsafe.}
  drawBranches*: proc(self: pointer, painter: pointer, rect: pointer, index: pointer): void {.cdecl, raises: [], gcsafe.}
  mousePressEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseReleaseEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseDoubleClickEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  mouseMoveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  keyPressEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  dragMoveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  viewportEvent*: proc(self: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  updateGeometries*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  viewportSizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  sizeHintForColumn*: proc(self: pointer, column: cint): cint {.cdecl, raises: [], gcsafe.}
  horizontalScrollbarAction*: proc(self: pointer, action: cint): void {.cdecl, raises: [], gcsafe.}
  isIndexHidden*: proc(self: pointer, index: pointer): bool {.cdecl, raises: [], gcsafe.}
  selectionChanged*: proc(self: pointer, selected: pointer, deselected: pointer): void {.cdecl, raises: [], gcsafe.}
  currentChanged*: proc(self: pointer, current: pointer, previous: pointer): void {.cdecl, raises: [], gcsafe.}
  sizeHintForRow*: proc(self: pointer, row: cint): cint {.cdecl, raises: [], gcsafe.}
  itemDelegateForIndex*: proc(self: pointer, index: pointer): pointer {.cdecl, raises: [], gcsafe.}
  inputMethodQuery*: proc(self: pointer, query: cint): pointer {.cdecl, raises: [], gcsafe.}
  updateEditorData*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  updateEditorGeometries*: proc(self: pointer): void {.cdecl, raises: [], gcsafe.}
  verticalScrollbarAction*: proc(self: pointer, action: cint): void {.cdecl, raises: [], gcsafe.}
  horizontalScrollbarValueChanged*: proc(self: pointer, value: cint): void {.cdecl, raises: [], gcsafe.}
  closeEditor*: proc(self: pointer, editor: pointer, hint: cint): void {.cdecl, raises: [], gcsafe.}
  commitData*: proc(self: pointer, editor: pointer): void {.cdecl, raises: [], gcsafe.}
  editorDestroyed*: proc(self: pointer, editor: pointer): void {.cdecl, raises: [], gcsafe.}
  editIndexTriggerEvent*: proc(self: pointer, index: pointer, trigger: cint, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  selectionCommand*: proc(self: pointer, index: pointer, event: pointer): cint {.cdecl, raises: [], gcsafe.}
  startDrag*: proc(self: pointer, supportedActions: cint): void {.cdecl, raises: [], gcsafe.}
  initViewItemOption*: proc(self: pointer, option: pointer): void {.cdecl, raises: [], gcsafe.}
  focusNextPrevChild*: proc(self: pointer, next: bool): bool {.cdecl, raises: [], gcsafe.}
  event*: proc(self: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  dragEnterEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  dragLeaveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  dropEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  focusInEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  focusOutEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  resizeEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  inputMethodEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  eventFilter*: proc(self: pointer, objectVal: pointer, event: pointer): bool {.cdecl, raises: [], gcsafe.}
  minimumSizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  sizeHint*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  setupViewport*: proc(self: pointer, viewport: pointer): void {.cdecl, raises: [], gcsafe.}
  wheelEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  contextMenuEvent*: proc(self: pointer, param1: pointer): void {.cdecl, raises: [], gcsafe.}
  initStyleOption*: proc(self: pointer, option: pointer): void {.cdecl, raises: [], gcsafe.}
  devType*: proc(self: pointer): cint {.cdecl, raises: [], gcsafe.}
  setVisible*: proc(self: pointer, visible: bool): void {.cdecl, raises: [], gcsafe.}
  heightForWidth*: proc(self: pointer, param1: cint): cint {.cdecl, raises: [], gcsafe.}
  hasHeightForWidth*: proc(self: pointer): bool {.cdecl, raises: [], gcsafe.}
  paintEngine*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  keyReleaseEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  enterEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  leaveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  moveEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  closeEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  tabletEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  actionEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  showEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  hideEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  nativeEvent*: proc(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl, raises: [], gcsafe.}
  metric*: proc(self: pointer, param1: cint): cint {.cdecl, raises: [], gcsafe.}
  initPainter*: proc(self: pointer, painter: pointer): void {.cdecl, raises: [], gcsafe.}
  redirected*: proc(self: pointer, offset: pointer): pointer {.cdecl, raises: [], gcsafe.}
  sharedPainter*: proc(self: pointer): pointer {.cdecl, raises: [], gcsafe.}
  childEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  customEvent*: proc(self: pointer, event: pointer): void {.cdecl, raises: [], gcsafe.}
  connectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
  disconnectNotify*: proc(self: pointer, signal: pointer): void {.cdecl, raises: [], gcsafe.}
proc fcQTreeView_virtualbase_metaObject(self: pointer): pointer {.importc: "QTreeView_virtualbase_metaObject".}
proc fcQTreeView_virtualbase_metacast(self: pointer, param1: cstring): pointer {.importc: "QTreeView_virtualbase_metacast".}
proc fcQTreeView_virtualbase_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QTreeView_virtualbase_metacall".}
proc fcQTreeView_virtualbase_setModel(self: pointer, model: pointer): void {.importc: "QTreeView_virtualbase_setModel".}
proc fcQTreeView_virtualbase_setRootIndex(self: pointer, index: pointer): void {.importc: "QTreeView_virtualbase_setRootIndex".}
proc fcQTreeView_virtualbase_setSelectionModel(self: pointer, selectionModel: pointer): void {.importc: "QTreeView_virtualbase_setSelectionModel".}
proc fcQTreeView_virtualbase_keyboardSearch(self: pointer, search: struct_seaqt_string): void {.importc: "QTreeView_virtualbase_keyboardSearch".}
proc fcQTreeView_virtualbase_visualRect(self: pointer, index: pointer): pointer {.importc: "QTreeView_virtualbase_visualRect".}
proc fcQTreeView_virtualbase_scrollTo(self: pointer, index: pointer, hint: cint): void {.importc: "QTreeView_virtualbase_scrollTo".}
proc fcQTreeView_virtualbase_indexAt(self: pointer, p: pointer): pointer {.importc: "QTreeView_virtualbase_indexAt".}
proc fcQTreeView_virtualbase_doItemsLayout(self: pointer): void {.importc: "QTreeView_virtualbase_doItemsLayout".}
proc fcQTreeView_virtualbase_reset(self: pointer): void {.importc: "QTreeView_virtualbase_reset".}
proc fcQTreeView_virtualbase_dataChanged(self: pointer, topLeft: pointer, bottomRight: pointer, roles: struct_seaqt_array): void {.importc: "QTreeView_virtualbase_dataChanged".}
proc fcQTreeView_virtualbase_selectAll(self: pointer): void {.importc: "QTreeView_virtualbase_selectAll".}
proc fcQTreeView_virtualbase_verticalScrollbarValueChanged(self: pointer, value: cint): void {.importc: "QTreeView_virtualbase_verticalScrollbarValueChanged".}
proc fcQTreeView_virtualbase_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.importc: "QTreeView_virtualbase_scrollContentsBy".}
proc fcQTreeView_virtualbase_rowsInserted(self: pointer, parent: pointer, start: cint, endVal: cint): void {.importc: "QTreeView_virtualbase_rowsInserted".}
proc fcQTreeView_virtualbase_rowsAboutToBeRemoved(self: pointer, parent: pointer, start: cint, endVal: cint): void {.importc: "QTreeView_virtualbase_rowsAboutToBeRemoved".}
proc fcQTreeView_virtualbase_moveCursor(self: pointer, cursorAction: cint, modifiers: cint): pointer {.importc: "QTreeView_virtualbase_moveCursor".}
proc fcQTreeView_virtualbase_horizontalOffset(self: pointer): cint {.importc: "QTreeView_virtualbase_horizontalOffset".}
proc fcQTreeView_virtualbase_verticalOffset(self: pointer): cint {.importc: "QTreeView_virtualbase_verticalOffset".}
proc fcQTreeView_virtualbase_setSelection(self: pointer, rect: pointer, command: cint): void {.importc: "QTreeView_virtualbase_setSelection".}
proc fcQTreeView_virtualbase_visualRegionForSelection(self: pointer, selection: pointer): pointer {.importc: "QTreeView_virtualbase_visualRegionForSelection".}
proc fcQTreeView_virtualbase_selectedIndexes(self: pointer): struct_seaqt_array {.importc: "QTreeView_virtualbase_selectedIndexes".}
proc fcQTreeView_virtualbase_changeEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_changeEvent".}
proc fcQTreeView_virtualbase_timerEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_timerEvent".}
proc fcQTreeView_virtualbase_paintEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_paintEvent".}
proc fcQTreeView_virtualbase_drawRow(self: pointer, painter: pointer, options: pointer, index: pointer): void {.importc: "QTreeView_virtualbase_drawRow".}
proc fcQTreeView_virtualbase_drawBranches(self: pointer, painter: pointer, rect: pointer, index: pointer): void {.importc: "QTreeView_virtualbase_drawBranches".}
proc fcQTreeView_virtualbase_mousePressEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_mousePressEvent".}
proc fcQTreeView_virtualbase_mouseReleaseEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_mouseReleaseEvent".}
proc fcQTreeView_virtualbase_mouseDoubleClickEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_mouseDoubleClickEvent".}
proc fcQTreeView_virtualbase_mouseMoveEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_mouseMoveEvent".}
proc fcQTreeView_virtualbase_keyPressEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_keyPressEvent".}
proc fcQTreeView_virtualbase_dragMoveEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_dragMoveEvent".}
proc fcQTreeView_virtualbase_viewportEvent(self: pointer, event: pointer): bool {.importc: "QTreeView_virtualbase_viewportEvent".}
proc fcQTreeView_virtualbase_updateGeometries(self: pointer): void {.importc: "QTreeView_virtualbase_updateGeometries".}
proc fcQTreeView_virtualbase_viewportSizeHint(self: pointer): pointer {.importc: "QTreeView_virtualbase_viewportSizeHint".}
proc fcQTreeView_virtualbase_sizeHintForColumn(self: pointer, column: cint): cint {.importc: "QTreeView_virtualbase_sizeHintForColumn".}
proc fcQTreeView_virtualbase_horizontalScrollbarAction(self: pointer, action: cint): void {.importc: "QTreeView_virtualbase_horizontalScrollbarAction".}
proc fcQTreeView_virtualbase_isIndexHidden(self: pointer, index: pointer): bool {.importc: "QTreeView_virtualbase_isIndexHidden".}
proc fcQTreeView_virtualbase_selectionChanged(self: pointer, selected: pointer, deselected: pointer): void {.importc: "QTreeView_virtualbase_selectionChanged".}
proc fcQTreeView_virtualbase_currentChanged(self: pointer, current: pointer, previous: pointer): void {.importc: "QTreeView_virtualbase_currentChanged".}
proc fcQTreeView_virtualbase_sizeHintForRow(self: pointer, row: cint): cint {.importc: "QTreeView_virtualbase_sizeHintForRow".}
proc fcQTreeView_virtualbase_itemDelegateForIndex(self: pointer, index: pointer): pointer {.importc: "QTreeView_virtualbase_itemDelegateForIndex".}
proc fcQTreeView_virtualbase_inputMethodQuery(self: pointer, query: cint): pointer {.importc: "QTreeView_virtualbase_inputMethodQuery".}
proc fcQTreeView_virtualbase_updateEditorData(self: pointer): void {.importc: "QTreeView_virtualbase_updateEditorData".}
proc fcQTreeView_virtualbase_updateEditorGeometries(self: pointer): void {.importc: "QTreeView_virtualbase_updateEditorGeometries".}
proc fcQTreeView_virtualbase_verticalScrollbarAction(self: pointer, action: cint): void {.importc: "QTreeView_virtualbase_verticalScrollbarAction".}
proc fcQTreeView_virtualbase_horizontalScrollbarValueChanged(self: pointer, value: cint): void {.importc: "QTreeView_virtualbase_horizontalScrollbarValueChanged".}
proc fcQTreeView_virtualbase_closeEditor(self: pointer, editor: pointer, hint: cint): void {.importc: "QTreeView_virtualbase_closeEditor".}
proc fcQTreeView_virtualbase_commitData(self: pointer, editor: pointer): void {.importc: "QTreeView_virtualbase_commitData".}
proc fcQTreeView_virtualbase_editorDestroyed(self: pointer, editor: pointer): void {.importc: "QTreeView_virtualbase_editorDestroyed".}
proc fcQTreeView_virtualbase_editIndexTriggerEvent(self: pointer, index: pointer, trigger: cint, event: pointer): bool {.importc: "QTreeView_virtualbase_edit_index_trigger_event".}
proc fcQTreeView_virtualbase_selectionCommand(self: pointer, index: pointer, event: pointer): cint {.importc: "QTreeView_virtualbase_selectionCommand".}
proc fcQTreeView_virtualbase_startDrag(self: pointer, supportedActions: cint): void {.importc: "QTreeView_virtualbase_startDrag".}
proc fcQTreeView_virtualbase_initViewItemOption(self: pointer, option: pointer): void {.importc: "QTreeView_virtualbase_initViewItemOption".}
proc fcQTreeView_virtualbase_focusNextPrevChild(self: pointer, next: bool): bool {.importc: "QTreeView_virtualbase_focusNextPrevChild".}
proc fcQTreeView_virtualbase_event(self: pointer, event: pointer): bool {.importc: "QTreeView_virtualbase_event".}
proc fcQTreeView_virtualbase_dragEnterEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_dragEnterEvent".}
proc fcQTreeView_virtualbase_dragLeaveEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_dragLeaveEvent".}
proc fcQTreeView_virtualbase_dropEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_dropEvent".}
proc fcQTreeView_virtualbase_focusInEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_focusInEvent".}
proc fcQTreeView_virtualbase_focusOutEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_focusOutEvent".}
proc fcQTreeView_virtualbase_resizeEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_resizeEvent".}
proc fcQTreeView_virtualbase_inputMethodEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_inputMethodEvent".}
proc fcQTreeView_virtualbase_eventFilter(self: pointer, objectVal: pointer, event: pointer): bool {.importc: "QTreeView_virtualbase_eventFilter".}
proc fcQTreeView_virtualbase_minimumSizeHint(self: pointer): pointer {.importc: "QTreeView_virtualbase_minimumSizeHint".}
proc fcQTreeView_virtualbase_sizeHint(self: pointer): pointer {.importc: "QTreeView_virtualbase_sizeHint".}
proc fcQTreeView_virtualbase_setupViewport(self: pointer, viewport: pointer): void {.importc: "QTreeView_virtualbase_setupViewport".}
proc fcQTreeView_virtualbase_wheelEvent(self: pointer, param1: pointer): void {.importc: "QTreeView_virtualbase_wheelEvent".}
proc fcQTreeView_virtualbase_contextMenuEvent(self: pointer, param1: pointer): void {.importc: "QTreeView_virtualbase_contextMenuEvent".}
proc fcQTreeView_virtualbase_initStyleOption(self: pointer, option: pointer): void {.importc: "QTreeView_virtualbase_initStyleOption".}
proc fcQTreeView_virtualbase_devType(self: pointer): cint {.importc: "QTreeView_virtualbase_devType".}
proc fcQTreeView_virtualbase_setVisible(self: pointer, visible: bool): void {.importc: "QTreeView_virtualbase_setVisible".}
proc fcQTreeView_virtualbase_heightForWidth(self: pointer, param1: cint): cint {.importc: "QTreeView_virtualbase_heightForWidth".}
proc fcQTreeView_virtualbase_hasHeightForWidth(self: pointer): bool {.importc: "QTreeView_virtualbase_hasHeightForWidth".}
proc fcQTreeView_virtualbase_paintEngine(self: pointer): pointer {.importc: "QTreeView_virtualbase_paintEngine".}
proc fcQTreeView_virtualbase_keyReleaseEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_keyReleaseEvent".}
proc fcQTreeView_virtualbase_enterEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_enterEvent".}
proc fcQTreeView_virtualbase_leaveEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_leaveEvent".}
proc fcQTreeView_virtualbase_moveEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_moveEvent".}
proc fcQTreeView_virtualbase_closeEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_closeEvent".}
proc fcQTreeView_virtualbase_tabletEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_tabletEvent".}
proc fcQTreeView_virtualbase_actionEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_actionEvent".}
proc fcQTreeView_virtualbase_showEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_showEvent".}
proc fcQTreeView_virtualbase_hideEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_hideEvent".}
proc fcQTreeView_virtualbase_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.importc: "QTreeView_virtualbase_nativeEvent".}
proc fcQTreeView_virtualbase_metric(self: pointer, param1: cint): cint {.importc: "QTreeView_virtualbase_metric".}
proc fcQTreeView_virtualbase_initPainter(self: pointer, painter: pointer): void {.importc: "QTreeView_virtualbase_initPainter".}
proc fcQTreeView_virtualbase_redirected(self: pointer, offset: pointer): pointer {.importc: "QTreeView_virtualbase_redirected".}
proc fcQTreeView_virtualbase_sharedPainter(self: pointer): pointer {.importc: "QTreeView_virtualbase_sharedPainter".}
proc fcQTreeView_virtualbase_childEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_childEvent".}
proc fcQTreeView_virtualbase_customEvent(self: pointer, event: pointer): void {.importc: "QTreeView_virtualbase_customEvent".}
proc fcQTreeView_virtualbase_connectNotify(self: pointer, signal: pointer): void {.importc: "QTreeView_virtualbase_connectNotify".}
proc fcQTreeView_virtualbase_disconnectNotify(self: pointer, signal: pointer): void {.importc: "QTreeView_virtualbase_disconnectNotify".}
proc fcQTreeView_protectedbase_columnResized(self: pointer, column: cint, oldSize: cint, newSize: cint): void {.importc: "QTreeView_protectedbase_columnResized".}
proc fcQTreeView_protectedbase_columnCountChanged(self: pointer, oldCount: cint, newCount: cint): void {.importc: "QTreeView_protectedbase_columnCountChanged".}
proc fcQTreeView_protectedbase_columnMoved(self: pointer): void {.importc: "QTreeView_protectedbase_columnMoved".}
proc fcQTreeView_protectedbase_reexpand(self: pointer): void {.importc: "QTreeView_protectedbase_reexpand".}
proc fcQTreeView_protectedbase_rowsRemoved(self: pointer, parent: pointer, first: cint, last: cint): void {.importc: "QTreeView_protectedbase_rowsRemoved".}
proc fcQTreeView_protectedbase_drawTree(self: pointer, painter: pointer, region: pointer): void {.importc: "QTreeView_protectedbase_drawTree".}
proc fcQTreeView_protectedbase_indexRowSizeHint(self: pointer, index: pointer): cint {.importc: "QTreeView_protectedbase_indexRowSizeHint".}
proc fcQTreeView_protectedbase_rowHeight(self: pointer, index: pointer): cint {.importc: "QTreeView_protectedbase_rowHeight".}
proc fcQTreeView_protectedbase_state(self: pointer): cint {.importc: "QTreeView_protectedbase_state".}
proc fcQTreeView_protectedbase_setState(self: pointer, state: cint): void {.importc: "QTreeView_protectedbase_setState".}
proc fcQTreeView_protectedbase_scheduleDelayedItemsLayout(self: pointer): void {.importc: "QTreeView_protectedbase_scheduleDelayedItemsLayout".}
proc fcQTreeView_protectedbase_executeDelayedItemsLayout(self: pointer): void {.importc: "QTreeView_protectedbase_executeDelayedItemsLayout".}
proc fcQTreeView_protectedbase_setDirtyRegion(self: pointer, region: pointer): void {.importc: "QTreeView_protectedbase_setDirtyRegion".}
proc fcQTreeView_protectedbase_scrollDirtyRegion(self: pointer, dx: cint, dy: cint): void {.importc: "QTreeView_protectedbase_scrollDirtyRegion".}
proc fcQTreeView_protectedbase_dirtyRegionOffset(self: pointer): pointer {.importc: "QTreeView_protectedbase_dirtyRegionOffset".}
proc fcQTreeView_protectedbase_startAutoScroll(self: pointer): void {.importc: "QTreeView_protectedbase_startAutoScroll".}
proc fcQTreeView_protectedbase_stopAutoScroll(self: pointer): void {.importc: "QTreeView_protectedbase_stopAutoScroll".}
proc fcQTreeView_protectedbase_doAutoScroll(self: pointer): void {.importc: "QTreeView_protectedbase_doAutoScroll".}
proc fcQTreeView_protectedbase_dropIndicatorPosition(self: pointer): cint {.importc: "QTreeView_protectedbase_dropIndicatorPosition".}
proc fcQTreeView_protectedbase_setViewportMargins_left_top_right_bottom(self: pointer, left: cint, top: cint, right: cint, bottom: cint): void {.importc: "QTreeView_protectedbase_setViewportMargins_left_top_right_bottom".}
proc fcQTreeView_protectedbase_viewportMargins(self: pointer): pointer {.importc: "QTreeView_protectedbase_viewportMargins".}
proc fcQTreeView_protectedbase_drawFrame(self: pointer, param1: pointer): void {.importc: "QTreeView_protectedbase_drawFrame".}
proc fcQTreeView_protectedbase_updateMicroFocus(self: pointer): void {.importc: "QTreeView_protectedbase_updateMicroFocus".}
proc fcQTreeView_protectedbase_create(self: pointer): void {.importc: "QTreeView_protectedbase_create".}
proc fcQTreeView_protectedbase_destroy(self: pointer): void {.importc: "QTreeView_protectedbase_destroy".}
proc fcQTreeView_protectedbase_focusNextChild(self: pointer): bool {.importc: "QTreeView_protectedbase_focusNextChild".}
proc fcQTreeView_protectedbase_focusPreviousChild(self: pointer): bool {.importc: "QTreeView_protectedbase_focusPreviousChild".}
proc fcQTreeView_protectedbase_sender(self: pointer): pointer {.importc: "QTreeView_protectedbase_sender".}
proc fcQTreeView_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QTreeView_protectedbase_senderSignalIndex".}
proc fcQTreeView_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QTreeView_protectedbase_receivers".}
proc fcQTreeView_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QTreeView_protectedbase_isSignalConnected".}
proc fcQTreeView_protectedbase_getDecodedMetricF(self: pointer, metricA: cint, metricB: cint): float64 {.importc: "QTreeView_protectedbase_getDecodedMetricF".}
proc fcQTreeView_new(vtbl: pointer, vdata: csize_t): ptr cQTreeView {.importc: "QTreeView_new".}
proc fcQTreeView_new2(vtbl: pointer, vdata: csize_t, parent: pointer): ptr cQTreeView {.importc: "QTreeView_new_parent".}
proc fcQTreeView_staticMetaObject(): pointer {.importc: "QTreeView_staticMetaObject".}

proc metaObject*(self: gen_qtreeview_types.QTreeView): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTreeView_metaObject(self.h), owned: false)

proc metacast*(self: gen_qtreeview_types.QTreeView, param1: cstring): pointer =
  fcQTreeView_metacast(self.h, param1)

proc metacall*(self: gen_qtreeview_types.QTreeView, param1: cint, param2: cint, param3: pointer): cint =
  fcQTreeView_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qtreeview_types.QTreeView, s: cstring): string =
  let v_ms = fcQTreeView_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setModel*(self: gen_qtreeview_types.QTreeView, model: gen_qabstractitemmodel_types.QAbstractItemModel): void =
  fcQTreeView_setModel(self.h, model.h)

proc setRootIndex*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_setRootIndex(self.h, index.h)

proc setSelectionModel*(self: gen_qtreeview_types.QTreeView, selectionModel: gen_qitemselectionmodel_types.QItemSelectionModel): void =
  fcQTreeView_setSelectionModel(self.h, selectionModel.h)

proc header*(self: gen_qtreeview_types.QTreeView): gen_qheaderview_types.QHeaderView =
  gen_qheaderview_types.QHeaderView(h: fcQTreeView_header(self.h), owned: false)

proc setHeader*(self: gen_qtreeview_types.QTreeView, header: gen_qheaderview_types.QHeaderView): void =
  fcQTreeView_setHeader(self.h, header.h)

proc autoExpandDelay*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_autoExpandDelay(self.h)

proc setAutoExpandDelay*(self: gen_qtreeview_types.QTreeView, delay: cint): void =
  fcQTreeView_setAutoExpandDelay(self.h, delay)

proc indentation*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_indentation(self.h)

proc setIndentation*(self: gen_qtreeview_types.QTreeView, i: cint): void =
  fcQTreeView_setIndentation(self.h, i)

proc resetIndentation*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_resetIndentation(self.h)

proc rootIsDecorated*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_rootIsDecorated(self.h)

proc setRootIsDecorated*(self: gen_qtreeview_types.QTreeView, show: bool): void =
  fcQTreeView_setRootIsDecorated(self.h, show)

proc uniformRowHeights*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_uniformRowHeights(self.h)

proc setUniformRowHeights*(self: gen_qtreeview_types.QTreeView, uniform: bool): void =
  fcQTreeView_setUniformRowHeights(self.h, uniform)

proc itemsExpandable*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_itemsExpandable(self.h)

proc setItemsExpandable*(self: gen_qtreeview_types.QTreeView, enable: bool): void =
  fcQTreeView_setItemsExpandable(self.h, enable)

proc expandsOnDoubleClick*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_expandsOnDoubleClick(self.h)

proc setExpandsOnDoubleClick*(self: gen_qtreeview_types.QTreeView, enable: bool): void =
  fcQTreeView_setExpandsOnDoubleClick(self.h, enable)

proc columnViewportPosition*(self: gen_qtreeview_types.QTreeView, column: cint): cint =
  fcQTreeView_columnViewportPosition(self.h, column)

proc columnWidth*(self: gen_qtreeview_types.QTreeView, column: cint): cint =
  fcQTreeView_columnWidth(self.h, column)

proc setColumnWidth*(self: gen_qtreeview_types.QTreeView, column: cint, width: cint): void =
  fcQTreeView_setColumnWidth(self.h, column, width)

proc columnAt*(self: gen_qtreeview_types.QTreeView, x: cint): cint =
  fcQTreeView_columnAt(self.h, x)

proc isColumnHidden*(self: gen_qtreeview_types.QTreeView, column: cint): bool =
  fcQTreeView_isColumnHidden(self.h, column)

proc setColumnHidden*(self: gen_qtreeview_types.QTreeView, column: cint, hide: bool): void =
  fcQTreeView_setColumnHidden(self.h, column, hide)

proc isHeaderHidden*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_isHeaderHidden(self.h)

proc setHeaderHidden*(self: gen_qtreeview_types.QTreeView, hide: bool): void =
  fcQTreeView_setHeaderHidden(self.h, hide)

proc isRowHidden*(self: gen_qtreeview_types.QTreeView, row: cint, parent: gen_qabstractitemmodel_types.QModelIndex): bool =
  fcQTreeView_isRowHidden(self.h, row, parent.h)

proc setRowHidden*(self: gen_qtreeview_types.QTreeView, row: cint, parent: gen_qabstractitemmodel_types.QModelIndex, hide: bool): void =
  fcQTreeView_setRowHidden(self.h, row, parent.h, hide)

proc isFirstColumnSpanned*(self: gen_qtreeview_types.QTreeView, row: cint, parent: gen_qabstractitemmodel_types.QModelIndex): bool =
  fcQTreeView_isFirstColumnSpanned(self.h, row, parent.h)

proc setFirstColumnSpanned*(self: gen_qtreeview_types.QTreeView, row: cint, parent: gen_qabstractitemmodel_types.QModelIndex, span: bool): void =
  fcQTreeView_setFirstColumnSpanned(self.h, row, parent.h, span)

proc isExpanded*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): bool =
  fcQTreeView_isExpanded(self.h, index.h)

proc setExpanded*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, expand: bool): void =
  fcQTreeView_setExpanded(self.h, index.h, expand)

proc setSortingEnabled*(self: gen_qtreeview_types.QTreeView, enable: bool): void =
  fcQTreeView_setSortingEnabled(self.h, enable)

proc isSortingEnabled*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_isSortingEnabled(self.h)

proc setAnimated*(self: gen_qtreeview_types.QTreeView, enable: bool): void =
  fcQTreeView_setAnimated(self.h, enable)

proc isAnimated*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_isAnimated(self.h)

proc setAllColumnsShowFocus*(self: gen_qtreeview_types.QTreeView, enable: bool): void =
  fcQTreeView_setAllColumnsShowFocus(self.h, enable)

proc allColumnsShowFocus*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_allColumnsShowFocus(self.h)

proc setWordWrap*(self: gen_qtreeview_types.QTreeView, on: bool): void =
  fcQTreeView_setWordWrap(self.h, on)

proc wordWrap*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_wordWrap(self.h)

proc setTreePosition*(self: gen_qtreeview_types.QTreeView, logicalIndex: cint): void =
  fcQTreeView_setTreePosition(self.h, logicalIndex)

proc treePosition*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_treePosition(self.h)

proc keyboardSearch*(self: gen_qtreeview_types.QTreeView, search: openArray[char]): void =
  fcQTreeView_keyboardSearch(self.h, struct_seaqt_string(data: if len(search) > 0: addr search[0] else: nil, len: csize_t(len(search))))

proc visualRect*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQTreeView_visualRect(self.h, index.h), owned: true)

proc itemDecorationRect*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQTreeView_itemDecorationRect(self.h, index.h), owned: true)

proc scrollTo*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, hint: cint): void =
  fcQTreeView_scrollTo(self.h, index.h, cint(hint))

proc indexAt*(self: gen_qtreeview_types.QTreeView, p: gen_qpoint_types.QPoint): gen_qabstractitemmodel_types.QModelIndex =
  gen_qabstractitemmodel_types.QModelIndex(h: fcQTreeView_indexAt(self.h, p.h), owned: true)

proc indexAbove*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qabstractitemmodel_types.QModelIndex =
  gen_qabstractitemmodel_types.QModelIndex(h: fcQTreeView_indexAbove(self.h, index.h), owned: true)

proc indexBelow*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qabstractitemmodel_types.QModelIndex =
  gen_qabstractitemmodel_types.QModelIndex(h: fcQTreeView_indexBelow(self.h, index.h), owned: true)

proc doItemsLayout*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_doItemsLayout(self.h)

proc reset*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_reset(self.h)

proc dataChanged*(self: gen_qtreeview_types.QTreeView, topLeft: gen_qabstractitemmodel_types.QModelIndex, bottomRight: gen_qabstractitemmodel_types.QModelIndex, roles: openArray[cint]): void =
  var roles_CArray = newSeq[cint](len(roles))
  for i in 0..<len(roles):
    roles_CArray[i] = roles[i]

  fcQTreeView_dataChanged(self.h, topLeft.h, bottomRight.h, struct_seaqt_array(len: csize_t(len(roles)), data: if len(roles) == 0: nil else: addr(roles_CArray[0])))

proc selectAll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_selectAll(self.h)

proc expanded*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_expanded(self.h, index.h)

type QTreeViewexpandedSlot* = proc(index: gen_qabstractitemmodel_types.QModelIndex)
proc fcQTreeView_slot_callback_expanded(slot: int, index: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QTreeViewexpandedSlot](cast[pointer](slot))
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)

  nimfunc[](slotval1)

proc fcQTreeView_slot_callback_expanded_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTreeViewexpandedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onExpanded*(self: gen_qtreeview_types.QTreeView, slot: QTreeViewexpandedSlot) =
  var tmp = new QTreeViewexpandedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTreeView_connect_expanded(self.h, cast[int](addr tmp[]), fcQTreeView_slot_callback_expanded, fcQTreeView_slot_callback_expanded_release)

proc collapsed*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_collapsed(self.h, index.h)

type QTreeViewcollapsedSlot* = proc(index: gen_qabstractitemmodel_types.QModelIndex)
proc fcQTreeView_slot_callback_collapsed(slot: int, index: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QTreeViewcollapsedSlot](cast[pointer](slot))
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)

  nimfunc[](slotval1)

proc fcQTreeView_slot_callback_collapsed_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QTreeViewcollapsedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCollapsed*(self: gen_qtreeview_types.QTreeView, slot: QTreeViewcollapsedSlot) =
  var tmp = new QTreeViewcollapsedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQTreeView_connect_collapsed(self.h, cast[int](addr tmp[]), fcQTreeView_slot_callback_collapsed, fcQTreeView_slot_callback_collapsed_release)

proc hideColumn*(self: gen_qtreeview_types.QTreeView, column: cint): void =
  fcQTreeView_hideColumn(self.h, column)

proc showColumn*(self: gen_qtreeview_types.QTreeView, column: cint): void =
  fcQTreeView_showColumn(self.h, column)

proc expand*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_expand(self.h, index.h)

proc collapse*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_collapse(self.h, index.h)

proc resizeColumnToContents*(self: gen_qtreeview_types.QTreeView, column: cint): void =
  fcQTreeView_resizeColumnToContents(self.h, column)

proc sortByColumn*(self: gen_qtreeview_types.QTreeView, column: cint, order: cint): void =
  fcQTreeView_sortByColumn(self.h, column, cint(order))

proc expandAll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_expandAll(self.h)

proc expandRecursively*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_expandRecursivelyIndex(self.h, index.h)

proc collapseAll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_collapseAll(self.h)

proc expandToDepth*(self: gen_qtreeview_types.QTreeView, depth: cint): void =
  fcQTreeView_expandToDepth(self.h, depth)

proc tr*(_: type gen_qtreeview_types.QTreeView, s: cstring, c: cstring): string =
  let v_ms = fcQTreeView_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qtreeview_types.QTreeView, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQTreeView_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc expandRecursively*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, depth: cint): void =
  fcQTreeView_expandRecursivelyIndexDepth(self.h, index.h, depth)

type QTreeViewmetaObjectProc* = proc(self: QTreeView): gen_qobjectdefs_types.QMetaObject {.raises: [], gcsafe.}
type QTreeViewmetacastProc* = proc(self: QTreeView, param1: cstring): pointer {.raises: [], gcsafe.}
type QTreeViewmetacallProc* = proc(self: QTreeView, param1: cint, param2: cint, param3: pointer): cint {.raises: [], gcsafe.}
type QTreeViewsetModelProc* = proc(self: QTreeView, model: gen_qabstractitemmodel_types.QAbstractItemModel): void {.raises: [], gcsafe.}
type QTreeViewsetRootIndexProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void {.raises: [], gcsafe.}
type QTreeViewsetSelectionModelProc* = proc(self: QTreeView, selectionModel: gen_qitemselectionmodel_types.QItemSelectionModel): void {.raises: [], gcsafe.}
type QTreeViewkeyboardSearchProc* = proc(self: QTreeView, search: openArray[char]): void {.raises: [], gcsafe.}
type QTreeViewvisualRectProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qrect_types.QRect {.raises: [], gcsafe.}
type QTreeViewscrollToProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, hint: cint): void {.raises: [], gcsafe.}
type QTreeViewindexAtProc* = proc(self: QTreeView, p: gen_qpoint_types.QPoint): gen_qabstractitemmodel_types.QModelIndex {.raises: [], gcsafe.}
type QTreeViewdoItemsLayoutProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewresetProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewdataChangedProc* = proc(self: QTreeView, topLeft: gen_qabstractitemmodel_types.QModelIndex, bottomRight: gen_qabstractitemmodel_types.QModelIndex, roles: openArray[cint]): void {.raises: [], gcsafe.}
type QTreeViewselectAllProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewverticalScrollbarValueChangedProc* = proc(self: QTreeView, value: cint): void {.raises: [], gcsafe.}
type QTreeViewscrollContentsByProc* = proc(self: QTreeView, dx: cint, dy: cint): void {.raises: [], gcsafe.}
type QTreeViewrowsInsertedProc* = proc(self: QTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void {.raises: [], gcsafe.}
type QTreeViewrowsAboutToBeRemovedProc* = proc(self: QTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void {.raises: [], gcsafe.}
type QTreeViewmoveCursorProc* = proc(self: QTreeView, cursorAction: cint, modifiers: cint): gen_qabstractitemmodel_types.QModelIndex {.raises: [], gcsafe.}
type QTreeViewhorizontalOffsetProc* = proc(self: QTreeView): cint {.raises: [], gcsafe.}
type QTreeViewverticalOffsetProc* = proc(self: QTreeView): cint {.raises: [], gcsafe.}
type QTreeViewsetSelectionProc* = proc(self: QTreeView, rect: gen_qrect_types.QRect, command: cint): void {.raises: [], gcsafe.}
type QTreeViewvisualRegionForSelectionProc* = proc(self: QTreeView, selection: gen_qitemselectionmodel_types.QItemSelection): gen_qregion_types.QRegion {.raises: [], gcsafe.}
type QTreeViewselectedIndexesProc* = proc(self: QTreeView): seq[gen_qabstractitemmodel_types.QModelIndex] {.raises: [], gcsafe.}
type QTreeViewchangeEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTreeViewtimerEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QTimerEvent): void {.raises: [], gcsafe.}
type QTreeViewpaintEventProc* = proc(self: QTreeView, event: gen_qevent_types.QPaintEvent): void {.raises: [], gcsafe.}
type QTreeViewdrawRowProc* = proc(self: QTreeView, painter: gen_qpainter_types.QPainter, options: gen_qstyleoption_types.QStyleOptionViewItem, index: gen_qabstractitemmodel_types.QModelIndex): void {.raises: [], gcsafe.}
type QTreeViewdrawBranchesProc* = proc(self: QTreeView, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRect, index: gen_qabstractitemmodel_types.QModelIndex): void {.raises: [], gcsafe.}
type QTreeViewmousePressEventProc* = proc(self: QTreeView, event: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTreeViewmouseReleaseEventProc* = proc(self: QTreeView, event: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTreeViewmouseDoubleClickEventProc* = proc(self: QTreeView, event: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTreeViewmouseMoveEventProc* = proc(self: QTreeView, event: gen_qevent_types.QMouseEvent): void {.raises: [], gcsafe.}
type QTreeViewkeyPressEventProc* = proc(self: QTreeView, event: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QTreeViewdragMoveEventProc* = proc(self: QTreeView, event: gen_qevent_types.QDragMoveEvent): void {.raises: [], gcsafe.}
type QTreeViewviewportEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTreeViewupdateGeometriesProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewviewportSizeHintProc* = proc(self: QTreeView): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTreeViewsizeHintForColumnProc* = proc(self: QTreeView, column: cint): cint {.raises: [], gcsafe.}
type QTreeViewhorizontalScrollbarActionProc* = proc(self: QTreeView, action: cint): void {.raises: [], gcsafe.}
type QTreeViewisIndexHiddenProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): bool {.raises: [], gcsafe.}
type QTreeViewselectionChangedProc* = proc(self: QTreeView, selected: gen_qitemselectionmodel_types.QItemSelection, deselected: gen_qitemselectionmodel_types.QItemSelection): void {.raises: [], gcsafe.}
type QTreeViewcurrentChangedProc* = proc(self: QTreeView, current: gen_qabstractitemmodel_types.QModelIndex, previous: gen_qabstractitemmodel_types.QModelIndex): void {.raises: [], gcsafe.}
type QTreeViewsizeHintForRowProc* = proc(self: QTreeView, row: cint): cint {.raises: [], gcsafe.}
type QTreeViewitemDelegateForIndexProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qabstractitemdelegate_types.QAbstractItemDelegate {.raises: [], gcsafe.}
type QTreeViewinputMethodQueryProc* = proc(self: QTreeView, query: cint): gen_qvariant_types.QVariant {.raises: [], gcsafe.}
type QTreeViewupdateEditorDataProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewupdateEditorGeometriesProc* = proc(self: QTreeView): void {.raises: [], gcsafe.}
type QTreeViewverticalScrollbarActionProc* = proc(self: QTreeView, action: cint): void {.raises: [], gcsafe.}
type QTreeViewhorizontalScrollbarValueChangedProc* = proc(self: QTreeView, value: cint): void {.raises: [], gcsafe.}
type QTreeViewcloseEditorProc* = proc(self: QTreeView, editor: gen_qwidget_types.QWidget, hint: cint): void {.raises: [], gcsafe.}
type QTreeViewcommitDataProc* = proc(self: QTreeView, editor: gen_qwidget_types.QWidget): void {.raises: [], gcsafe.}
type QTreeVieweditorDestroyedProc* = proc(self: QTreeView, editor: gen_qobject_types.QObject): void {.raises: [], gcsafe.}
type QTreeVieweditIndexTriggerEventProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, trigger: cint, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTreeViewselectionCommandProc* = proc(self: QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, event: gen_qcoreevent_types.QEvent): cint {.raises: [], gcsafe.}
type QTreeViewstartDragProc* = proc(self: QTreeView, supportedActions: cint): void {.raises: [], gcsafe.}
type QTreeViewinitViewItemOptionProc* = proc(self: QTreeView, option: gen_qstyleoption_types.QStyleOptionViewItem): void {.raises: [], gcsafe.}
type QTreeViewfocusNextPrevChildProc* = proc(self: QTreeView, next: bool): bool {.raises: [], gcsafe.}
type QTreeVieweventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTreeViewdragEnterEventProc* = proc(self: QTreeView, event: gen_qevent_types.QDragEnterEvent): void {.raises: [], gcsafe.}
type QTreeViewdragLeaveEventProc* = proc(self: QTreeView, event: gen_qevent_types.QDragLeaveEvent): void {.raises: [], gcsafe.}
type QTreeViewdropEventProc* = proc(self: QTreeView, event: gen_qevent_types.QDropEvent): void {.raises: [], gcsafe.}
type QTreeViewfocusInEventProc* = proc(self: QTreeView, event: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QTreeViewfocusOutEventProc* = proc(self: QTreeView, event: gen_qevent_types.QFocusEvent): void {.raises: [], gcsafe.}
type QTreeViewresizeEventProc* = proc(self: QTreeView, event: gen_qevent_types.QResizeEvent): void {.raises: [], gcsafe.}
type QTreeViewinputMethodEventProc* = proc(self: QTreeView, event: gen_qevent_types.QInputMethodEvent): void {.raises: [], gcsafe.}
type QTreeVieweventFilterProc* = proc(self: QTreeView, objectVal: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.raises: [], gcsafe.}
type QTreeViewminimumSizeHintProc* = proc(self: QTreeView): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTreeViewsizeHintProc* = proc(self: QTreeView): gen_qsize_types.QSize {.raises: [], gcsafe.}
type QTreeViewsetupViewportProc* = proc(self: QTreeView, viewport: gen_qwidget_types.QWidget): void {.raises: [], gcsafe.}
type QTreeViewwheelEventProc* = proc(self: QTreeView, param1: gen_qevent_types.QWheelEvent): void {.raises: [], gcsafe.}
type QTreeViewcontextMenuEventProc* = proc(self: QTreeView, param1: gen_qevent_types.QContextMenuEvent): void {.raises: [], gcsafe.}
type QTreeViewinitStyleOptionProc* = proc(self: QTreeView, option: gen_qstyleoption_types.QStyleOptionFrame): void {.raises: [], gcsafe.}
type QTreeViewdevTypeProc* = proc(self: QTreeView): cint {.raises: [], gcsafe.}
type QTreeViewsetVisibleProc* = proc(self: QTreeView, visible: bool): void {.raises: [], gcsafe.}
type QTreeViewheightForWidthProc* = proc(self: QTreeView, param1: cint): cint {.raises: [], gcsafe.}
type QTreeViewhasHeightForWidthProc* = proc(self: QTreeView): bool {.raises: [], gcsafe.}
type QTreeViewpaintEngineProc* = proc(self: QTreeView): gen_qpaintengine_types.QPaintEngine {.raises: [], gcsafe.}
type QTreeViewkeyReleaseEventProc* = proc(self: QTreeView, event: gen_qevent_types.QKeyEvent): void {.raises: [], gcsafe.}
type QTreeViewenterEventProc* = proc(self: QTreeView, event: gen_qevent_types.QEnterEvent): void {.raises: [], gcsafe.}
type QTreeViewleaveEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTreeViewmoveEventProc* = proc(self: QTreeView, event: gen_qevent_types.QMoveEvent): void {.raises: [], gcsafe.}
type QTreeViewcloseEventProc* = proc(self: QTreeView, event: gen_qevent_types.QCloseEvent): void {.raises: [], gcsafe.}
type QTreeViewtabletEventProc* = proc(self: QTreeView, event: gen_qevent_types.QTabletEvent): void {.raises: [], gcsafe.}
type QTreeViewactionEventProc* = proc(self: QTreeView, event: gen_qevent_types.QActionEvent): void {.raises: [], gcsafe.}
type QTreeViewshowEventProc* = proc(self: QTreeView, event: gen_qevent_types.QShowEvent): void {.raises: [], gcsafe.}
type QTreeViewhideEventProc* = proc(self: QTreeView, event: gen_qevent_types.QHideEvent): void {.raises: [], gcsafe.}
type QTreeViewnativeEventProc* = proc(self: QTreeView, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool {.raises: [], gcsafe.}
type QTreeViewmetricProc* = proc(self: QTreeView, param1: cint): cint {.raises: [], gcsafe.}
type QTreeViewinitPainterProc* = proc(self: QTreeView, painter: gen_qpainter_types.QPainter): void {.raises: [], gcsafe.}
type QTreeViewredirectedProc* = proc(self: QTreeView, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice {.raises: [], gcsafe.}
type QTreeViewsharedPainterProc* = proc(self: QTreeView): gen_qpainter_types.QPainter {.raises: [], gcsafe.}
type QTreeViewchildEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QChildEvent): void {.raises: [], gcsafe.}
type QTreeViewcustomEventProc* = proc(self: QTreeView, event: gen_qcoreevent_types.QEvent): void {.raises: [], gcsafe.}
type QTreeViewconnectNotifyProc* = proc(self: QTreeView, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}
type QTreeViewdisconnectNotifyProc* = proc(self: QTreeView, signal: gen_qmetaobject_types.QMetaMethod): void {.raises: [], gcsafe.}

type QTreeViewVTable* {.inheritable, pure.} = object
  vtbl: cQTreeViewVTable
  metaObject*: QTreeViewmetaObjectProc
  metacast*: QTreeViewmetacastProc
  metacall*: QTreeViewmetacallProc
  setModel*: QTreeViewsetModelProc
  setRootIndex*: QTreeViewsetRootIndexProc
  setSelectionModel*: QTreeViewsetSelectionModelProc
  keyboardSearch*: QTreeViewkeyboardSearchProc
  visualRect*: QTreeViewvisualRectProc
  scrollTo*: QTreeViewscrollToProc
  indexAt*: QTreeViewindexAtProc
  doItemsLayout*: QTreeViewdoItemsLayoutProc
  reset*: QTreeViewresetProc
  dataChanged*: QTreeViewdataChangedProc
  selectAll*: QTreeViewselectAllProc
  verticalScrollbarValueChanged*: QTreeViewverticalScrollbarValueChangedProc
  scrollContentsBy*: QTreeViewscrollContentsByProc
  rowsInserted*: QTreeViewrowsInsertedProc
  rowsAboutToBeRemoved*: QTreeViewrowsAboutToBeRemovedProc
  moveCursor*: QTreeViewmoveCursorProc
  horizontalOffset*: QTreeViewhorizontalOffsetProc
  verticalOffset*: QTreeViewverticalOffsetProc
  setSelection*: QTreeViewsetSelectionProc
  visualRegionForSelection*: QTreeViewvisualRegionForSelectionProc
  selectedIndexes*: QTreeViewselectedIndexesProc
  changeEvent*: QTreeViewchangeEventProc
  timerEvent*: QTreeViewtimerEventProc
  paintEvent*: QTreeViewpaintEventProc
  drawRow*: QTreeViewdrawRowProc
  drawBranches*: QTreeViewdrawBranchesProc
  mousePressEvent*: QTreeViewmousePressEventProc
  mouseReleaseEvent*: QTreeViewmouseReleaseEventProc
  mouseDoubleClickEvent*: QTreeViewmouseDoubleClickEventProc
  mouseMoveEvent*: QTreeViewmouseMoveEventProc
  keyPressEvent*: QTreeViewkeyPressEventProc
  dragMoveEvent*: QTreeViewdragMoveEventProc
  viewportEvent*: QTreeViewviewportEventProc
  updateGeometries*: QTreeViewupdateGeometriesProc
  viewportSizeHint*: QTreeViewviewportSizeHintProc
  sizeHintForColumn*: QTreeViewsizeHintForColumnProc
  horizontalScrollbarAction*: QTreeViewhorizontalScrollbarActionProc
  isIndexHidden*: QTreeViewisIndexHiddenProc
  selectionChanged*: QTreeViewselectionChangedProc
  currentChanged*: QTreeViewcurrentChangedProc
  sizeHintForRow*: QTreeViewsizeHintForRowProc
  itemDelegateForIndex*: QTreeViewitemDelegateForIndexProc
  inputMethodQuery*: QTreeViewinputMethodQueryProc
  updateEditorData*: QTreeViewupdateEditorDataProc
  updateEditorGeometries*: QTreeViewupdateEditorGeometriesProc
  verticalScrollbarAction*: QTreeViewverticalScrollbarActionProc
  horizontalScrollbarValueChanged*: QTreeViewhorizontalScrollbarValueChangedProc
  closeEditor*: QTreeViewcloseEditorProc
  commitData*: QTreeViewcommitDataProc
  editorDestroyed*: QTreeVieweditorDestroyedProc
  editIndexTriggerEvent*: QTreeVieweditIndexTriggerEventProc
  selectionCommand*: QTreeViewselectionCommandProc
  startDrag*: QTreeViewstartDragProc
  initViewItemOption*: QTreeViewinitViewItemOptionProc
  focusNextPrevChild*: QTreeViewfocusNextPrevChildProc
  event*: QTreeVieweventProc
  dragEnterEvent*: QTreeViewdragEnterEventProc
  dragLeaveEvent*: QTreeViewdragLeaveEventProc
  dropEvent*: QTreeViewdropEventProc
  focusInEvent*: QTreeViewfocusInEventProc
  focusOutEvent*: QTreeViewfocusOutEventProc
  resizeEvent*: QTreeViewresizeEventProc
  inputMethodEvent*: QTreeViewinputMethodEventProc
  eventFilter*: QTreeVieweventFilterProc
  minimumSizeHint*: QTreeViewminimumSizeHintProc
  sizeHint*: QTreeViewsizeHintProc
  setupViewport*: QTreeViewsetupViewportProc
  wheelEvent*: QTreeViewwheelEventProc
  contextMenuEvent*: QTreeViewcontextMenuEventProc
  initStyleOption*: QTreeViewinitStyleOptionProc
  devType*: QTreeViewdevTypeProc
  setVisible*: QTreeViewsetVisibleProc
  heightForWidth*: QTreeViewheightForWidthProc
  hasHeightForWidth*: QTreeViewhasHeightForWidthProc
  paintEngine*: QTreeViewpaintEngineProc
  keyReleaseEvent*: QTreeViewkeyReleaseEventProc
  enterEvent*: QTreeViewenterEventProc
  leaveEvent*: QTreeViewleaveEventProc
  moveEvent*: QTreeViewmoveEventProc
  closeEvent*: QTreeViewcloseEventProc
  tabletEvent*: QTreeViewtabletEventProc
  actionEvent*: QTreeViewactionEventProc
  showEvent*: QTreeViewshowEventProc
  hideEvent*: QTreeViewhideEventProc
  nativeEvent*: QTreeViewnativeEventProc
  metric*: QTreeViewmetricProc
  initPainter*: QTreeViewinitPainterProc
  redirected*: QTreeViewredirectedProc
  sharedPainter*: QTreeViewsharedPainterProc
  childEvent*: QTreeViewchildEventProc
  customEvent*: QTreeViewcustomEventProc
  connectNotify*: QTreeViewconnectNotifyProc
  disconnectNotify*: QTreeViewdisconnectNotifyProc

proc QTreeViewmetaObject*(self: gen_qtreeview_types.QTreeView): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTreeView_virtualbase_metaObject(self.h), owned: false)

proc QTreeViewmetacast*(self: gen_qtreeview_types.QTreeView, param1: cstring): pointer =
  fcQTreeView_virtualbase_metacast(self.h, param1)

proc QTreeViewmetacall*(self: gen_qtreeview_types.QTreeView, param1: cint, param2: cint, param3: pointer): cint =
  fcQTreeView_virtualbase_metacall(self.h, cint(param1), param2, param3)

proc QTreeViewsetModel*(self: gen_qtreeview_types.QTreeView, model: gen_qabstractitemmodel_types.QAbstractItemModel): void =
  fcQTreeView_virtualbase_setModel(self.h, model.h)

proc QTreeViewsetRootIndex*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_virtualbase_setRootIndex(self.h, index.h)

proc QTreeViewsetSelectionModel*(self: gen_qtreeview_types.QTreeView, selectionModel: gen_qitemselectionmodel_types.QItemSelectionModel): void =
  fcQTreeView_virtualbase_setSelectionModel(self.h, selectionModel.h)

proc QTreeViewkeyboardSearch*(self: gen_qtreeview_types.QTreeView, search: openArray[char]): void =
  fcQTreeView_virtualbase_keyboardSearch(self.h, struct_seaqt_string(data: if len(search) > 0: addr search[0] else: nil, len: csize_t(len(search))))

proc QTreeViewvisualRect*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQTreeView_virtualbase_visualRect(self.h, index.h), owned: true)

proc QTreeViewscrollTo*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, hint: cint): void =
  fcQTreeView_virtualbase_scrollTo(self.h, index.h, cint(hint))

proc QTreeViewindexAt*(self: gen_qtreeview_types.QTreeView, p: gen_qpoint_types.QPoint): gen_qabstractitemmodel_types.QModelIndex =
  gen_qabstractitemmodel_types.QModelIndex(h: fcQTreeView_virtualbase_indexAt(self.h, p.h), owned: true)

proc QTreeViewdoItemsLayout*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_doItemsLayout(self.h)

proc QTreeViewreset*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_reset(self.h)

proc QTreeViewdataChanged*(self: gen_qtreeview_types.QTreeView, topLeft: gen_qabstractitemmodel_types.QModelIndex, bottomRight: gen_qabstractitemmodel_types.QModelIndex, roles: openArray[cint]): void =
  var roles_CArray = newSeq[cint](len(roles))
  for i in 0..<len(roles):
    roles_CArray[i] = roles[i]

  fcQTreeView_virtualbase_dataChanged(self.h, topLeft.h, bottomRight.h, struct_seaqt_array(len: csize_t(len(roles)), data: if len(roles) == 0: nil else: addr(roles_CArray[0])))

proc QTreeViewselectAll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_selectAll(self.h)

proc QTreeViewverticalScrollbarValueChanged*(self: gen_qtreeview_types.QTreeView, value: cint): void =
  fcQTreeView_virtualbase_verticalScrollbarValueChanged(self.h, value)

proc QTreeViewscrollContentsBy*(self: gen_qtreeview_types.QTreeView, dx: cint, dy: cint): void =
  fcQTreeView_virtualbase_scrollContentsBy(self.h, dx, dy)

proc QTreeViewrowsInserted*(self: gen_qtreeview_types.QTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void =
  fcQTreeView_virtualbase_rowsInserted(self.h, parent.h, start, endVal)

proc QTreeViewrowsAboutToBeRemoved*(self: gen_qtreeview_types.QTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void =
  fcQTreeView_virtualbase_rowsAboutToBeRemoved(self.h, parent.h, start, endVal)

proc QTreeViewmoveCursor*(self: gen_qtreeview_types.QTreeView, cursorAction: cint, modifiers: cint): gen_qabstractitemmodel_types.QModelIndex =
  gen_qabstractitemmodel_types.QModelIndex(h: fcQTreeView_virtualbase_moveCursor(self.h, cint(cursorAction), cint(modifiers)), owned: true)

proc QTreeViewhorizontalOffset*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_virtualbase_horizontalOffset(self.h)

proc QTreeViewverticalOffset*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_virtualbase_verticalOffset(self.h)

proc QTreeViewsetSelection*(self: gen_qtreeview_types.QTreeView, rect: gen_qrect_types.QRect, command: cint): void =
  fcQTreeView_virtualbase_setSelection(self.h, rect.h, cint(command))

proc QTreeViewvisualRegionForSelection*(self: gen_qtreeview_types.QTreeView, selection: gen_qitemselectionmodel_types.QItemSelection): gen_qregion_types.QRegion =
  gen_qregion_types.QRegion(h: fcQTreeView_virtualbase_visualRegionForSelection(self.h, selection.h), owned: true)

proc QTreeViewselectedIndexes*(self: gen_qtreeview_types.QTreeView): seq[gen_qabstractitemmodel_types.QModelIndex] =
  var v_ma = fcQTreeView_virtualbase_selectedIndexes(self.h)
  var vx_ret = newSeq[gen_qabstractitemmodel_types.QModelIndex](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qabstractitemmodel_types.QModelIndex(h: v_outCast[i], owned: true)
  c_free(v_ma.data)
  vx_ret

proc QTreeViewchangeEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QEvent): void =
  fcQTreeView_virtualbase_changeEvent(self.h, event.h)

proc QTreeViewtimerEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QTimerEvent): void =
  fcQTreeView_virtualbase_timerEvent(self.h, event.h)

proc QTreeViewpaintEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QPaintEvent): void =
  fcQTreeView_virtualbase_paintEvent(self.h, event.h)

proc QTreeViewdrawRow*(self: gen_qtreeview_types.QTreeView, painter: gen_qpainter_types.QPainter, options: gen_qstyleoption_types.QStyleOptionViewItem, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_virtualbase_drawRow(self.h, painter.h, options.h, index.h)

proc QTreeViewdrawBranches*(self: gen_qtreeview_types.QTreeView, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRect, index: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_virtualbase_drawBranches(self.h, painter.h, rect.h, index.h)

proc QTreeViewmousePressEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QMouseEvent): void =
  fcQTreeView_virtualbase_mousePressEvent(self.h, event.h)

proc QTreeViewmouseReleaseEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QMouseEvent): void =
  fcQTreeView_virtualbase_mouseReleaseEvent(self.h, event.h)

proc QTreeViewmouseDoubleClickEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QMouseEvent): void =
  fcQTreeView_virtualbase_mouseDoubleClickEvent(self.h, event.h)

proc QTreeViewmouseMoveEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QMouseEvent): void =
  fcQTreeView_virtualbase_mouseMoveEvent(self.h, event.h)

proc QTreeViewkeyPressEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QKeyEvent): void =
  fcQTreeView_virtualbase_keyPressEvent(self.h, event.h)

proc QTreeViewdragMoveEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QDragMoveEvent): void =
  fcQTreeView_virtualbase_dragMoveEvent(self.h, event.h)

proc QTreeViewviewportEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QEvent): bool =
  fcQTreeView_virtualbase_viewportEvent(self.h, event.h)

proc QTreeViewupdateGeometries*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_updateGeometries(self.h)

proc QTreeViewviewportSizeHint*(self: gen_qtreeview_types.QTreeView): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTreeView_virtualbase_viewportSizeHint(self.h), owned: true)

proc QTreeViewsizeHintForColumn*(self: gen_qtreeview_types.QTreeView, column: cint): cint =
  fcQTreeView_virtualbase_sizeHintForColumn(self.h, column)

proc QTreeViewhorizontalScrollbarAction*(self: gen_qtreeview_types.QTreeView, action: cint): void =
  fcQTreeView_virtualbase_horizontalScrollbarAction(self.h, action)

proc QTreeViewisIndexHidden*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): bool =
  fcQTreeView_virtualbase_isIndexHidden(self.h, index.h)

proc QTreeViewselectionChanged*(self: gen_qtreeview_types.QTreeView, selected: gen_qitemselectionmodel_types.QItemSelection, deselected: gen_qitemselectionmodel_types.QItemSelection): void =
  fcQTreeView_virtualbase_selectionChanged(self.h, selected.h, deselected.h)

proc QTreeViewcurrentChanged*(self: gen_qtreeview_types.QTreeView, current: gen_qabstractitemmodel_types.QModelIndex, previous: gen_qabstractitemmodel_types.QModelIndex): void =
  fcQTreeView_virtualbase_currentChanged(self.h, current.h, previous.h)

proc QTreeViewsizeHintForRow*(self: gen_qtreeview_types.QTreeView, row: cint): cint =
  fcQTreeView_virtualbase_sizeHintForRow(self.h, row)

proc QTreeViewitemDelegateForIndex*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qabstractitemdelegate_types.QAbstractItemDelegate =
  gen_qabstractitemdelegate_types.QAbstractItemDelegate(h: fcQTreeView_virtualbase_itemDelegateForIndex(self.h, index.h), owned: false)

proc QTreeViewinputMethodQuery*(self: gen_qtreeview_types.QTreeView, query: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQTreeView_virtualbase_inputMethodQuery(self.h, cint(query)), owned: true)

proc QTreeViewupdateEditorData*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_updateEditorData(self.h)

proc QTreeViewupdateEditorGeometries*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_virtualbase_updateEditorGeometries(self.h)

proc QTreeViewverticalScrollbarAction*(self: gen_qtreeview_types.QTreeView, action: cint): void =
  fcQTreeView_virtualbase_verticalScrollbarAction(self.h, action)

proc QTreeViewhorizontalScrollbarValueChanged*(self: gen_qtreeview_types.QTreeView, value: cint): void =
  fcQTreeView_virtualbase_horizontalScrollbarValueChanged(self.h, value)

proc QTreeViewcloseEditor*(self: gen_qtreeview_types.QTreeView, editor: gen_qwidget_types.QWidget, hint: cint): void =
  fcQTreeView_virtualbase_closeEditor(self.h, editor.h, cint(hint))

proc QTreeViewcommitData*(self: gen_qtreeview_types.QTreeView, editor: gen_qwidget_types.QWidget): void =
  fcQTreeView_virtualbase_commitData(self.h, editor.h)

proc QTreeVieweditorDestroyed*(self: gen_qtreeview_types.QTreeView, editor: gen_qobject_types.QObject): void =
  fcQTreeView_virtualbase_editorDestroyed(self.h, editor.h)

proc QTreeViewedit*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, trigger: cint, event: gen_qcoreevent_types.QEvent): bool =
  fcQTreeView_virtualbase_editIndexTriggerEvent(self.h, index.h, cint(trigger), event.h)

proc QTreeViewselectionCommand*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex, event: gen_qcoreevent_types.QEvent): cint =
  cint(fcQTreeView_virtualbase_selectionCommand(self.h, index.h, event.h))

proc QTreeViewstartDrag*(self: gen_qtreeview_types.QTreeView, supportedActions: cint): void =
  fcQTreeView_virtualbase_startDrag(self.h, cint(supportedActions))

proc QTreeViewinitViewItemOption*(self: gen_qtreeview_types.QTreeView, option: gen_qstyleoption_types.QStyleOptionViewItem): void =
  fcQTreeView_virtualbase_initViewItemOption(self.h, option.h)

proc QTreeViewfocusNextPrevChild*(self: gen_qtreeview_types.QTreeView, next: bool): bool =
  fcQTreeView_virtualbase_focusNextPrevChild(self.h, next)

proc QTreeViewevent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QEvent): bool =
  fcQTreeView_virtualbase_event(self.h, event.h)

proc QTreeViewdragEnterEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QDragEnterEvent): void =
  fcQTreeView_virtualbase_dragEnterEvent(self.h, event.h)

proc QTreeViewdragLeaveEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QDragLeaveEvent): void =
  fcQTreeView_virtualbase_dragLeaveEvent(self.h, event.h)

proc QTreeViewdropEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QDropEvent): void =
  fcQTreeView_virtualbase_dropEvent(self.h, event.h)

proc QTreeViewfocusInEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QFocusEvent): void =
  fcQTreeView_virtualbase_focusInEvent(self.h, event.h)

proc QTreeViewfocusOutEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QFocusEvent): void =
  fcQTreeView_virtualbase_focusOutEvent(self.h, event.h)

proc QTreeViewresizeEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QResizeEvent): void =
  fcQTreeView_virtualbase_resizeEvent(self.h, event.h)

proc QTreeViewinputMethodEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QInputMethodEvent): void =
  fcQTreeView_virtualbase_inputMethodEvent(self.h, event.h)

proc QTreeVieweventFilter*(self: gen_qtreeview_types.QTreeView, objectVal: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool =
  fcQTreeView_virtualbase_eventFilter(self.h, objectVal.h, event.h)

proc QTreeViewminimumSizeHint*(self: gen_qtreeview_types.QTreeView): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTreeView_virtualbase_minimumSizeHint(self.h), owned: true)

proc QTreeViewsizeHint*(self: gen_qtreeview_types.QTreeView): gen_qsize_types.QSize =
  gen_qsize_types.QSize(h: fcQTreeView_virtualbase_sizeHint(self.h), owned: true)

proc QTreeViewsetupViewport*(self: gen_qtreeview_types.QTreeView, viewport: gen_qwidget_types.QWidget): void =
  fcQTreeView_virtualbase_setupViewport(self.h, viewport.h)

proc QTreeViewwheelEvent*(self: gen_qtreeview_types.QTreeView, param1: gen_qevent_types.QWheelEvent): void =
  fcQTreeView_virtualbase_wheelEvent(self.h, param1.h)

proc QTreeViewcontextMenuEvent*(self: gen_qtreeview_types.QTreeView, param1: gen_qevent_types.QContextMenuEvent): void =
  fcQTreeView_virtualbase_contextMenuEvent(self.h, param1.h)

proc QTreeViewinitStyleOption*(self: gen_qtreeview_types.QTreeView, option: gen_qstyleoption_types.QStyleOptionFrame): void =
  fcQTreeView_virtualbase_initStyleOption(self.h, option.h)

proc QTreeViewdevType*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_virtualbase_devType(self.h)

proc QTreeViewsetVisible*(self: gen_qtreeview_types.QTreeView, visible: bool): void =
  fcQTreeView_virtualbase_setVisible(self.h, visible)

proc QTreeViewheightForWidth*(self: gen_qtreeview_types.QTreeView, param1: cint): cint =
  fcQTreeView_virtualbase_heightForWidth(self.h, param1)

proc QTreeViewhasHeightForWidth*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_virtualbase_hasHeightForWidth(self.h)

proc QTreeViewpaintEngine*(self: gen_qtreeview_types.QTreeView): gen_qpaintengine_types.QPaintEngine =
  gen_qpaintengine_types.QPaintEngine(h: fcQTreeView_virtualbase_paintEngine(self.h), owned: false)

proc QTreeViewkeyReleaseEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QKeyEvent): void =
  fcQTreeView_virtualbase_keyReleaseEvent(self.h, event.h)

proc QTreeViewenterEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QEnterEvent): void =
  fcQTreeView_virtualbase_enterEvent(self.h, event.h)

proc QTreeViewleaveEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QEvent): void =
  fcQTreeView_virtualbase_leaveEvent(self.h, event.h)

proc QTreeViewmoveEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QMoveEvent): void =
  fcQTreeView_virtualbase_moveEvent(self.h, event.h)

proc QTreeViewcloseEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QCloseEvent): void =
  fcQTreeView_virtualbase_closeEvent(self.h, event.h)

proc QTreeViewtabletEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QTabletEvent): void =
  fcQTreeView_virtualbase_tabletEvent(self.h, event.h)

proc QTreeViewactionEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QActionEvent): void =
  fcQTreeView_virtualbase_actionEvent(self.h, event.h)

proc QTreeViewshowEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QShowEvent): void =
  fcQTreeView_virtualbase_showEvent(self.h, event.h)

proc QTreeViewhideEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qevent_types.QHideEvent): void =
  fcQTreeView_virtualbase_hideEvent(self.h, event.h)

proc QTreeViewnativeEvent*(self: gen_qtreeview_types.QTreeView, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool =
  fcQTreeView_virtualbase_nativeEvent(self.h, struct_seaqt_string(data: if len(eventType) > 0: addr eventType[0] else: nil, len: csize_t(len(eventType))), message, resultVal)

proc QTreeViewmetric*(self: gen_qtreeview_types.QTreeView, param1: cint): cint =
  fcQTreeView_virtualbase_metric(self.h, cint(param1))

proc QTreeViewinitPainter*(self: gen_qtreeview_types.QTreeView, painter: gen_qpainter_types.QPainter): void =
  fcQTreeView_virtualbase_initPainter(self.h, painter.h)

proc QTreeViewredirected*(self: gen_qtreeview_types.QTreeView, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice =
  gen_qpaintdevice_types.QPaintDevice(h: fcQTreeView_virtualbase_redirected(self.h, offset.h), owned: false)

proc QTreeViewsharedPainter*(self: gen_qtreeview_types.QTreeView): gen_qpainter_types.QPainter =
  gen_qpainter_types.QPainter(h: fcQTreeView_virtualbase_sharedPainter(self.h), owned: false)

proc QTreeViewchildEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QChildEvent): void =
  fcQTreeView_virtualbase_childEvent(self.h, event.h)

proc QTreeViewcustomEvent*(self: gen_qtreeview_types.QTreeView, event: gen_qcoreevent_types.QEvent): void =
  fcQTreeView_virtualbase_customEvent(self.h, event.h)

proc QTreeViewconnectNotify*(self: gen_qtreeview_types.QTreeView, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQTreeView_virtualbase_connectNotify(self.h, signal.h)

proc QTreeViewdisconnectNotify*(self: gen_qtreeview_types.QTreeView, signal: gen_qmetaobject_types.QMetaMethod): void =
  fcQTreeView_virtualbase_disconnectNotify(self.h, signal.h)


proc fcQTreeView_vtable_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].metaObject(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = (param1)
  var virtualReturn = vtbl[].metacast(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = vtbl[].metacall(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_vtable_callback_setModel(self: pointer, model: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QAbstractItemModel(h: model, owned: false)
  vtbl[].setModel(self, slotval1)

proc fcQTreeView_vtable_callback_setRootIndex(self: pointer, index: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  vtbl[].setRootIndex(self, slotval1)

proc fcQTreeView_vtable_callback_setSelectionModel(self: pointer, selectionModel: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qitemselectionmodel_types.QItemSelectionModel(h: selectionModel, owned: false)
  vtbl[].setSelectionModel(self, slotval1)

proc fcQTreeView_vtable_callback_keyboardSearch(self: pointer, search: struct_seaqt_string): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let vsearch_ms = search
  let vsearchx_ret = string.fromBytes(vsearch_ms)
  c_free(vsearch_ms.data)
  let slotval1 = vsearchx_ret
  vtbl[].keyboardSearch(self, slotval1)

proc fcQTreeView_vtable_callback_visualRect(self: pointer, index: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = vtbl[].visualRect(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_scrollTo(self: pointer, index: pointer, hint: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = cint(hint)
  vtbl[].scrollTo(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_indexAt(self: pointer, p: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: p, owned: false)
  var virtualReturn = vtbl[].indexAt(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_doItemsLayout(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].doItemsLayout(self)

proc fcQTreeView_vtable_callback_reset(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].reset(self)

proc fcQTreeView_vtable_callback_dataChanged(self: pointer, topLeft: pointer, bottomRight: pointer, roles: struct_seaqt_array): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: topLeft, owned: false)
  let slotval2 = gen_qabstractitemmodel_types.QModelIndex(h: bottomRight, owned: false)
  var vroles_ma = roles
  var vrolesx_ret = newSeq[cint](int(vroles_ma.len))
  let vroles_outCast = cast[ptr UncheckedArray[cint]](vroles_ma.data)
  for i in 0 ..< vroles_ma.len:
    vrolesx_ret[i] = vroles_outCast[i]
  c_free(vroles_ma.data)
  let slotval3 = vrolesx_ret
  vtbl[].dataChanged(self, slotval1, slotval2, slotval3)

proc fcQTreeView_vtable_callback_selectAll(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].selectAll(self)

proc fcQTreeView_vtable_callback_verticalScrollbarValueChanged(self: pointer, value: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = value
  vtbl[].verticalScrollbarValueChanged(self, slotval1)

proc fcQTreeView_vtable_callback_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = dx
  let slotval2 = dy
  vtbl[].scrollContentsBy(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_rowsInserted(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: parent, owned: false)
  let slotval2 = start
  let slotval3 = endVal
  vtbl[].rowsInserted(self, slotval1, slotval2, slotval3)

proc fcQTreeView_vtable_callback_rowsAboutToBeRemoved(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: parent, owned: false)
  let slotval2 = start
  let slotval3 = endVal
  vtbl[].rowsAboutToBeRemoved(self, slotval1, slotval2, slotval3)

proc fcQTreeView_vtable_callback_moveCursor(self: pointer, cursorAction: cint, modifiers: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = cint(cursorAction)
  let slotval2 = cint(modifiers)
  var virtualReturn = vtbl[].moveCursor(self, slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_horizontalOffset(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].horizontalOffset(self)
  virtualReturn

proc fcQTreeView_vtable_callback_verticalOffset(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].verticalOffset(self)
  virtualReturn

proc fcQTreeView_vtable_callback_setSelection(self: pointer, rect: pointer, command: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qrect_types.QRect(h: rect, owned: false)
  let slotval2 = cint(command)
  vtbl[].setSelection(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_visualRegionForSelection(self: pointer, selection: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qitemselectionmodel_types.QItemSelection(h: selection, owned: false)
  var virtualReturn = vtbl[].visualRegionForSelection(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_selectedIndexes(self: pointer): struct_seaqt_array {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].selectedIndexes(self)
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQTreeView_vtable_callback_changeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].changeEvent(self, slotval1)

proc fcQTreeView_vtable_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  vtbl[].timerEvent(self, slotval1)

proc fcQTreeView_vtable_callback_paintEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QPaintEvent(h: event, owned: false)
  vtbl[].paintEvent(self, slotval1)

proc fcQTreeView_vtable_callback_drawRow(self: pointer, painter: pointer, options: pointer, index: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qstyleoption_types.QStyleOptionViewItem(h: options, owned: false)
  let slotval3 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  vtbl[].drawRow(self, slotval1, slotval2, slotval3)

proc fcQTreeView_vtable_callback_drawBranches(self: pointer, painter: pointer, rect: pointer, index: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qrect_types.QRect(h: rect, owned: false)
  let slotval3 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  vtbl[].drawBranches(self, slotval1, slotval2, slotval3)

proc fcQTreeView_vtable_callback_mousePressEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  vtbl[].mousePressEvent(self, slotval1)

proc fcQTreeView_vtable_callback_mouseReleaseEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  vtbl[].mouseReleaseEvent(self, slotval1)

proc fcQTreeView_vtable_callback_mouseDoubleClickEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  vtbl[].mouseDoubleClickEvent(self, slotval1)

proc fcQTreeView_vtable_callback_mouseMoveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  vtbl[].mouseMoveEvent(self, slotval1)

proc fcQTreeView_vtable_callback_keyPressEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: event, owned: false)
  vtbl[].keyPressEvent(self, slotval1)

proc fcQTreeView_vtable_callback_dragMoveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QDragMoveEvent(h: event, owned: false)
  vtbl[].dragMoveEvent(self, slotval1)

proc fcQTreeView_vtable_callback_viewportEvent(self: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].viewportEvent(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_updateGeometries(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].updateGeometries(self)

proc fcQTreeView_vtable_callback_viewportSizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].viewportSizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_sizeHintForColumn(self: pointer, column: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = column
  var virtualReturn = vtbl[].sizeHintForColumn(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_horizontalScrollbarAction(self: pointer, action: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = action
  vtbl[].horizontalScrollbarAction(self, slotval1)

proc fcQTreeView_vtable_callback_isIndexHidden(self: pointer, index: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = vtbl[].isIndexHidden(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_selectionChanged(self: pointer, selected: pointer, deselected: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qitemselectionmodel_types.QItemSelection(h: selected, owned: false)
  let slotval2 = gen_qitemselectionmodel_types.QItemSelection(h: deselected, owned: false)
  vtbl[].selectionChanged(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_currentChanged(self: pointer, current: pointer, previous: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: current, owned: false)
  let slotval2 = gen_qabstractitemmodel_types.QModelIndex(h: previous, owned: false)
  vtbl[].currentChanged(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_sizeHintForRow(self: pointer, row: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = row
  var virtualReturn = vtbl[].sizeHintForRow(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_itemDelegateForIndex(self: pointer, index: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = vtbl[].itemDelegateForIndex(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_inputMethodQuery(self: pointer, query: cint): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = cint(query)
  var virtualReturn = vtbl[].inputMethodQuery(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_updateEditorData(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].updateEditorData(self)

proc fcQTreeView_vtable_callback_updateEditorGeometries(self: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  vtbl[].updateEditorGeometries(self)

proc fcQTreeView_vtable_callback_verticalScrollbarAction(self: pointer, action: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = action
  vtbl[].verticalScrollbarAction(self, slotval1)

proc fcQTreeView_vtable_callback_horizontalScrollbarValueChanged(self: pointer, value: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = value
  vtbl[].horizontalScrollbarValueChanged(self, slotval1)

proc fcQTreeView_vtable_callback_closeEditor(self: pointer, editor: pointer, hint: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qwidget_types.QWidget(h: editor, owned: false)
  let slotval2 = cint(hint)
  vtbl[].closeEditor(self, slotval1, slotval2)

proc fcQTreeView_vtable_callback_commitData(self: pointer, editor: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qwidget_types.QWidget(h: editor, owned: false)
  vtbl[].commitData(self, slotval1)

proc fcQTreeView_vtable_callback_editorDestroyed(self: pointer, editor: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qobject_types.QObject(h: editor, owned: false)
  vtbl[].editorDestroyed(self, slotval1)

proc fcQTreeView_vtable_callback_editIndexTriggerEvent(self: pointer, index: pointer, trigger: cint, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = cint(trigger)
  let slotval3 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].editIndexTriggerEvent(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_vtable_callback_selectionCommand(self: pointer, index: pointer, event: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].selectionCommand(self, slotval1, slotval2)
  cint(virtualReturn)

proc fcQTreeView_vtable_callback_startDrag(self: pointer, supportedActions: cint): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = cint(supportedActions)
  vtbl[].startDrag(self, slotval1)

proc fcQTreeView_vtable_callback_initViewItemOption(self: pointer, option: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qstyleoption_types.QStyleOptionViewItem(h: option, owned: false)
  vtbl[].initViewItemOption(self, slotval1)

proc fcQTreeView_vtable_callback_focusNextPrevChild(self: pointer, next: bool): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = next
  var virtualReturn = vtbl[].focusNextPrevChild(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].event(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_dragEnterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QDragEnterEvent(h: event, owned: false)
  vtbl[].dragEnterEvent(self, slotval1)

proc fcQTreeView_vtable_callback_dragLeaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QDragLeaveEvent(h: event, owned: false)
  vtbl[].dragLeaveEvent(self, slotval1)

proc fcQTreeView_vtable_callback_dropEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QDropEvent(h: event, owned: false)
  vtbl[].dropEvent(self, slotval1)

proc fcQTreeView_vtable_callback_focusInEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: event, owned: false)
  vtbl[].focusInEvent(self, slotval1)

proc fcQTreeView_vtable_callback_focusOutEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QFocusEvent(h: event, owned: false)
  vtbl[].focusOutEvent(self, slotval1)

proc fcQTreeView_vtable_callback_resizeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QResizeEvent(h: event, owned: false)
  vtbl[].resizeEvent(self, slotval1)

proc fcQTreeView_vtable_callback_inputMethodEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QInputMethodEvent(h: event, owned: false)
  vtbl[].inputMethodEvent(self, slotval1)

proc fcQTreeView_vtable_callback_eventFilter(self: pointer, objectVal: pointer, event: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qobject_types.QObject(h: objectVal, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = vtbl[].eventFilter(self, slotval1, slotval2)
  virtualReturn

proc fcQTreeView_vtable_callback_minimumSizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].minimumSizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_sizeHint(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].sizeHint(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_setupViewport(self: pointer, viewport: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qwidget_types.QWidget(h: viewport, owned: false)
  vtbl[].setupViewport(self, slotval1)

proc fcQTreeView_vtable_callback_wheelEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QWheelEvent(h: param1, owned: false)
  vtbl[].wheelEvent(self, slotval1)

proc fcQTreeView_vtable_callback_contextMenuEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QContextMenuEvent(h: param1, owned: false)
  vtbl[].contextMenuEvent(self, slotval1)

proc fcQTreeView_vtable_callback_initStyleOption(self: pointer, option: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qstyleoption_types.QStyleOptionFrame(h: option, owned: false)
  vtbl[].initStyleOption(self, slotval1)

proc fcQTreeView_vtable_callback_devType(self: pointer): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].devType(self)
  virtualReturn

proc fcQTreeView_vtable_callback_setVisible(self: pointer, visible: bool): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = visible
  vtbl[].setVisible(self, slotval1)

proc fcQTreeView_vtable_callback_heightForWidth(self: pointer, param1: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = param1
  var virtualReturn = vtbl[].heightForWidth(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_hasHeightForWidth(self: pointer): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].hasHeightForWidth(self)
  virtualReturn

proc fcQTreeView_vtable_callback_paintEngine(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].paintEngine(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_keyReleaseEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QKeyEvent(h: event, owned: false)
  vtbl[].keyReleaseEvent(self, slotval1)

proc fcQTreeView_vtable_callback_enterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QEnterEvent(h: event, owned: false)
  vtbl[].enterEvent(self, slotval1)

proc fcQTreeView_vtable_callback_leaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].leaveEvent(self, slotval1)

proc fcQTreeView_vtable_callback_moveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QMoveEvent(h: event, owned: false)
  vtbl[].moveEvent(self, slotval1)

proc fcQTreeView_vtable_callback_closeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QCloseEvent(h: event, owned: false)
  vtbl[].closeEvent(self, slotval1)

proc fcQTreeView_vtable_callback_tabletEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QTabletEvent(h: event, owned: false)
  vtbl[].tabletEvent(self, slotval1)

proc fcQTreeView_vtable_callback_actionEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QActionEvent(h: event, owned: false)
  vtbl[].actionEvent(self, slotval1)

proc fcQTreeView_vtable_callback_showEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QShowEvent(h: event, owned: false)
  vtbl[].showEvent(self, slotval1)

proc fcQTreeView_vtable_callback_hideEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qevent_types.QHideEvent(h: event, owned: false)
  vtbl[].hideEvent(self, slotval1)

proc fcQTreeView_vtable_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = vtbl[].nativeEvent(self, slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_vtable_callback_metric(self: pointer, param1: cint): cint {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = cint(param1)
  var virtualReturn = vtbl[].metric(self, slotval1)
  virtualReturn

proc fcQTreeView_vtable_callback_initPainter(self: pointer, painter: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  vtbl[].initPainter(self, slotval1)

proc fcQTreeView_vtable_callback_redirected(self: pointer, offset: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qpoint_types.QPoint(h: offset, owned: false)
  var virtualReturn = vtbl[].redirected(self, slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_sharedPainter(self: pointer): pointer {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  var virtualReturn = vtbl[].sharedPainter(self)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_vtable_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  vtbl[].childEvent(self, slotval1)

proc fcQTreeView_vtable_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  vtbl[].customEvent(self, slotval1)

proc fcQTreeView_vtable_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].connectNotify(self, slotval1)

proc fcQTreeView_vtable_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let vtbl = cast[ptr QTreeViewVTable](fcQTreeView_vdata(self)[])
  let self = QTreeView(h: self)
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  vtbl[].disconnectNotify(self, slotval1)

type VirtualQTreeView* {.inheritable.} = ref object of QTreeView
  vtbl*: cQTreeViewVTable

method metaObject*(self: VirtualQTreeView): gen_qobjectdefs_types.QMetaObject {.base.} =
  QTreeViewmetaObject(self[])
method metacast*(self: VirtualQTreeView, param1: cstring): pointer {.base.} =
  QTreeViewmetacast(self[], param1)
method metacall*(self: VirtualQTreeView, param1: cint, param2: cint, param3: pointer): cint {.base.} =
  QTreeViewmetacall(self[], param1, param2, param3)
method setModel*(self: VirtualQTreeView, model: gen_qabstractitemmodel_types.QAbstractItemModel): void {.base.} =
  QTreeViewsetModel(self[], model)
method setRootIndex*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex): void {.base.} =
  QTreeViewsetRootIndex(self[], index)
method setSelectionModel*(self: VirtualQTreeView, selectionModel: gen_qitemselectionmodel_types.QItemSelectionModel): void {.base.} =
  QTreeViewsetSelectionModel(self[], selectionModel)
method keyboardSearch*(self: VirtualQTreeView, search: openArray[char]): void {.base.} =
  QTreeViewkeyboardSearch(self[], search)
method visualRect*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qrect_types.QRect {.base.} =
  QTreeViewvisualRect(self[], index)
method scrollTo*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex, hint: cint): void {.base.} =
  QTreeViewscrollTo(self[], index, hint)
method indexAt*(self: VirtualQTreeView, p: gen_qpoint_types.QPoint): gen_qabstractitemmodel_types.QModelIndex {.base.} =
  QTreeViewindexAt(self[], p)
method doItemsLayout*(self: VirtualQTreeView): void {.base.} =
  QTreeViewdoItemsLayout(self[])
method reset*(self: VirtualQTreeView): void {.base.} =
  QTreeViewreset(self[])
method dataChanged*(self: VirtualQTreeView, topLeft: gen_qabstractitemmodel_types.QModelIndex, bottomRight: gen_qabstractitemmodel_types.QModelIndex, roles: openArray[cint]): void {.base.} =
  QTreeViewdataChanged(self[], topLeft, bottomRight, roles)
method selectAll*(self: VirtualQTreeView): void {.base.} =
  QTreeViewselectAll(self[])
method verticalScrollbarValueChanged*(self: VirtualQTreeView, value: cint): void {.base.} =
  QTreeViewverticalScrollbarValueChanged(self[], value)
method scrollContentsBy*(self: VirtualQTreeView, dx: cint, dy: cint): void {.base.} =
  QTreeViewscrollContentsBy(self[], dx, dy)
method rowsInserted*(self: VirtualQTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void {.base.} =
  QTreeViewrowsInserted(self[], parent, start, endVal)
method rowsAboutToBeRemoved*(self: VirtualQTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, start: cint, endVal: cint): void {.base.} =
  QTreeViewrowsAboutToBeRemoved(self[], parent, start, endVal)
method moveCursor*(self: VirtualQTreeView, cursorAction: cint, modifiers: cint): gen_qabstractitemmodel_types.QModelIndex {.base.} =
  QTreeViewmoveCursor(self[], cursorAction, modifiers)
method horizontalOffset*(self: VirtualQTreeView): cint {.base.} =
  QTreeViewhorizontalOffset(self[])
method verticalOffset*(self: VirtualQTreeView): cint {.base.} =
  QTreeViewverticalOffset(self[])
method setSelection*(self: VirtualQTreeView, rect: gen_qrect_types.QRect, command: cint): void {.base.} =
  QTreeViewsetSelection(self[], rect, command)
method visualRegionForSelection*(self: VirtualQTreeView, selection: gen_qitemselectionmodel_types.QItemSelection): gen_qregion_types.QRegion {.base.} =
  QTreeViewvisualRegionForSelection(self[], selection)
method selectedIndexes*(self: VirtualQTreeView): seq[gen_qabstractitemmodel_types.QModelIndex] {.base.} =
  QTreeViewselectedIndexes(self[])
method changeEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTreeViewchangeEvent(self[], event)
method timerEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QTimerEvent): void {.base.} =
  QTreeViewtimerEvent(self[], event)
method paintEvent*(self: VirtualQTreeView, event: gen_qevent_types.QPaintEvent): void {.base.} =
  QTreeViewpaintEvent(self[], event)
method drawRow*(self: VirtualQTreeView, painter: gen_qpainter_types.QPainter, options: gen_qstyleoption_types.QStyleOptionViewItem, index: gen_qabstractitemmodel_types.QModelIndex): void {.base.} =
  QTreeViewdrawRow(self[], painter, options, index)
method drawBranches*(self: VirtualQTreeView, painter: gen_qpainter_types.QPainter, rect: gen_qrect_types.QRect, index: gen_qabstractitemmodel_types.QModelIndex): void {.base.} =
  QTreeViewdrawBranches(self[], painter, rect, index)
method mousePressEvent*(self: VirtualQTreeView, event: gen_qevent_types.QMouseEvent): void {.base.} =
  QTreeViewmousePressEvent(self[], event)
method mouseReleaseEvent*(self: VirtualQTreeView, event: gen_qevent_types.QMouseEvent): void {.base.} =
  QTreeViewmouseReleaseEvent(self[], event)
method mouseDoubleClickEvent*(self: VirtualQTreeView, event: gen_qevent_types.QMouseEvent): void {.base.} =
  QTreeViewmouseDoubleClickEvent(self[], event)
method mouseMoveEvent*(self: VirtualQTreeView, event: gen_qevent_types.QMouseEvent): void {.base.} =
  QTreeViewmouseMoveEvent(self[], event)
method keyPressEvent*(self: VirtualQTreeView, event: gen_qevent_types.QKeyEvent): void {.base.} =
  QTreeViewkeyPressEvent(self[], event)
method dragMoveEvent*(self: VirtualQTreeView, event: gen_qevent_types.QDragMoveEvent): void {.base.} =
  QTreeViewdragMoveEvent(self[], event)
method viewportEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTreeViewviewportEvent(self[], event)
method updateGeometries*(self: VirtualQTreeView): void {.base.} =
  QTreeViewupdateGeometries(self[])
method viewportSizeHint*(self: VirtualQTreeView): gen_qsize_types.QSize {.base.} =
  QTreeViewviewportSizeHint(self[])
method sizeHintForColumn*(self: VirtualQTreeView, column: cint): cint {.base.} =
  QTreeViewsizeHintForColumn(self[], column)
method horizontalScrollbarAction*(self: VirtualQTreeView, action: cint): void {.base.} =
  QTreeViewhorizontalScrollbarAction(self[], action)
method isIndexHidden*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex): bool {.base.} =
  QTreeViewisIndexHidden(self[], index)
method selectionChanged*(self: VirtualQTreeView, selected: gen_qitemselectionmodel_types.QItemSelection, deselected: gen_qitemselectionmodel_types.QItemSelection): void {.base.} =
  QTreeViewselectionChanged(self[], selected, deselected)
method currentChanged*(self: VirtualQTreeView, current: gen_qabstractitemmodel_types.QModelIndex, previous: gen_qabstractitemmodel_types.QModelIndex): void {.base.} =
  QTreeViewcurrentChanged(self[], current, previous)
method sizeHintForRow*(self: VirtualQTreeView, row: cint): cint {.base.} =
  QTreeViewsizeHintForRow(self[], row)
method itemDelegateForIndex*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex): gen_qabstractitemdelegate_types.QAbstractItemDelegate {.base.} =
  QTreeViewitemDelegateForIndex(self[], index)
method inputMethodQuery*(self: VirtualQTreeView, query: cint): gen_qvariant_types.QVariant {.base.} =
  QTreeViewinputMethodQuery(self[], query)
method updateEditorData*(self: VirtualQTreeView): void {.base.} =
  QTreeViewupdateEditorData(self[])
method updateEditorGeometries*(self: VirtualQTreeView): void {.base.} =
  QTreeViewupdateEditorGeometries(self[])
method verticalScrollbarAction*(self: VirtualQTreeView, action: cint): void {.base.} =
  QTreeViewverticalScrollbarAction(self[], action)
method horizontalScrollbarValueChanged*(self: VirtualQTreeView, value: cint): void {.base.} =
  QTreeViewhorizontalScrollbarValueChanged(self[], value)
method closeEditor*(self: VirtualQTreeView, editor: gen_qwidget_types.QWidget, hint: cint): void {.base.} =
  QTreeViewcloseEditor(self[], editor, hint)
method commitData*(self: VirtualQTreeView, editor: gen_qwidget_types.QWidget): void {.base.} =
  QTreeViewcommitData(self[], editor)
method editorDestroyed*(self: VirtualQTreeView, editor: gen_qobject_types.QObject): void {.base.} =
  QTreeVieweditorDestroyed(self[], editor)
method edit*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex, trigger: cint, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTreeViewedit(self[], index, trigger, event)
method selectionCommand*(self: VirtualQTreeView, index: gen_qabstractitemmodel_types.QModelIndex, event: gen_qcoreevent_types.QEvent): cint {.base.} =
  QTreeViewselectionCommand(self[], index, event)
method startDrag*(self: VirtualQTreeView, supportedActions: cint): void {.base.} =
  QTreeViewstartDrag(self[], supportedActions)
method initViewItemOption*(self: VirtualQTreeView, option: gen_qstyleoption_types.QStyleOptionViewItem): void {.base.} =
  QTreeViewinitViewItemOption(self[], option)
method focusNextPrevChild*(self: VirtualQTreeView, next: bool): bool {.base.} =
  QTreeViewfocusNextPrevChild(self[], next)
method event*(self: VirtualQTreeView, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTreeViewevent(self[], event)
method dragEnterEvent*(self: VirtualQTreeView, event: gen_qevent_types.QDragEnterEvent): void {.base.} =
  QTreeViewdragEnterEvent(self[], event)
method dragLeaveEvent*(self: VirtualQTreeView, event: gen_qevent_types.QDragLeaveEvent): void {.base.} =
  QTreeViewdragLeaveEvent(self[], event)
method dropEvent*(self: VirtualQTreeView, event: gen_qevent_types.QDropEvent): void {.base.} =
  QTreeViewdropEvent(self[], event)
method focusInEvent*(self: VirtualQTreeView, event: gen_qevent_types.QFocusEvent): void {.base.} =
  QTreeViewfocusInEvent(self[], event)
method focusOutEvent*(self: VirtualQTreeView, event: gen_qevent_types.QFocusEvent): void {.base.} =
  QTreeViewfocusOutEvent(self[], event)
method resizeEvent*(self: VirtualQTreeView, event: gen_qevent_types.QResizeEvent): void {.base.} =
  QTreeViewresizeEvent(self[], event)
method inputMethodEvent*(self: VirtualQTreeView, event: gen_qevent_types.QInputMethodEvent): void {.base.} =
  QTreeViewinputMethodEvent(self[], event)
method eventFilter*(self: VirtualQTreeView, objectVal: gen_qobject_types.QObject, event: gen_qcoreevent_types.QEvent): bool {.base.} =
  QTreeVieweventFilter(self[], objectVal, event)
method minimumSizeHint*(self: VirtualQTreeView): gen_qsize_types.QSize {.base.} =
  QTreeViewminimumSizeHint(self[])
method sizeHint*(self: VirtualQTreeView): gen_qsize_types.QSize {.base.} =
  QTreeViewsizeHint(self[])
method setupViewport*(self: VirtualQTreeView, viewport: gen_qwidget_types.QWidget): void {.base.} =
  QTreeViewsetupViewport(self[], viewport)
method wheelEvent*(self: VirtualQTreeView, param1: gen_qevent_types.QWheelEvent): void {.base.} =
  QTreeViewwheelEvent(self[], param1)
method contextMenuEvent*(self: VirtualQTreeView, param1: gen_qevent_types.QContextMenuEvent): void {.base.} =
  QTreeViewcontextMenuEvent(self[], param1)
method initStyleOption*(self: VirtualQTreeView, option: gen_qstyleoption_types.QStyleOptionFrame): void {.base.} =
  QTreeViewinitStyleOption(self[], option)
method devType*(self: VirtualQTreeView): cint {.base.} =
  QTreeViewdevType(self[])
method setVisible*(self: VirtualQTreeView, visible: bool): void {.base.} =
  QTreeViewsetVisible(self[], visible)
method heightForWidth*(self: VirtualQTreeView, param1: cint): cint {.base.} =
  QTreeViewheightForWidth(self[], param1)
method hasHeightForWidth*(self: VirtualQTreeView): bool {.base.} =
  QTreeViewhasHeightForWidth(self[])
method paintEngine*(self: VirtualQTreeView): gen_qpaintengine_types.QPaintEngine {.base.} =
  QTreeViewpaintEngine(self[])
method keyReleaseEvent*(self: VirtualQTreeView, event: gen_qevent_types.QKeyEvent): void {.base.} =
  QTreeViewkeyReleaseEvent(self[], event)
method enterEvent*(self: VirtualQTreeView, event: gen_qevent_types.QEnterEvent): void {.base.} =
  QTreeViewenterEvent(self[], event)
method leaveEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTreeViewleaveEvent(self[], event)
method moveEvent*(self: VirtualQTreeView, event: gen_qevent_types.QMoveEvent): void {.base.} =
  QTreeViewmoveEvent(self[], event)
method closeEvent*(self: VirtualQTreeView, event: gen_qevent_types.QCloseEvent): void {.base.} =
  QTreeViewcloseEvent(self[], event)
method tabletEvent*(self: VirtualQTreeView, event: gen_qevent_types.QTabletEvent): void {.base.} =
  QTreeViewtabletEvent(self[], event)
method actionEvent*(self: VirtualQTreeView, event: gen_qevent_types.QActionEvent): void {.base.} =
  QTreeViewactionEvent(self[], event)
method showEvent*(self: VirtualQTreeView, event: gen_qevent_types.QShowEvent): void {.base.} =
  QTreeViewshowEvent(self[], event)
method hideEvent*(self: VirtualQTreeView, event: gen_qevent_types.QHideEvent): void {.base.} =
  QTreeViewhideEvent(self[], event)
method nativeEvent*(self: VirtualQTreeView, eventType: openArray[byte], message: pointer, resultVal: ptr uint): bool {.base.} =
  QTreeViewnativeEvent(self[], eventType, message, resultVal)
method metric*(self: VirtualQTreeView, param1: cint): cint {.base.} =
  QTreeViewmetric(self[], param1)
method initPainter*(self: VirtualQTreeView, painter: gen_qpainter_types.QPainter): void {.base.} =
  QTreeViewinitPainter(self[], painter)
method redirected*(self: VirtualQTreeView, offset: gen_qpoint_types.QPoint): gen_qpaintdevice_types.QPaintDevice {.base.} =
  QTreeViewredirected(self[], offset)
method sharedPainter*(self: VirtualQTreeView): gen_qpainter_types.QPainter {.base.} =
  QTreeViewsharedPainter(self[])
method childEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QChildEvent): void {.base.} =
  QTreeViewchildEvent(self[], event)
method customEvent*(self: VirtualQTreeView, event: gen_qcoreevent_types.QEvent): void {.base.} =
  QTreeViewcustomEvent(self[], event)
method connectNotify*(self: VirtualQTreeView, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QTreeViewconnectNotify(self[], signal)
method disconnectNotify*(self: VirtualQTreeView, signal: gen_qmetaobject_types.QMetaMethod): void {.base.} =
  QTreeViewdisconnectNotify(self[], signal)

proc fcQTreeView_method_callback_metaObject(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.metaObject()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_metacast(self: pointer, param1: cstring): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = (param1)
  var virtualReturn = inst.metacast(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = cint(param1)
  let slotval2 = param2
  let slotval3 = param3
  var virtualReturn = inst.metacall(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_method_callback_setModel(self: pointer, model: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QAbstractItemModel(h: model, owned: false)
  inst.setModel(slotval1)

proc fcQTreeView_method_callback_setRootIndex(self: pointer, index: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  inst.setRootIndex(slotval1)

proc fcQTreeView_method_callback_setSelectionModel(self: pointer, selectionModel: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qitemselectionmodel_types.QItemSelectionModel(h: selectionModel, owned: false)
  inst.setSelectionModel(slotval1)

proc fcQTreeView_method_callback_keyboardSearch(self: pointer, search: struct_seaqt_string): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let vsearch_ms = search
  let vsearchx_ret = string.fromBytes(vsearch_ms)
  c_free(vsearch_ms.data)
  let slotval1 = vsearchx_ret
  inst.keyboardSearch(slotval1)

proc fcQTreeView_method_callback_visualRect(self: pointer, index: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = inst.visualRect(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_scrollTo(self: pointer, index: pointer, hint: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = cint(hint)
  inst.scrollTo(slotval1, slotval2)

proc fcQTreeView_method_callback_indexAt(self: pointer, p: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: p, owned: false)
  var virtualReturn = inst.indexAt(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_doItemsLayout(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.doItemsLayout()

proc fcQTreeView_method_callback_reset(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.reset()

proc fcQTreeView_method_callback_dataChanged(self: pointer, topLeft: pointer, bottomRight: pointer, roles: struct_seaqt_array): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: topLeft, owned: false)
  let slotval2 = gen_qabstractitemmodel_types.QModelIndex(h: bottomRight, owned: false)
  var vroles_ma = roles
  var vrolesx_ret = newSeq[cint](int(vroles_ma.len))
  let vroles_outCast = cast[ptr UncheckedArray[cint]](vroles_ma.data)
  for i in 0 ..< vroles_ma.len:
    vrolesx_ret[i] = vroles_outCast[i]
  c_free(vroles_ma.data)
  let slotval3 = vrolesx_ret
  inst.dataChanged(slotval1, slotval2, slotval3)

proc fcQTreeView_method_callback_selectAll(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.selectAll()

proc fcQTreeView_method_callback_verticalScrollbarValueChanged(self: pointer, value: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = value
  inst.verticalScrollbarValueChanged(slotval1)

proc fcQTreeView_method_callback_scrollContentsBy(self: pointer, dx: cint, dy: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = dx
  let slotval2 = dy
  inst.scrollContentsBy(slotval1, slotval2)

proc fcQTreeView_method_callback_rowsInserted(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: parent, owned: false)
  let slotval2 = start
  let slotval3 = endVal
  inst.rowsInserted(slotval1, slotval2, slotval3)

proc fcQTreeView_method_callback_rowsAboutToBeRemoved(self: pointer, parent: pointer, start: cint, endVal: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: parent, owned: false)
  let slotval2 = start
  let slotval3 = endVal
  inst.rowsAboutToBeRemoved(slotval1, slotval2, slotval3)

proc fcQTreeView_method_callback_moveCursor(self: pointer, cursorAction: cint, modifiers: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = cint(cursorAction)
  let slotval2 = cint(modifiers)
  var virtualReturn = inst.moveCursor(slotval1, slotval2)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_horizontalOffset(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.horizontalOffset()
  virtualReturn

proc fcQTreeView_method_callback_verticalOffset(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.verticalOffset()
  virtualReturn

proc fcQTreeView_method_callback_setSelection(self: pointer, rect: pointer, command: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qrect_types.QRect(h: rect, owned: false)
  let slotval2 = cint(command)
  inst.setSelection(slotval1, slotval2)

proc fcQTreeView_method_callback_visualRegionForSelection(self: pointer, selection: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qitemselectionmodel_types.QItemSelection(h: selection, owned: false)
  var virtualReturn = inst.visualRegionForSelection(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_selectedIndexes(self: pointer): struct_seaqt_array {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.selectedIndexes()
  var virtualReturn_CArray = cast[ptr UncheckedArray[pointer]](if len(virtualReturn) > 0: c_malloc(c_sizet(sizeof(pointer) * len(virtualReturn))) else: nil)
  for i in 0..<len(virtualReturn):
    virtualReturn[i].owned = false # TODO move?
    let virtualReturn_i_h = virtualReturn[i].h
    virtualReturn[i].h = nil
    virtualReturn_CArray[i] = virtualReturn_i_h

  struct_seaqt_array(len: csize_t(len(virtualReturn)), data: if len(virtualReturn) == 0: nil else: addr(virtualReturn_CArray[0]))

proc fcQTreeView_method_callback_changeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.changeEvent(slotval1)

proc fcQTreeView_method_callback_timerEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QTimerEvent(h: event, owned: false)
  inst.timerEvent(slotval1)

proc fcQTreeView_method_callback_paintEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QPaintEvent(h: event, owned: false)
  inst.paintEvent(slotval1)

proc fcQTreeView_method_callback_drawRow(self: pointer, painter: pointer, options: pointer, index: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qstyleoption_types.QStyleOptionViewItem(h: options, owned: false)
  let slotval3 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  inst.drawRow(slotval1, slotval2, slotval3)

proc fcQTreeView_method_callback_drawBranches(self: pointer, painter: pointer, rect: pointer, index: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  let slotval2 = gen_qrect_types.QRect(h: rect, owned: false)
  let slotval3 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  inst.drawBranches(slotval1, slotval2, slotval3)

proc fcQTreeView_method_callback_mousePressEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  inst.mousePressEvent(slotval1)

proc fcQTreeView_method_callback_mouseReleaseEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  inst.mouseReleaseEvent(slotval1)

proc fcQTreeView_method_callback_mouseDoubleClickEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  inst.mouseDoubleClickEvent(slotval1)

proc fcQTreeView_method_callback_mouseMoveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QMouseEvent(h: event, owned: false)
  inst.mouseMoveEvent(slotval1)

proc fcQTreeView_method_callback_keyPressEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: event, owned: false)
  inst.keyPressEvent(slotval1)

proc fcQTreeView_method_callback_dragMoveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragMoveEvent(h: event, owned: false)
  inst.dragMoveEvent(slotval1)

proc fcQTreeView_method_callback_viewportEvent(self: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.viewportEvent(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_updateGeometries(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.updateGeometries()

proc fcQTreeView_method_callback_viewportSizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.viewportSizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_sizeHintForColumn(self: pointer, column: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = column
  var virtualReturn = inst.sizeHintForColumn(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_horizontalScrollbarAction(self: pointer, action: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = action
  inst.horizontalScrollbarAction(slotval1)

proc fcQTreeView_method_callback_isIndexHidden(self: pointer, index: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = inst.isIndexHidden(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_selectionChanged(self: pointer, selected: pointer, deselected: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qitemselectionmodel_types.QItemSelection(h: selected, owned: false)
  let slotval2 = gen_qitemselectionmodel_types.QItemSelection(h: deselected, owned: false)
  inst.selectionChanged(slotval1, slotval2)

proc fcQTreeView_method_callback_currentChanged(self: pointer, current: pointer, previous: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: current, owned: false)
  let slotval2 = gen_qabstractitemmodel_types.QModelIndex(h: previous, owned: false)
  inst.currentChanged(slotval1, slotval2)

proc fcQTreeView_method_callback_sizeHintForRow(self: pointer, row: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = row
  var virtualReturn = inst.sizeHintForRow(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_itemDelegateForIndex(self: pointer, index: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  var virtualReturn = inst.itemDelegateForIndex(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_inputMethodQuery(self: pointer, query: cint): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = cint(query)
  var virtualReturn = inst.inputMethodQuery(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_updateEditorData(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.updateEditorData()

proc fcQTreeView_method_callback_updateEditorGeometries(self: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  inst.updateEditorGeometries()

proc fcQTreeView_method_callback_verticalScrollbarAction(self: pointer, action: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = action
  inst.verticalScrollbarAction(slotval1)

proc fcQTreeView_method_callback_horizontalScrollbarValueChanged(self: pointer, value: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = value
  inst.horizontalScrollbarValueChanged(slotval1)

proc fcQTreeView_method_callback_closeEditor(self: pointer, editor: pointer, hint: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qwidget_types.QWidget(h: editor, owned: false)
  let slotval2 = cint(hint)
  inst.closeEditor(slotval1, slotval2)

proc fcQTreeView_method_callback_commitData(self: pointer, editor: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qwidget_types.QWidget(h: editor, owned: false)
  inst.commitData(slotval1)

proc fcQTreeView_method_callback_editorDestroyed(self: pointer, editor: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: editor, owned: false)
  inst.editorDestroyed(slotval1)

proc fcQTreeView_method_callback_editIndexTriggerEvent(self: pointer, index: pointer, trigger: cint, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = cint(trigger)
  let slotval3 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.edit(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_method_callback_selectionCommand(self: pointer, index: pointer, event: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qabstractitemmodel_types.QModelIndex(h: index, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.selectionCommand(slotval1, slotval2)
  cint(virtualReturn)

proc fcQTreeView_method_callback_startDrag(self: pointer, supportedActions: cint): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = cint(supportedActions)
  inst.startDrag(slotval1)

proc fcQTreeView_method_callback_initViewItemOption(self: pointer, option: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qstyleoption_types.QStyleOptionViewItem(h: option, owned: false)
  inst.initViewItemOption(slotval1)

proc fcQTreeView_method_callback_focusNextPrevChild(self: pointer, next: bool): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = next
  var virtualReturn = inst.focusNextPrevChild(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_event(self: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.event(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_dragEnterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragEnterEvent(h: event, owned: false)
  inst.dragEnterEvent(slotval1)

proc fcQTreeView_method_callback_dragLeaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QDragLeaveEvent(h: event, owned: false)
  inst.dragLeaveEvent(slotval1)

proc fcQTreeView_method_callback_dropEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QDropEvent(h: event, owned: false)
  inst.dropEvent(slotval1)

proc fcQTreeView_method_callback_focusInEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: event, owned: false)
  inst.focusInEvent(slotval1)

proc fcQTreeView_method_callback_focusOutEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QFocusEvent(h: event, owned: false)
  inst.focusOutEvent(slotval1)

proc fcQTreeView_method_callback_resizeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QResizeEvent(h: event, owned: false)
  inst.resizeEvent(slotval1)

proc fcQTreeView_method_callback_inputMethodEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QInputMethodEvent(h: event, owned: false)
  inst.inputMethodEvent(slotval1)

proc fcQTreeView_method_callback_eventFilter(self: pointer, objectVal: pointer, event: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qobject_types.QObject(h: objectVal, owned: false)
  let slotval2 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  var virtualReturn = inst.eventFilter(slotval1, slotval2)
  virtualReturn

proc fcQTreeView_method_callback_minimumSizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.minimumSizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_sizeHint(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.sizeHint()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_setupViewport(self: pointer, viewport: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qwidget_types.QWidget(h: viewport, owned: false)
  inst.setupViewport(slotval1)

proc fcQTreeView_method_callback_wheelEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QWheelEvent(h: param1, owned: false)
  inst.wheelEvent(slotval1)

proc fcQTreeView_method_callback_contextMenuEvent(self: pointer, param1: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QContextMenuEvent(h: param1, owned: false)
  inst.contextMenuEvent(slotval1)

proc fcQTreeView_method_callback_initStyleOption(self: pointer, option: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qstyleoption_types.QStyleOptionFrame(h: option, owned: false)
  inst.initStyleOption(slotval1)

proc fcQTreeView_method_callback_devType(self: pointer): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.devType()
  virtualReturn

proc fcQTreeView_method_callback_setVisible(self: pointer, visible: bool): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = visible
  inst.setVisible(slotval1)

proc fcQTreeView_method_callback_heightForWidth(self: pointer, param1: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = param1
  var virtualReturn = inst.heightForWidth(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_hasHeightForWidth(self: pointer): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.hasHeightForWidth()
  virtualReturn

proc fcQTreeView_method_callback_paintEngine(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.paintEngine()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_keyReleaseEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QKeyEvent(h: event, owned: false)
  inst.keyReleaseEvent(slotval1)

proc fcQTreeView_method_callback_enterEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QEnterEvent(h: event, owned: false)
  inst.enterEvent(slotval1)

proc fcQTreeView_method_callback_leaveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.leaveEvent(slotval1)

proc fcQTreeView_method_callback_moveEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QMoveEvent(h: event, owned: false)
  inst.moveEvent(slotval1)

proc fcQTreeView_method_callback_closeEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QCloseEvent(h: event, owned: false)
  inst.closeEvent(slotval1)

proc fcQTreeView_method_callback_tabletEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QTabletEvent(h: event, owned: false)
  inst.tabletEvent(slotval1)

proc fcQTreeView_method_callback_actionEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QActionEvent(h: event, owned: false)
  inst.actionEvent(slotval1)

proc fcQTreeView_method_callback_showEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QShowEvent(h: event, owned: false)
  inst.showEvent(slotval1)

proc fcQTreeView_method_callback_hideEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qevent_types.QHideEvent(h: event, owned: false)
  inst.hideEvent(slotval1)

proc fcQTreeView_method_callback_nativeEvent(self: pointer, eventType: struct_seaqt_string, message: pointer, resultVal: ptr uint): bool {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var veventType_bytearray = eventType
  var veventTypex_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](veventType_bytearray.data), 0, int(veventType_bytearray.len)-1))
  c_free(veventType_bytearray.data)
  let slotval1 = veventTypex_ret
  let slotval2 = message
  let slotval3 = resultVal
  var virtualReturn = inst.nativeEvent(slotval1, slotval2, slotval3)
  virtualReturn

proc fcQTreeView_method_callback_metric(self: pointer, param1: cint): cint {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = cint(param1)
  var virtualReturn = inst.metric(slotval1)
  virtualReturn

proc fcQTreeView_method_callback_initPainter(self: pointer, painter: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qpainter_types.QPainter(h: painter, owned: false)
  inst.initPainter(slotval1)

proc fcQTreeView_method_callback_redirected(self: pointer, offset: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qpoint_types.QPoint(h: offset, owned: false)
  var virtualReturn = inst.redirected(slotval1)
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_sharedPainter(self: pointer): pointer {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  var virtualReturn = inst.sharedPainter()
  virtualReturn.owned = false # TODO move?
  let virtualReturn_h = virtualReturn.h
  virtualReturn.h = nil
  virtualReturn_h

proc fcQTreeView_method_callback_childEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QChildEvent(h: event, owned: false)
  inst.childEvent(slotval1)

proc fcQTreeView_method_callback_customEvent(self: pointer, event: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qcoreevent_types.QEvent(h: event, owned: false)
  inst.customEvent(slotval1)

proc fcQTreeView_method_callback_connectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.connectNotify(slotval1)

proc fcQTreeView_method_callback_disconnectNotify(self: pointer, signal: pointer): void {.cdecl.} =
  let inst = cast[VirtualQTreeView](fcQTreeView_vdata(self)[])
  let slotval1 = gen_qmetaobject_types.QMetaMethod(h: signal, owned: false)
  inst.disconnectNotify(slotval1)


proc columnResized*(self: gen_qtreeview_types.QTreeView, column: cint, oldSize: cint, newSize: cint): void =
  fcQTreeView_protectedbase_columnResized(self.h, column, oldSize, newSize)

proc columnCountChanged*(self: gen_qtreeview_types.QTreeView, oldCount: cint, newCount: cint): void =
  fcQTreeView_protectedbase_columnCountChanged(self.h, oldCount, newCount)

proc columnMoved*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_columnMoved(self.h)

proc reexpand*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_reexpand(self.h)

proc rowsRemoved*(self: gen_qtreeview_types.QTreeView, parent: gen_qabstractitemmodel_types.QModelIndex, first: cint, last: cint): void =
  fcQTreeView_protectedbase_rowsRemoved(self.h, parent.h, first, last)

proc drawTree*(self: gen_qtreeview_types.QTreeView, painter: gen_qpainter_types.QPainter, region: gen_qregion_types.QRegion): void =
  fcQTreeView_protectedbase_drawTree(self.h, painter.h, region.h)

proc indexRowSizeHint*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): cint =
  fcQTreeView_protectedbase_indexRowSizeHint(self.h, index.h)

proc rowHeight*(self: gen_qtreeview_types.QTreeView, index: gen_qabstractitemmodel_types.QModelIndex): cint =
  fcQTreeView_protectedbase_rowHeight(self.h, index.h)

proc state*(self: gen_qtreeview_types.QTreeView): cint =
  cint(fcQTreeView_protectedbase_state(self.h))

proc setState*(self: gen_qtreeview_types.QTreeView, state: cint): void =
  fcQTreeView_protectedbase_setState(self.h, cint(state))

proc scheduleDelayedItemsLayout*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_scheduleDelayedItemsLayout(self.h)

proc executeDelayedItemsLayout*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_executeDelayedItemsLayout(self.h)

proc setDirtyRegion*(self: gen_qtreeview_types.QTreeView, region: gen_qregion_types.QRegion): void =
  fcQTreeView_protectedbase_setDirtyRegion(self.h, region.h)

proc scrollDirtyRegion*(self: gen_qtreeview_types.QTreeView, dx: cint, dy: cint): void =
  fcQTreeView_protectedbase_scrollDirtyRegion(self.h, dx, dy)

proc dirtyRegionOffset*(self: gen_qtreeview_types.QTreeView): gen_qpoint_types.QPoint =
  gen_qpoint_types.QPoint(h: fcQTreeView_protectedbase_dirtyRegionOffset(self.h), owned: true)

proc startAutoScroll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_startAutoScroll(self.h)

proc stopAutoScroll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_stopAutoScroll(self.h)

proc doAutoScroll*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_doAutoScroll(self.h)

proc dropIndicatorPosition*(self: gen_qtreeview_types.QTreeView): cint =
  cint(fcQTreeView_protectedbase_dropIndicatorPosition(self.h))

proc setViewportMargins*(self: gen_qtreeview_types.QTreeView, left: cint, top: cint, right: cint, bottom: cint): void =
  fcQTreeView_protectedbase_setViewportMargins_left_top_right_bottom(self.h, left, top, right, bottom)

proc viewportMargins*(self: gen_qtreeview_types.QTreeView): gen_qmargins_types.QMargins =
  gen_qmargins_types.QMargins(h: fcQTreeView_protectedbase_viewportMargins(self.h), owned: true)

proc drawFrame*(self: gen_qtreeview_types.QTreeView, param1: gen_qpainter_types.QPainter): void =
  fcQTreeView_protectedbase_drawFrame(self.h, param1.h)

proc updateMicroFocus*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_updateMicroFocus(self.h)

proc createX*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_create(self.h)

proc destroy*(self: gen_qtreeview_types.QTreeView): void =
  fcQTreeView_protectedbase_destroy(self.h)

proc focusNextChild*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_protectedbase_focusNextChild(self.h)

proc focusPreviousChild*(self: gen_qtreeview_types.QTreeView): bool =
  fcQTreeView_protectedbase_focusPreviousChild(self.h)

proc sender*(self: gen_qtreeview_types.QTreeView): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQTreeView_protectedbase_sender(self.h), owned: false)

proc senderSignalIndex*(self: gen_qtreeview_types.QTreeView): cint =
  fcQTreeView_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qtreeview_types.QTreeView, signal: cstring): cint =
  fcQTreeView_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qtreeview_types.QTreeView, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQTreeView_protectedbase_isSignalConnected(self.h, signal.h)

proc getDecodedMetricF*(self: gen_qtreeview_types.QTreeView, metricA: cint, metricB: cint): float64 =
  fcQTreeView_protectedbase_getDecodedMetricF(self.h, cint(metricA), cint(metricB))

proc create*(T: type gen_qtreeview_types.QTreeView,
    vtbl: ref QTreeViewVTable = nil): gen_qtreeview_types.QTreeView =
  let vtbl = if vtbl == nil: new QTreeViewVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTreeViewVTable](fcQTreeView_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTreeView_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTreeView_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTreeView_vtable_callback_metacall
  if not isNil(vtbl[].setModel):
    vtbl[].vtbl.setModel = fcQTreeView_vtable_callback_setModel
  if not isNil(vtbl[].setRootIndex):
    vtbl[].vtbl.setRootIndex = fcQTreeView_vtable_callback_setRootIndex
  if not isNil(vtbl[].setSelectionModel):
    vtbl[].vtbl.setSelectionModel = fcQTreeView_vtable_callback_setSelectionModel
  if not isNil(vtbl[].keyboardSearch):
    vtbl[].vtbl.keyboardSearch = fcQTreeView_vtable_callback_keyboardSearch
  if not isNil(vtbl[].visualRect):
    vtbl[].vtbl.visualRect = fcQTreeView_vtable_callback_visualRect
  if not isNil(vtbl[].scrollTo):
    vtbl[].vtbl.scrollTo = fcQTreeView_vtable_callback_scrollTo
  if not isNil(vtbl[].indexAt):
    vtbl[].vtbl.indexAt = fcQTreeView_vtable_callback_indexAt
  if not isNil(vtbl[].doItemsLayout):
    vtbl[].vtbl.doItemsLayout = fcQTreeView_vtable_callback_doItemsLayout
  if not isNil(vtbl[].reset):
    vtbl[].vtbl.reset = fcQTreeView_vtable_callback_reset
  if not isNil(vtbl[].dataChanged):
    vtbl[].vtbl.dataChanged = fcQTreeView_vtable_callback_dataChanged
  if not isNil(vtbl[].selectAll):
    vtbl[].vtbl.selectAll = fcQTreeView_vtable_callback_selectAll
  if not isNil(vtbl[].verticalScrollbarValueChanged):
    vtbl[].vtbl.verticalScrollbarValueChanged = fcQTreeView_vtable_callback_verticalScrollbarValueChanged
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTreeView_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].rowsInserted):
    vtbl[].vtbl.rowsInserted = fcQTreeView_vtable_callback_rowsInserted
  if not isNil(vtbl[].rowsAboutToBeRemoved):
    vtbl[].vtbl.rowsAboutToBeRemoved = fcQTreeView_vtable_callback_rowsAboutToBeRemoved
  if not isNil(vtbl[].moveCursor):
    vtbl[].vtbl.moveCursor = fcQTreeView_vtable_callback_moveCursor
  if not isNil(vtbl[].horizontalOffset):
    vtbl[].vtbl.horizontalOffset = fcQTreeView_vtable_callback_horizontalOffset
  if not isNil(vtbl[].verticalOffset):
    vtbl[].vtbl.verticalOffset = fcQTreeView_vtable_callback_verticalOffset
  if not isNil(vtbl[].setSelection):
    vtbl[].vtbl.setSelection = fcQTreeView_vtable_callback_setSelection
  if not isNil(vtbl[].visualRegionForSelection):
    vtbl[].vtbl.visualRegionForSelection = fcQTreeView_vtable_callback_visualRegionForSelection
  if not isNil(vtbl[].selectedIndexes):
    vtbl[].vtbl.selectedIndexes = fcQTreeView_vtable_callback_selectedIndexes
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTreeView_vtable_callback_changeEvent
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTreeView_vtable_callback_timerEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTreeView_vtable_callback_paintEvent
  if not isNil(vtbl[].drawRow):
    vtbl[].vtbl.drawRow = fcQTreeView_vtable_callback_drawRow
  if not isNil(vtbl[].drawBranches):
    vtbl[].vtbl.drawBranches = fcQTreeView_vtable_callback_drawBranches
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTreeView_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTreeView_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTreeView_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTreeView_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTreeView_vtable_callback_keyPressEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTreeView_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTreeView_vtable_callback_viewportEvent
  if not isNil(vtbl[].updateGeometries):
    vtbl[].vtbl.updateGeometries = fcQTreeView_vtable_callback_updateGeometries
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTreeView_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].sizeHintForColumn):
    vtbl[].vtbl.sizeHintForColumn = fcQTreeView_vtable_callback_sizeHintForColumn
  if not isNil(vtbl[].horizontalScrollbarAction):
    vtbl[].vtbl.horizontalScrollbarAction = fcQTreeView_vtable_callback_horizontalScrollbarAction
  if not isNil(vtbl[].isIndexHidden):
    vtbl[].vtbl.isIndexHidden = fcQTreeView_vtable_callback_isIndexHidden
  if not isNil(vtbl[].selectionChanged):
    vtbl[].vtbl.selectionChanged = fcQTreeView_vtable_callback_selectionChanged
  if not isNil(vtbl[].currentChanged):
    vtbl[].vtbl.currentChanged = fcQTreeView_vtable_callback_currentChanged
  if not isNil(vtbl[].sizeHintForRow):
    vtbl[].vtbl.sizeHintForRow = fcQTreeView_vtable_callback_sizeHintForRow
  if not isNil(vtbl[].itemDelegateForIndex):
    vtbl[].vtbl.itemDelegateForIndex = fcQTreeView_vtable_callback_itemDelegateForIndex
  if not isNil(vtbl[].inputMethodQuery):
    vtbl[].vtbl.inputMethodQuery = fcQTreeView_vtable_callback_inputMethodQuery
  if not isNil(vtbl[].updateEditorData):
    vtbl[].vtbl.updateEditorData = fcQTreeView_vtable_callback_updateEditorData
  if not isNil(vtbl[].updateEditorGeometries):
    vtbl[].vtbl.updateEditorGeometries = fcQTreeView_vtable_callback_updateEditorGeometries
  if not isNil(vtbl[].verticalScrollbarAction):
    vtbl[].vtbl.verticalScrollbarAction = fcQTreeView_vtable_callback_verticalScrollbarAction
  if not isNil(vtbl[].horizontalScrollbarValueChanged):
    vtbl[].vtbl.horizontalScrollbarValueChanged = fcQTreeView_vtable_callback_horizontalScrollbarValueChanged
  if not isNil(vtbl[].closeEditor):
    vtbl[].vtbl.closeEditor = fcQTreeView_vtable_callback_closeEditor
  if not isNil(vtbl[].commitData):
    vtbl[].vtbl.commitData = fcQTreeView_vtable_callback_commitData
  if not isNil(vtbl[].editorDestroyed):
    vtbl[].vtbl.editorDestroyed = fcQTreeView_vtable_callback_editorDestroyed
  if not isNil(vtbl[].editIndexTriggerEvent):
    vtbl[].vtbl.editIndexTriggerEvent = fcQTreeView_vtable_callback_editIndexTriggerEvent
  if not isNil(vtbl[].selectionCommand):
    vtbl[].vtbl.selectionCommand = fcQTreeView_vtable_callback_selectionCommand
  if not isNil(vtbl[].startDrag):
    vtbl[].vtbl.startDrag = fcQTreeView_vtable_callback_startDrag
  if not isNil(vtbl[].initViewItemOption):
    vtbl[].vtbl.initViewItemOption = fcQTreeView_vtable_callback_initViewItemOption
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTreeView_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTreeView_vtable_callback_event
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTreeView_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTreeView_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTreeView_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTreeView_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTreeView_vtable_callback_focusOutEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTreeView_vtable_callback_resizeEvent
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTreeView_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTreeView_vtable_callback_eventFilter
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTreeView_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTreeView_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTreeView_vtable_callback_setupViewport
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTreeView_vtable_callback_wheelEvent
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTreeView_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].initStyleOption):
    vtbl[].vtbl.initStyleOption = fcQTreeView_vtable_callback_initStyleOption
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTreeView_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTreeView_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTreeView_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTreeView_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTreeView_vtable_callback_paintEngine
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTreeView_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTreeView_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTreeView_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTreeView_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTreeView_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTreeView_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTreeView_vtable_callback_actionEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTreeView_vtable_callback_showEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTreeView_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTreeView_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTreeView_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTreeView_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTreeView_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTreeView_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTreeView_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTreeView_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTreeView_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTreeView_vtable_callback_disconnectNotify
  let tmp = gen_qtreeview_types.QTreeView(h: fcQTreeView_new(addr(vtbl[].vtbl), csize_t(sizeof(pointer))), owned: true)
  fcQTreeView_vdata(tmp.h)[] = addr(vtbl[])
  tmp
proc create*(T: type gen_qtreeview_types.QTreeView,
    parent: gen_qwidget_types.QWidget,
    vtbl: ref QTreeViewVTable = nil): gen_qtreeview_types.QTreeView =
  let vtbl = if vtbl == nil: new QTreeViewVTable else: vtbl
  GC_ref(vtbl)
  vtbl[].vtbl.destructor = proc(self: pointer) {.cdecl.} =
    let vtbl = cast[ref QTreeViewVTable](fcQTreeView_vdata(self)[])
    GC_unref(vtbl)
  if not isNil(vtbl[].metaObject):
    vtbl[].vtbl.metaObject = fcQTreeView_vtable_callback_metaObject
  if not isNil(vtbl[].metacast):
    vtbl[].vtbl.metacast = fcQTreeView_vtable_callback_metacast
  if not isNil(vtbl[].metacall):
    vtbl[].vtbl.metacall = fcQTreeView_vtable_callback_metacall
  if not isNil(vtbl[].setModel):
    vtbl[].vtbl.setModel = fcQTreeView_vtable_callback_setModel
  if not isNil(vtbl[].setRootIndex):
    vtbl[].vtbl.setRootIndex = fcQTreeView_vtable_callback_setRootIndex
  if not isNil(vtbl[].setSelectionModel):
    vtbl[].vtbl.setSelectionModel = fcQTreeView_vtable_callback_setSelectionModel
  if not isNil(vtbl[].keyboardSearch):
    vtbl[].vtbl.keyboardSearch = fcQTreeView_vtable_callback_keyboardSearch
  if not isNil(vtbl[].visualRect):
    vtbl[].vtbl.visualRect = fcQTreeView_vtable_callback_visualRect
  if not isNil(vtbl[].scrollTo):
    vtbl[].vtbl.scrollTo = fcQTreeView_vtable_callback_scrollTo
  if not isNil(vtbl[].indexAt):
    vtbl[].vtbl.indexAt = fcQTreeView_vtable_callback_indexAt
  if not isNil(vtbl[].doItemsLayout):
    vtbl[].vtbl.doItemsLayout = fcQTreeView_vtable_callback_doItemsLayout
  if not isNil(vtbl[].reset):
    vtbl[].vtbl.reset = fcQTreeView_vtable_callback_reset
  if not isNil(vtbl[].dataChanged):
    vtbl[].vtbl.dataChanged = fcQTreeView_vtable_callback_dataChanged
  if not isNil(vtbl[].selectAll):
    vtbl[].vtbl.selectAll = fcQTreeView_vtable_callback_selectAll
  if not isNil(vtbl[].verticalScrollbarValueChanged):
    vtbl[].vtbl.verticalScrollbarValueChanged = fcQTreeView_vtable_callback_verticalScrollbarValueChanged
  if not isNil(vtbl[].scrollContentsBy):
    vtbl[].vtbl.scrollContentsBy = fcQTreeView_vtable_callback_scrollContentsBy
  if not isNil(vtbl[].rowsInserted):
    vtbl[].vtbl.rowsInserted = fcQTreeView_vtable_callback_rowsInserted
  if not isNil(vtbl[].rowsAboutToBeRemoved):
    vtbl[].vtbl.rowsAboutToBeRemoved = fcQTreeView_vtable_callback_rowsAboutToBeRemoved
  if not isNil(vtbl[].moveCursor):
    vtbl[].vtbl.moveCursor = fcQTreeView_vtable_callback_moveCursor
  if not isNil(vtbl[].horizontalOffset):
    vtbl[].vtbl.horizontalOffset = fcQTreeView_vtable_callback_horizontalOffset
  if not isNil(vtbl[].verticalOffset):
    vtbl[].vtbl.verticalOffset = fcQTreeView_vtable_callback_verticalOffset
  if not isNil(vtbl[].setSelection):
    vtbl[].vtbl.setSelection = fcQTreeView_vtable_callback_setSelection
  if not isNil(vtbl[].visualRegionForSelection):
    vtbl[].vtbl.visualRegionForSelection = fcQTreeView_vtable_callback_visualRegionForSelection
  if not isNil(vtbl[].selectedIndexes):
    vtbl[].vtbl.selectedIndexes = fcQTreeView_vtable_callback_selectedIndexes
  if not isNil(vtbl[].changeEvent):
    vtbl[].vtbl.changeEvent = fcQTreeView_vtable_callback_changeEvent
  if not isNil(vtbl[].timerEvent):
    vtbl[].vtbl.timerEvent = fcQTreeView_vtable_callback_timerEvent
  if not isNil(vtbl[].paintEvent):
    vtbl[].vtbl.paintEvent = fcQTreeView_vtable_callback_paintEvent
  if not isNil(vtbl[].drawRow):
    vtbl[].vtbl.drawRow = fcQTreeView_vtable_callback_drawRow
  if not isNil(vtbl[].drawBranches):
    vtbl[].vtbl.drawBranches = fcQTreeView_vtable_callback_drawBranches
  if not isNil(vtbl[].mousePressEvent):
    vtbl[].vtbl.mousePressEvent = fcQTreeView_vtable_callback_mousePressEvent
  if not isNil(vtbl[].mouseReleaseEvent):
    vtbl[].vtbl.mouseReleaseEvent = fcQTreeView_vtable_callback_mouseReleaseEvent
  if not isNil(vtbl[].mouseDoubleClickEvent):
    vtbl[].vtbl.mouseDoubleClickEvent = fcQTreeView_vtable_callback_mouseDoubleClickEvent
  if not isNil(vtbl[].mouseMoveEvent):
    vtbl[].vtbl.mouseMoveEvent = fcQTreeView_vtable_callback_mouseMoveEvent
  if not isNil(vtbl[].keyPressEvent):
    vtbl[].vtbl.keyPressEvent = fcQTreeView_vtable_callback_keyPressEvent
  if not isNil(vtbl[].dragMoveEvent):
    vtbl[].vtbl.dragMoveEvent = fcQTreeView_vtable_callback_dragMoveEvent
  if not isNil(vtbl[].viewportEvent):
    vtbl[].vtbl.viewportEvent = fcQTreeView_vtable_callback_viewportEvent
  if not isNil(vtbl[].updateGeometries):
    vtbl[].vtbl.updateGeometries = fcQTreeView_vtable_callback_updateGeometries
  if not isNil(vtbl[].viewportSizeHint):
    vtbl[].vtbl.viewportSizeHint = fcQTreeView_vtable_callback_viewportSizeHint
  if not isNil(vtbl[].sizeHintForColumn):
    vtbl[].vtbl.sizeHintForColumn = fcQTreeView_vtable_callback_sizeHintForColumn
  if not isNil(vtbl[].horizontalScrollbarAction):
    vtbl[].vtbl.horizontalScrollbarAction = fcQTreeView_vtable_callback_horizontalScrollbarAction
  if not isNil(vtbl[].isIndexHidden):
    vtbl[].vtbl.isIndexHidden = fcQTreeView_vtable_callback_isIndexHidden
  if not isNil(vtbl[].selectionChanged):
    vtbl[].vtbl.selectionChanged = fcQTreeView_vtable_callback_selectionChanged
  if not isNil(vtbl[].currentChanged):
    vtbl[].vtbl.currentChanged = fcQTreeView_vtable_callback_currentChanged
  if not isNil(vtbl[].sizeHintForRow):
    vtbl[].vtbl.sizeHintForRow = fcQTreeView_vtable_callback_sizeHintForRow
  if not isNil(vtbl[].itemDelegateForIndex):
    vtbl[].vtbl.itemDelegateForIndex = fcQTreeView_vtable_callback_itemDelegateForIndex
  if not isNil(vtbl[].inputMethodQuery):
    vtbl[].vtbl.inputMethodQuery = fcQTreeView_vtable_callback_inputMethodQuery
  if not isNil(vtbl[].updateEditorData):
    vtbl[].vtbl.updateEditorData = fcQTreeView_vtable_callback_updateEditorData
  if not isNil(vtbl[].updateEditorGeometries):
    vtbl[].vtbl.updateEditorGeometries = fcQTreeView_vtable_callback_updateEditorGeometries
  if not isNil(vtbl[].verticalScrollbarAction):
    vtbl[].vtbl.verticalScrollbarAction = fcQTreeView_vtable_callback_verticalScrollbarAction
  if not isNil(vtbl[].horizontalScrollbarValueChanged):
    vtbl[].vtbl.horizontalScrollbarValueChanged = fcQTreeView_vtable_callback_horizontalScrollbarValueChanged
  if not isNil(vtbl[].closeEditor):
    vtbl[].vtbl.closeEditor = fcQTreeView_vtable_callback_closeEditor
  if not isNil(vtbl[].commitData):
    vtbl[].vtbl.commitData = fcQTreeView_vtable_callback_commitData
  if not isNil(vtbl[].editorDestroyed):
    vtbl[].vtbl.editorDestroyed = fcQTreeView_vtable_callback_editorDestroyed
  if not isNil(vtbl[].editIndexTriggerEvent):
    vtbl[].vtbl.editIndexTriggerEvent = fcQTreeView_vtable_callback_editIndexTriggerEvent
  if not isNil(vtbl[].selectionCommand):
    vtbl[].vtbl.selectionCommand = fcQTreeView_vtable_callback_selectionCommand
  if not isNil(vtbl[].startDrag):
    vtbl[].vtbl.startDrag = fcQTreeView_vtable_callback_startDrag
  if not isNil(vtbl[].initViewItemOption):
    vtbl[].vtbl.initViewItemOption = fcQTreeView_vtable_callback_initViewItemOption
  if not isNil(vtbl[].focusNextPrevChild):
    vtbl[].vtbl.focusNextPrevChild = fcQTreeView_vtable_callback_focusNextPrevChild
  if not isNil(vtbl[].event):
    vtbl[].vtbl.event = fcQTreeView_vtable_callback_event
  if not isNil(vtbl[].dragEnterEvent):
    vtbl[].vtbl.dragEnterEvent = fcQTreeView_vtable_callback_dragEnterEvent
  if not isNil(vtbl[].dragLeaveEvent):
    vtbl[].vtbl.dragLeaveEvent = fcQTreeView_vtable_callback_dragLeaveEvent
  if not isNil(vtbl[].dropEvent):
    vtbl[].vtbl.dropEvent = fcQTreeView_vtable_callback_dropEvent
  if not isNil(vtbl[].focusInEvent):
    vtbl[].vtbl.focusInEvent = fcQTreeView_vtable_callback_focusInEvent
  if not isNil(vtbl[].focusOutEvent):
    vtbl[].vtbl.focusOutEvent = fcQTreeView_vtable_callback_focusOutEvent
  if not isNil(vtbl[].resizeEvent):
    vtbl[].vtbl.resizeEvent = fcQTreeView_vtable_callback_resizeEvent
  if not isNil(vtbl[].inputMethodEvent):
    vtbl[].vtbl.inputMethodEvent = fcQTreeView_vtable_callback_inputMethodEvent
  if not isNil(vtbl[].eventFilter):
    vtbl[].vtbl.eventFilter = fcQTreeView_vtable_callback_eventFilter
  if not isNil(vtbl[].minimumSizeHint):
    vtbl[].vtbl.minimumSizeHint = fcQTreeView_vtable_callback_minimumSizeHint
  if not isNil(vtbl[].sizeHint):
    vtbl[].vtbl.sizeHint = fcQTreeView_vtable_callback_sizeHint
  if not isNil(vtbl[].setupViewport):
    vtbl[].vtbl.setupViewport = fcQTreeView_vtable_callback_setupViewport
  if not isNil(vtbl[].wheelEvent):
    vtbl[].vtbl.wheelEvent = fcQTreeView_vtable_callback_wheelEvent
  if not isNil(vtbl[].contextMenuEvent):
    vtbl[].vtbl.contextMenuEvent = fcQTreeView_vtable_callback_contextMenuEvent
  if not isNil(vtbl[].initStyleOption):
    vtbl[].vtbl.initStyleOption = fcQTreeView_vtable_callback_initStyleOption
  if not isNil(vtbl[].devType):
    vtbl[].vtbl.devType = fcQTreeView_vtable_callback_devType
  if not isNil(vtbl[].setVisible):
    vtbl[].vtbl.setVisible = fcQTreeView_vtable_callback_setVisible
  if not isNil(vtbl[].heightForWidth):
    vtbl[].vtbl.heightForWidth = fcQTreeView_vtable_callback_heightForWidth
  if not isNil(vtbl[].hasHeightForWidth):
    vtbl[].vtbl.hasHeightForWidth = fcQTreeView_vtable_callback_hasHeightForWidth
  if not isNil(vtbl[].paintEngine):
    vtbl[].vtbl.paintEngine = fcQTreeView_vtable_callback_paintEngine
  if not isNil(vtbl[].keyReleaseEvent):
    vtbl[].vtbl.keyReleaseEvent = fcQTreeView_vtable_callback_keyReleaseEvent
  if not isNil(vtbl[].enterEvent):
    vtbl[].vtbl.enterEvent = fcQTreeView_vtable_callback_enterEvent
  if not isNil(vtbl[].leaveEvent):
    vtbl[].vtbl.leaveEvent = fcQTreeView_vtable_callback_leaveEvent
  if not isNil(vtbl[].moveEvent):
    vtbl[].vtbl.moveEvent = fcQTreeView_vtable_callback_moveEvent
  if not isNil(vtbl[].closeEvent):
    vtbl[].vtbl.closeEvent = fcQTreeView_vtable_callback_closeEvent
  if not isNil(vtbl[].tabletEvent):
    vtbl[].vtbl.tabletEvent = fcQTreeView_vtable_callback_tabletEvent
  if not isNil(vtbl[].actionEvent):
    vtbl[].vtbl.actionEvent = fcQTreeView_vtable_callback_actionEvent
  if not isNil(vtbl[].showEvent):
    vtbl[].vtbl.showEvent = fcQTreeView_vtable_callback_showEvent
  if not isNil(vtbl[].hideEvent):
    vtbl[].vtbl.hideEvent = fcQTreeView_vtable_callback_hideEvent
  if not isNil(vtbl[].nativeEvent):
    vtbl[].vtbl.nativeEvent = fcQTreeView_vtable_callback_nativeEvent
  if not isNil(vtbl[].metric):
    vtbl[].vtbl.metric = fcQTreeView_vtable_callback_metric
  if not isNil(vtbl[].initPainter):
    vtbl[].vtbl.initPainter = fcQTreeView_vtable_callback_initPainter
  if not isNil(vtbl[].redirected):
    vtbl[].vtbl.redirected = fcQTreeView_vtable_callback_redirected
  if not isNil(vtbl[].sharedPainter):
    vtbl[].vtbl.sharedPainter = fcQTreeView_vtable_callback_sharedPainter
  if not isNil(vtbl[].childEvent):
    vtbl[].vtbl.childEvent = fcQTreeView_vtable_callback_childEvent
  if not isNil(vtbl[].customEvent):
    vtbl[].vtbl.customEvent = fcQTreeView_vtable_callback_customEvent
  if not isNil(vtbl[].connectNotify):
    vtbl[].vtbl.connectNotify = fcQTreeView_vtable_callback_connectNotify
  if not isNil(vtbl[].disconnectNotify):
    vtbl[].vtbl.disconnectNotify = fcQTreeView_vtable_callback_disconnectNotify
  let tmp = gen_qtreeview_types.QTreeView(h: fcQTreeView_new2(addr(vtbl[].vtbl), csize_t(sizeof(pointer)), parent.h), owned: true)
  fcQTreeView_vdata(tmp.h)[] = addr(vtbl[])
  tmp
const cQTreeView_mvtbl = cQTreeViewVTable(
  destructor: proc(self: pointer) {.cdecl.} =
    let inst = cast[ptr typeof(VirtualQTreeView()[])](self.fcQTreeView_vdata()[])
    inst[].h = nil
    inst[].owned = false,

  metaObject: fcQTreeView_method_callback_metaObject,
  metacast: fcQTreeView_method_callback_metacast,
  metacall: fcQTreeView_method_callback_metacall,
  setModel: fcQTreeView_method_callback_setModel,
  setRootIndex: fcQTreeView_method_callback_setRootIndex,
  setSelectionModel: fcQTreeView_method_callback_setSelectionModel,
  keyboardSearch: fcQTreeView_method_callback_keyboardSearch,
  visualRect: fcQTreeView_method_callback_visualRect,
  scrollTo: fcQTreeView_method_callback_scrollTo,
  indexAt: fcQTreeView_method_callback_indexAt,
  doItemsLayout: fcQTreeView_method_callback_doItemsLayout,
  reset: fcQTreeView_method_callback_reset,
  dataChanged: fcQTreeView_method_callback_dataChanged,
  selectAll: fcQTreeView_method_callback_selectAll,
  verticalScrollbarValueChanged: fcQTreeView_method_callback_verticalScrollbarValueChanged,
  scrollContentsBy: fcQTreeView_method_callback_scrollContentsBy,
  rowsInserted: fcQTreeView_method_callback_rowsInserted,
  rowsAboutToBeRemoved: fcQTreeView_method_callback_rowsAboutToBeRemoved,
  moveCursor: fcQTreeView_method_callback_moveCursor,
  horizontalOffset: fcQTreeView_method_callback_horizontalOffset,
  verticalOffset: fcQTreeView_method_callback_verticalOffset,
  setSelection: fcQTreeView_method_callback_setSelection,
  visualRegionForSelection: fcQTreeView_method_callback_visualRegionForSelection,
  selectedIndexes: fcQTreeView_method_callback_selectedIndexes,
  changeEvent: fcQTreeView_method_callback_changeEvent,
  timerEvent: fcQTreeView_method_callback_timerEvent,
  paintEvent: fcQTreeView_method_callback_paintEvent,
  drawRow: fcQTreeView_method_callback_drawRow,
  drawBranches: fcQTreeView_method_callback_drawBranches,
  mousePressEvent: fcQTreeView_method_callback_mousePressEvent,
  mouseReleaseEvent: fcQTreeView_method_callback_mouseReleaseEvent,
  mouseDoubleClickEvent: fcQTreeView_method_callback_mouseDoubleClickEvent,
  mouseMoveEvent: fcQTreeView_method_callback_mouseMoveEvent,
  keyPressEvent: fcQTreeView_method_callback_keyPressEvent,
  dragMoveEvent: fcQTreeView_method_callback_dragMoveEvent,
  viewportEvent: fcQTreeView_method_callback_viewportEvent,
  updateGeometries: fcQTreeView_method_callback_updateGeometries,
  viewportSizeHint: fcQTreeView_method_callback_viewportSizeHint,
  sizeHintForColumn: fcQTreeView_method_callback_sizeHintForColumn,
  horizontalScrollbarAction: fcQTreeView_method_callback_horizontalScrollbarAction,
  isIndexHidden: fcQTreeView_method_callback_isIndexHidden,
  selectionChanged: fcQTreeView_method_callback_selectionChanged,
  currentChanged: fcQTreeView_method_callback_currentChanged,
  sizeHintForRow: fcQTreeView_method_callback_sizeHintForRow,
  itemDelegateForIndex: fcQTreeView_method_callback_itemDelegateForIndex,
  inputMethodQuery: fcQTreeView_method_callback_inputMethodQuery,
  updateEditorData: fcQTreeView_method_callback_updateEditorData,
  updateEditorGeometries: fcQTreeView_method_callback_updateEditorGeometries,
  verticalScrollbarAction: fcQTreeView_method_callback_verticalScrollbarAction,
  horizontalScrollbarValueChanged: fcQTreeView_method_callback_horizontalScrollbarValueChanged,
  closeEditor: fcQTreeView_method_callback_closeEditor,
  commitData: fcQTreeView_method_callback_commitData,
  editorDestroyed: fcQTreeView_method_callback_editorDestroyed,
  editIndexTriggerEvent: fcQTreeView_method_callback_editIndexTriggerEvent,
  selectionCommand: fcQTreeView_method_callback_selectionCommand,
  startDrag: fcQTreeView_method_callback_startDrag,
  initViewItemOption: fcQTreeView_method_callback_initViewItemOption,
  focusNextPrevChild: fcQTreeView_method_callback_focusNextPrevChild,
  event: fcQTreeView_method_callback_event,
  dragEnterEvent: fcQTreeView_method_callback_dragEnterEvent,
  dragLeaveEvent: fcQTreeView_method_callback_dragLeaveEvent,
  dropEvent: fcQTreeView_method_callback_dropEvent,
  focusInEvent: fcQTreeView_method_callback_focusInEvent,
  focusOutEvent: fcQTreeView_method_callback_focusOutEvent,
  resizeEvent: fcQTreeView_method_callback_resizeEvent,
  inputMethodEvent: fcQTreeView_method_callback_inputMethodEvent,
  eventFilter: fcQTreeView_method_callback_eventFilter,
  minimumSizeHint: fcQTreeView_method_callback_minimumSizeHint,
  sizeHint: fcQTreeView_method_callback_sizeHint,
  setupViewport: fcQTreeView_method_callback_setupViewport,
  wheelEvent: fcQTreeView_method_callback_wheelEvent,
  contextMenuEvent: fcQTreeView_method_callback_contextMenuEvent,
  initStyleOption: fcQTreeView_method_callback_initStyleOption,
  devType: fcQTreeView_method_callback_devType,
  setVisible: fcQTreeView_method_callback_setVisible,
  heightForWidth: fcQTreeView_method_callback_heightForWidth,
  hasHeightForWidth: fcQTreeView_method_callback_hasHeightForWidth,
  paintEngine: fcQTreeView_method_callback_paintEngine,
  keyReleaseEvent: fcQTreeView_method_callback_keyReleaseEvent,
  enterEvent: fcQTreeView_method_callback_enterEvent,
  leaveEvent: fcQTreeView_method_callback_leaveEvent,
  moveEvent: fcQTreeView_method_callback_moveEvent,
  closeEvent: fcQTreeView_method_callback_closeEvent,
  tabletEvent: fcQTreeView_method_callback_tabletEvent,
  actionEvent: fcQTreeView_method_callback_actionEvent,
  showEvent: fcQTreeView_method_callback_showEvent,
  hideEvent: fcQTreeView_method_callback_hideEvent,
  nativeEvent: fcQTreeView_method_callback_nativeEvent,
  metric: fcQTreeView_method_callback_metric,
  initPainter: fcQTreeView_method_callback_initPainter,
  redirected: fcQTreeView_method_callback_redirected,
  sharedPainter: fcQTreeView_method_callback_sharedPainter,
  childEvent: fcQTreeView_method_callback_childEvent,
  customEvent: fcQTreeView_method_callback_customEvent,
  connectNotify: fcQTreeView_method_callback_connectNotify,
  disconnectNotify: fcQTreeView_method_callback_disconnectNotify,
)
proc create*(T: type gen_qtreeview_types.QTreeView,
    inst: VirtualQTreeView) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTreeView_new(addr(cQTreeView_mvtbl), csize_t(sizeof(pointer)))
  fcQTreeView_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc create*(T: type gen_qtreeview_types.QTreeView,
    parent: gen_qwidget_types.QWidget,
    inst: VirtualQTreeView) =
  if inst[].h != nil: delete(move(inst[]))
  inst[].h = fcQTreeView_new2(addr(cQTreeView_mvtbl), csize_t(sizeof(pointer)), parent.h)
  fcQTreeView_vdata(inst[].h)[] = addr inst[]
  inst[].owned = true

proc staticMetaObject*(_: type gen_qtreeview_types.QTreeView): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQTreeView_staticMetaObject())
