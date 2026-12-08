#pragma once
#ifndef SEAQT_QTQML_GEN_QQML_H
#define SEAQT_QTQML_GEN_QQML_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
class QChildEvent;
class QEvent;
class QMetaMethod;
class QMetaObject;
class QObject;
class QQmlTypeNotAvailable;
class QTimerEvent;
#else
typedef struct QChildEvent QChildEvent;
typedef struct QEvent QEvent;
typedef struct QMetaMethod QMetaMethod;
typedef struct QMetaObject QMetaObject;
typedef struct QObject QObject;
typedef struct QQmlTypeNotAvailable QQmlTypeNotAvailable;
typedef struct QTimerEvent QTimerEvent;
#endif

typedef struct VirtualQQmlTypeNotAvailable VirtualQQmlTypeNotAvailable;
typedef struct QQmlTypeNotAvailable_VTable{
	void (*destructor)(VirtualQQmlTypeNotAvailable* self);
	QMetaObject* (*metaObject)(const VirtualQQmlTypeNotAvailable* self);
	void* (*metacast)(VirtualQQmlTypeNotAvailable* self, const char* param1);
	int (*metacall)(VirtualQQmlTypeNotAvailable* self, int param1, int param2, void** param3);
	bool (*event)(VirtualQQmlTypeNotAvailable* self, QEvent* event);
	bool (*eventFilter)(VirtualQQmlTypeNotAvailable* self, QObject* watched, QEvent* event);
	void (*timerEvent)(VirtualQQmlTypeNotAvailable* self, QTimerEvent* event);
	void (*childEvent)(VirtualQQmlTypeNotAvailable* self, QChildEvent* event);
	void (*customEvent)(VirtualQQmlTypeNotAvailable* self, QEvent* event);
	void (*connectNotify)(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);
	void (*disconnectNotify)(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);
}QQmlTypeNotAvailable_VTable;

void* QQmlTypeNotAvailable_vdata(VirtualQQmlTypeNotAvailable* self);
VirtualQQmlTypeNotAvailable* vdata_QQmlTypeNotAvailable(void* vdata);

VirtualQQmlTypeNotAvailable* QQmlTypeNotAvailable_new(const QQmlTypeNotAvailable_VTable* vtbl, size_t vdata);

void QQmlTypeNotAvailable_virtbase(QQmlTypeNotAvailable* src, QObject** outptr_QObject);
QMetaObject* QQmlTypeNotAvailable_metaObject(const QQmlTypeNotAvailable* self);
void* QQmlTypeNotAvailable_metacast(QQmlTypeNotAvailable* self, const char* param1);
int QQmlTypeNotAvailable_metacall(QQmlTypeNotAvailable* self, int param1, int param2, void** param3);
struct seaqt_string QQmlTypeNotAvailable_tr_s(const char* s);
struct seaqt_string QQmlTypeNotAvailable_tr_s_c(const char* s, const char* c);
struct seaqt_string QQmlTypeNotAvailable_tr_s_c_n(const char* s, const char* c, int n);

QMetaObject* QQmlTypeNotAvailable_virtualbase_metaObject(const VirtualQQmlTypeNotAvailable* self);
void* QQmlTypeNotAvailable_virtualbase_metacast(VirtualQQmlTypeNotAvailable* self, const char* param1);
int QQmlTypeNotAvailable_virtualbase_metacall(VirtualQQmlTypeNotAvailable* self, int param1, int param2, void** param3);
bool QQmlTypeNotAvailable_virtualbase_event(VirtualQQmlTypeNotAvailable* self, QEvent* event);
bool QQmlTypeNotAvailable_virtualbase_eventFilter(VirtualQQmlTypeNotAvailable* self, QObject* watched, QEvent* event);
void QQmlTypeNotAvailable_virtualbase_timerEvent(VirtualQQmlTypeNotAvailable* self, QTimerEvent* event);
void QQmlTypeNotAvailable_virtualbase_childEvent(VirtualQQmlTypeNotAvailable* self, QChildEvent* event);
void QQmlTypeNotAvailable_virtualbase_customEvent(VirtualQQmlTypeNotAvailable* self, QEvent* event);
void QQmlTypeNotAvailable_virtualbase_connectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);
void QQmlTypeNotAvailable_virtualbase_disconnectNotify(VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);

QObject* QQmlTypeNotAvailable_protectedbase_sender(const VirtualQQmlTypeNotAvailable* self);
int QQmlTypeNotAvailable_protectedbase_senderSignalIndex(const VirtualQQmlTypeNotAvailable* self);
int QQmlTypeNotAvailable_protectedbase_receivers(const VirtualQQmlTypeNotAvailable* self, const char* signal);
bool QQmlTypeNotAvailable_protectedbase_isSignalConnected(const VirtualQQmlTypeNotAvailable* self, QMetaMethod* signal);

const QMetaObject* QQmlTypeNotAvailable_staticMetaObject();
void QQmlTypeNotAvailable_delete(QQmlTypeNotAvailable* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
