#pragma once
#ifndef SEAQT_QTQUICK_GEN_QSGNODE_H
#define SEAQT_QTQUICK_GEN_QSGNODE_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
class QMatrix4x4;
class QRectF;
class QSGBasicGeometryNode;
class QSGClipNode;
class QSGGeometry;
class QSGGeometryNode;
class QSGNode;
class QSGNodeVisitor;
class QSGOpacityNode;
class QSGRootNode;
class QSGTransformNode;
#else
typedef struct QMatrix4x4 QMatrix4x4;
typedef struct QRectF QRectF;
typedef struct QSGBasicGeometryNode QSGBasicGeometryNode;
typedef struct QSGClipNode QSGClipNode;
typedef struct QSGGeometry QSGGeometry;
typedef struct QSGGeometryNode QSGGeometryNode;
typedef struct QSGNode QSGNode;
typedef struct QSGNodeVisitor QSGNodeVisitor;
typedef struct QSGOpacityNode QSGOpacityNode;
typedef struct QSGRootNode QSGRootNode;
typedef struct QSGTransformNode QSGTransformNode;
#endif

typedef struct VirtualQSGNode VirtualQSGNode;
typedef struct QSGNode_VTable{
	void (*destructor)(VirtualQSGNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGNode* self);
	void (*preprocess)(VirtualQSGNode* self);
}QSGNode_VTable;

void* QSGNode_vdata(VirtualQSGNode* self);
VirtualQSGNode* vdata_QSGNode(void* vdata);

VirtualQSGNode* QSGNode_new(const QSGNode_VTable* vtbl, size_t vdata);

QSGNode* QSGNode_parent(const QSGNode* self);
void QSGNode_removeChildNode(QSGNode* self, QSGNode* node);
void QSGNode_removeAllChildNodes(QSGNode* self);
void QSGNode_prependChildNode(QSGNode* self, QSGNode* node);
void QSGNode_appendChildNode(QSGNode* self, QSGNode* node);
void QSGNode_insertChildNodeBefore(QSGNode* self, QSGNode* node, QSGNode* before);
void QSGNode_insertChildNodeAfter(QSGNode* self, QSGNode* node, QSGNode* after);
void QSGNode_reparentChildNodesTo(QSGNode* self, QSGNode* newParent);
int QSGNode_childCount(const QSGNode* self);
QSGNode* QSGNode_childAtIndex(const QSGNode* self, int i);
QSGNode* QSGNode_firstChild(const QSGNode* self);
QSGNode* QSGNode_lastChild(const QSGNode* self);
QSGNode* QSGNode_nextSibling(const QSGNode* self);
QSGNode* QSGNode_previousSibling(const QSGNode* self);
int QSGNode_type(const QSGNode* self);
void QSGNode_clearDirty(QSGNode* self);
void QSGNode_markDirty(QSGNode* self, int bits);
int QSGNode_dirtyState(const QSGNode* self);
bool QSGNode_isSubtreeBlocked(const QSGNode* self);
int QSGNode_flags(const QSGNode* self);
void QSGNode_setFlag_QSGNode_Flag(QSGNode* self, int param1);
void QSGNode_setFlags_QSGNode_Flags(QSGNode* self, int param1);
void QSGNode_preprocess(QSGNode* self);
void QSGNode_setFlag_QSGNode_Flag_bool(QSGNode* self, int param1, bool param2);
void QSGNode_setFlags_QSGNode_Flags_bool(QSGNode* self, int param1, bool param2);

bool QSGNode_virtualbase_isSubtreeBlocked(const VirtualQSGNode* self);
void QSGNode_virtualbase_preprocess(VirtualQSGNode* self);

void QSGNode_delete(QSGNode* self);

void QSGBasicGeometryNode_virtbase(QSGBasicGeometryNode* src, QSGNode** outptr_QSGNode);
void QSGBasicGeometryNode_setGeometry(QSGBasicGeometryNode* self, QSGGeometry* geometry);
QSGGeometry* QSGBasicGeometryNode_geometry_const(const QSGBasicGeometryNode* self);
QSGGeometry* QSGBasicGeometryNode_geometry(QSGBasicGeometryNode* self);
QMatrix4x4* QSGBasicGeometryNode_matrix(const QSGBasicGeometryNode* self);
QSGClipNode* QSGBasicGeometryNode_clipList(const QSGBasicGeometryNode* self);
void QSGBasicGeometryNode_setRendererMatrix(QSGBasicGeometryNode* self, QMatrix4x4* m);
void QSGBasicGeometryNode_setRendererClipList(QSGBasicGeometryNode* self, QSGClipNode* c);

void QSGBasicGeometryNode_delete(QSGBasicGeometryNode* self);

typedef struct VirtualQSGGeometryNode VirtualQSGGeometryNode;
typedef struct QSGGeometryNode_VTable{
	void (*destructor)(VirtualQSGGeometryNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGGeometryNode* self);
	void (*preprocess)(VirtualQSGGeometryNode* self);
}QSGGeometryNode_VTable;

void* QSGGeometryNode_vdata(VirtualQSGGeometryNode* self);
VirtualQSGGeometryNode* vdata_QSGGeometryNode(void* vdata);

VirtualQSGGeometryNode* QSGGeometryNode_new(const QSGGeometryNode_VTable* vtbl, size_t vdata);

void QSGGeometryNode_virtbase(QSGGeometryNode* src, QSGBasicGeometryNode** outptr_QSGBasicGeometryNode);
void QSGGeometryNode_setRenderOrder(QSGGeometryNode* self, int order);
int QSGGeometryNode_renderOrder(const QSGGeometryNode* self);
void QSGGeometryNode_setInheritedOpacity(QSGGeometryNode* self, double opacity);
double QSGGeometryNode_inheritedOpacity(const QSGGeometryNode* self);

bool QSGGeometryNode_virtualbase_isSubtreeBlocked(const VirtualQSGGeometryNode* self);
void QSGGeometryNode_virtualbase_preprocess(VirtualQSGGeometryNode* self);

void QSGGeometryNode_delete(QSGGeometryNode* self);

typedef struct VirtualQSGClipNode VirtualQSGClipNode;
typedef struct QSGClipNode_VTable{
	void (*destructor)(VirtualQSGClipNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGClipNode* self);
	void (*preprocess)(VirtualQSGClipNode* self);
}QSGClipNode_VTable;

void* QSGClipNode_vdata(VirtualQSGClipNode* self);
VirtualQSGClipNode* vdata_QSGClipNode(void* vdata);

VirtualQSGClipNode* QSGClipNode_new(const QSGClipNode_VTable* vtbl, size_t vdata);

void QSGClipNode_virtbase(QSGClipNode* src, QSGBasicGeometryNode** outptr_QSGBasicGeometryNode);
void QSGClipNode_setIsRectangular(QSGClipNode* self, bool rectHint);
bool QSGClipNode_isRectangular(const QSGClipNode* self);
void QSGClipNode_setClipRect(QSGClipNode* self, QRectF* clipRect);
QRectF* QSGClipNode_clipRect(const QSGClipNode* self);

bool QSGClipNode_virtualbase_isSubtreeBlocked(const VirtualQSGClipNode* self);
void QSGClipNode_virtualbase_preprocess(VirtualQSGClipNode* self);

void QSGClipNode_delete(QSGClipNode* self);

typedef struct VirtualQSGTransformNode VirtualQSGTransformNode;
typedef struct QSGTransformNode_VTable{
	void (*destructor)(VirtualQSGTransformNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGTransformNode* self);
	void (*preprocess)(VirtualQSGTransformNode* self);
}QSGTransformNode_VTable;

void* QSGTransformNode_vdata(VirtualQSGTransformNode* self);
VirtualQSGTransformNode* vdata_QSGTransformNode(void* vdata);

VirtualQSGTransformNode* QSGTransformNode_new(const QSGTransformNode_VTable* vtbl, size_t vdata);

void QSGTransformNode_virtbase(QSGTransformNode* src, QSGNode** outptr_QSGNode);
void QSGTransformNode_setMatrix(QSGTransformNode* self, QMatrix4x4* matrix);
QMatrix4x4* QSGTransformNode_matrix(const QSGTransformNode* self);
void QSGTransformNode_setCombinedMatrix(QSGTransformNode* self, QMatrix4x4* matrix);
QMatrix4x4* QSGTransformNode_combinedMatrix(const QSGTransformNode* self);

bool QSGTransformNode_virtualbase_isSubtreeBlocked(const VirtualQSGTransformNode* self);
void QSGTransformNode_virtualbase_preprocess(VirtualQSGTransformNode* self);

void QSGTransformNode_delete(QSGTransformNode* self);

typedef struct VirtualQSGRootNode VirtualQSGRootNode;
typedef struct QSGRootNode_VTable{
	void (*destructor)(VirtualQSGRootNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGRootNode* self);
	void (*preprocess)(VirtualQSGRootNode* self);
}QSGRootNode_VTable;

void* QSGRootNode_vdata(VirtualQSGRootNode* self);
VirtualQSGRootNode* vdata_QSGRootNode(void* vdata);

VirtualQSGRootNode* QSGRootNode_new(const QSGRootNode_VTable* vtbl, size_t vdata);

void QSGRootNode_virtbase(QSGRootNode* src, QSGNode** outptr_QSGNode);
bool QSGRootNode_virtualbase_isSubtreeBlocked(const VirtualQSGRootNode* self);
void QSGRootNode_virtualbase_preprocess(VirtualQSGRootNode* self);

void QSGRootNode_delete(QSGRootNode* self);

typedef struct VirtualQSGOpacityNode VirtualQSGOpacityNode;
typedef struct QSGOpacityNode_VTable{
	void (*destructor)(VirtualQSGOpacityNode* self);
	bool (*isSubtreeBlocked)(const VirtualQSGOpacityNode* self);
	void (*preprocess)(VirtualQSGOpacityNode* self);
}QSGOpacityNode_VTable;

void* QSGOpacityNode_vdata(VirtualQSGOpacityNode* self);
VirtualQSGOpacityNode* vdata_QSGOpacityNode(void* vdata);

VirtualQSGOpacityNode* QSGOpacityNode_new(const QSGOpacityNode_VTable* vtbl, size_t vdata);

void QSGOpacityNode_virtbase(QSGOpacityNode* src, QSGNode** outptr_QSGNode);
void QSGOpacityNode_setOpacity(QSGOpacityNode* self, double opacity);
double QSGOpacityNode_opacity(const QSGOpacityNode* self);
void QSGOpacityNode_setCombinedOpacity(QSGOpacityNode* self, double opacity);
double QSGOpacityNode_combinedOpacity(const QSGOpacityNode* self);
bool QSGOpacityNode_isSubtreeBlocked(const QSGOpacityNode* self);

bool QSGOpacityNode_virtualbase_isSubtreeBlocked(const VirtualQSGOpacityNode* self);
void QSGOpacityNode_virtualbase_preprocess(VirtualQSGOpacityNode* self);

void QSGOpacityNode_delete(QSGOpacityNode* self);

typedef struct VirtualQSGNodeVisitor VirtualQSGNodeVisitor;
typedef struct QSGNodeVisitor_VTable{
	void (*destructor)(VirtualQSGNodeVisitor* self);
	void (*enterTransformNode)(VirtualQSGNodeVisitor* self, QSGTransformNode* param1);
	void (*leaveTransformNode)(VirtualQSGNodeVisitor* self, QSGTransformNode* param1);
	void (*enterClipNode)(VirtualQSGNodeVisitor* self, QSGClipNode* param1);
	void (*leaveClipNode)(VirtualQSGNodeVisitor* self, QSGClipNode* param1);
	void (*enterGeometryNode)(VirtualQSGNodeVisitor* self, QSGGeometryNode* param1);
	void (*leaveGeometryNode)(VirtualQSGNodeVisitor* self, QSGGeometryNode* param1);
	void (*enterOpacityNode)(VirtualQSGNodeVisitor* self, QSGOpacityNode* param1);
	void (*leaveOpacityNode)(VirtualQSGNodeVisitor* self, QSGOpacityNode* param1);
	void (*visitNode)(VirtualQSGNodeVisitor* self, QSGNode* n);
	void (*visitChildren)(VirtualQSGNodeVisitor* self, QSGNode* n);
}QSGNodeVisitor_VTable;

void* QSGNodeVisitor_vdata(VirtualQSGNodeVisitor* self);
VirtualQSGNodeVisitor* vdata_QSGNodeVisitor(void* vdata);

VirtualQSGNodeVisitor* QSGNodeVisitor_new(const QSGNodeVisitor_VTable* vtbl, size_t vdata);

void QSGNodeVisitor_enterTransformNode(QSGNodeVisitor* self, QSGTransformNode* param1);
void QSGNodeVisitor_leaveTransformNode(QSGNodeVisitor* self, QSGTransformNode* param1);
void QSGNodeVisitor_enterClipNode(QSGNodeVisitor* self, QSGClipNode* param1);
void QSGNodeVisitor_leaveClipNode(QSGNodeVisitor* self, QSGClipNode* param1);
void QSGNodeVisitor_enterGeometryNode(QSGNodeVisitor* self, QSGGeometryNode* param1);
void QSGNodeVisitor_leaveGeometryNode(QSGNodeVisitor* self, QSGGeometryNode* param1);
void QSGNodeVisitor_enterOpacityNode(QSGNodeVisitor* self, QSGOpacityNode* param1);
void QSGNodeVisitor_leaveOpacityNode(QSGNodeVisitor* self, QSGOpacityNode* param1);
void QSGNodeVisitor_visitNode(QSGNodeVisitor* self, QSGNode* n);
void QSGNodeVisitor_visitChildren(QSGNodeVisitor* self, QSGNode* n);
void QSGNodeVisitor_operatorAssign(QSGNodeVisitor* self, QSGNodeVisitor* from);

void QSGNodeVisitor_virtualbase_enterTransformNode(VirtualQSGNodeVisitor* self, QSGTransformNode* param1);
void QSGNodeVisitor_virtualbase_leaveTransformNode(VirtualQSGNodeVisitor* self, QSGTransformNode* param1);
void QSGNodeVisitor_virtualbase_enterClipNode(VirtualQSGNodeVisitor* self, QSGClipNode* param1);
void QSGNodeVisitor_virtualbase_leaveClipNode(VirtualQSGNodeVisitor* self, QSGClipNode* param1);
void QSGNodeVisitor_virtualbase_enterGeometryNode(VirtualQSGNodeVisitor* self, QSGGeometryNode* param1);
void QSGNodeVisitor_virtualbase_leaveGeometryNode(VirtualQSGNodeVisitor* self, QSGGeometryNode* param1);
void QSGNodeVisitor_virtualbase_enterOpacityNode(VirtualQSGNodeVisitor* self, QSGOpacityNode* param1);
void QSGNodeVisitor_virtualbase_leaveOpacityNode(VirtualQSGNodeVisitor* self, QSGOpacityNode* param1);
void QSGNodeVisitor_virtualbase_visitNode(VirtualQSGNodeVisitor* self, QSGNode* n);
void QSGNodeVisitor_virtualbase_visitChildren(VirtualQSGNodeVisitor* self, QSGNode* n);

void QSGNodeVisitor_delete(QSGNodeVisitor* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
