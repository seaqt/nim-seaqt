#pragma once
#ifndef SEAQT_QTWEBKIT_GEN_QWEBPLUGINFACTORY_H
#define SEAQT_QTWEBKIT_GEN_QWEBPLUGINFACTORY_H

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
class QTimerEvent;
class QUrl;
class QWebPluginFactory;
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPluginFactory__ExtensionOption)
typedef QWebPluginFactory::ExtensionOption QWebPluginFactory__ExtensionOption;
#else
class QWebPluginFactory__ExtensionOption;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPluginFactory__ExtensionReturn)
typedef QWebPluginFactory::ExtensionReturn QWebPluginFactory__ExtensionReturn;
#else
class QWebPluginFactory__ExtensionReturn;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPluginFactory__MimeType)
typedef QWebPluginFactory::MimeType QWebPluginFactory__MimeType;
#else
class QWebPluginFactory__MimeType;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPluginFactory__Plugin)
typedef QWebPluginFactory::Plugin QWebPluginFactory__Plugin;
#else
class QWebPluginFactory__Plugin;
#endif
#else
typedef struct QChildEvent QChildEvent;
typedef struct QEvent QEvent;
typedef struct QMetaMethod QMetaMethod;
typedef struct QMetaObject QMetaObject;
typedef struct QObject QObject;
typedef struct QTimerEvent QTimerEvent;
typedef struct QUrl QUrl;
typedef struct QWebPluginFactory QWebPluginFactory;
typedef struct QWebPluginFactory__ExtensionOption QWebPluginFactory__ExtensionOption;
typedef struct QWebPluginFactory__ExtensionReturn QWebPluginFactory__ExtensionReturn;
typedef struct QWebPluginFactory__MimeType QWebPluginFactory__MimeType;
typedef struct QWebPluginFactory__Plugin QWebPluginFactory__Plugin;
#endif

typedef struct VirtualQWebPluginFactory VirtualQWebPluginFactory;
typedef struct QWebPluginFactory_VTable{
	void (*destructor)(VirtualQWebPluginFactory* self);
	QMetaObject* (*metaObject)(const VirtualQWebPluginFactory* self);
	void* (*metacast)(VirtualQWebPluginFactory* self, const char* param1);
	int (*metacall)(VirtualQWebPluginFactory* self, int param1, int param2, void** param3);
	struct seaqt_array /* of QWebPluginFactory__Plugin* */  (*plugins)(const VirtualQWebPluginFactory* self);
	void (*refreshPlugins)(VirtualQWebPluginFactory* self);
	QObject* (*create)(const VirtualQWebPluginFactory* self, struct seaqt_string mimeType, QUrl* param2, struct seaqt_array /* of struct seaqt_string */  argumentNames, struct seaqt_array /* of struct seaqt_string */  argumentValues);
	bool (*extension)(VirtualQWebPluginFactory* self, int extension, QWebPluginFactory__ExtensionOption* option, QWebPluginFactory__ExtensionReturn* output);
	bool (*supportsExtension)(const VirtualQWebPluginFactory* self, int extension);
	bool (*event)(VirtualQWebPluginFactory* self, QEvent* event);
	bool (*eventFilter)(VirtualQWebPluginFactory* self, QObject* watched, QEvent* event);
	void (*timerEvent)(VirtualQWebPluginFactory* self, QTimerEvent* event);
	void (*childEvent)(VirtualQWebPluginFactory* self, QChildEvent* event);
	void (*customEvent)(VirtualQWebPluginFactory* self, QEvent* event);
	void (*connectNotify)(VirtualQWebPluginFactory* self, QMetaMethod* signal);
	void (*disconnectNotify)(VirtualQWebPluginFactory* self, QMetaMethod* signal);
}QWebPluginFactory_VTable;

void* QWebPluginFactory_vdata(VirtualQWebPluginFactory* self);
VirtualQWebPluginFactory* vdata_QWebPluginFactory(void* vdata);

VirtualQWebPluginFactory* QWebPluginFactory_new(const QWebPluginFactory_VTable* vtbl, size_t vdata);
VirtualQWebPluginFactory* QWebPluginFactory_new_parent(const QWebPluginFactory_VTable* vtbl, size_t vdata, QObject* parent);

void QWebPluginFactory_virtbase(QWebPluginFactory* src, QObject** outptr_QObject);
QMetaObject* QWebPluginFactory_metaObject(const QWebPluginFactory* self);
void* QWebPluginFactory_metacast(QWebPluginFactory* self, const char* param1);
int QWebPluginFactory_metacall(QWebPluginFactory* self, int param1, int param2, void** param3);
struct seaqt_string QWebPluginFactory_tr_s(const char* s);
struct seaqt_string QWebPluginFactory_trUtf8_s(const char* s);
struct seaqt_array /* of QWebPluginFactory__Plugin* */  QWebPluginFactory_plugins(const QWebPluginFactory* self);
void QWebPluginFactory_refreshPlugins(QWebPluginFactory* self);
QObject* QWebPluginFactory_create(const QWebPluginFactory* self, struct seaqt_string mimeType, QUrl* param2, struct seaqt_array /* of struct seaqt_string */  argumentNames, struct seaqt_array /* of struct seaqt_string */  argumentValues);
bool QWebPluginFactory_extension(QWebPluginFactory* self, int extension, QWebPluginFactory__ExtensionOption* option, QWebPluginFactory__ExtensionReturn* output);
bool QWebPluginFactory_supportsExtension(const QWebPluginFactory* self, int extension);
struct seaqt_string QWebPluginFactory_tr_s_c(const char* s, const char* c);
struct seaqt_string QWebPluginFactory_tr_s_c_n(const char* s, const char* c, int n);
struct seaqt_string QWebPluginFactory_trUtf8_s_c(const char* s, const char* c);
struct seaqt_string QWebPluginFactory_trUtf8_s_c_n(const char* s, const char* c, int n);

QMetaObject* QWebPluginFactory_virtualbase_metaObject(const VirtualQWebPluginFactory* self);
void* QWebPluginFactory_virtualbase_metacast(VirtualQWebPluginFactory* self, const char* param1);
int QWebPluginFactory_virtualbase_metacall(VirtualQWebPluginFactory* self, int param1, int param2, void** param3);
struct seaqt_array /* of QWebPluginFactory__Plugin* */  QWebPluginFactory_virtualbase_plugins(const VirtualQWebPluginFactory* self);
void QWebPluginFactory_virtualbase_refreshPlugins(VirtualQWebPluginFactory* self);
QObject* QWebPluginFactory_virtualbase_create(const VirtualQWebPluginFactory* self, struct seaqt_string mimeType, QUrl* param2, struct seaqt_array /* of struct seaqt_string */  argumentNames, struct seaqt_array /* of struct seaqt_string */  argumentValues);
bool QWebPluginFactory_virtualbase_extension(VirtualQWebPluginFactory* self, int extension, QWebPluginFactory__ExtensionOption* option, QWebPluginFactory__ExtensionReturn* output);
bool QWebPluginFactory_virtualbase_supportsExtension(const VirtualQWebPluginFactory* self, int extension);
bool QWebPluginFactory_virtualbase_event(VirtualQWebPluginFactory* self, QEvent* event);
bool QWebPluginFactory_virtualbase_eventFilter(VirtualQWebPluginFactory* self, QObject* watched, QEvent* event);
void QWebPluginFactory_virtualbase_timerEvent(VirtualQWebPluginFactory* self, QTimerEvent* event);
void QWebPluginFactory_virtualbase_childEvent(VirtualQWebPluginFactory* self, QChildEvent* event);
void QWebPluginFactory_virtualbase_customEvent(VirtualQWebPluginFactory* self, QEvent* event);
void QWebPluginFactory_virtualbase_connectNotify(VirtualQWebPluginFactory* self, QMetaMethod* signal);
void QWebPluginFactory_virtualbase_disconnectNotify(VirtualQWebPluginFactory* self, QMetaMethod* signal);

QObject* QWebPluginFactory_protectedbase_sender(const VirtualQWebPluginFactory* self);
int QWebPluginFactory_protectedbase_senderSignalIndex(const VirtualQWebPluginFactory* self);
int QWebPluginFactory_protectedbase_receivers(const VirtualQWebPluginFactory* self, const char* signal);
bool QWebPluginFactory_protectedbase_isSignalConnected(const VirtualQWebPluginFactory* self, QMetaMethod* signal);

const QMetaObject* QWebPluginFactory_staticMetaObject();
void QWebPluginFactory_delete(QWebPluginFactory* self);

QWebPluginFactory__MimeType* QWebPluginFactory__MimeType_new_from(QWebPluginFactory__MimeType* from);
QWebPluginFactory__MimeType* QWebPluginFactory__MimeType_new();

struct seaqt_string QWebPluginFactory__MimeType_name(const QWebPluginFactory__MimeType* self);
void QWebPluginFactory__MimeType_setName(QWebPluginFactory__MimeType* self, struct seaqt_string name);
struct seaqt_string QWebPluginFactory__MimeType_description(const QWebPluginFactory__MimeType* self);
void QWebPluginFactory__MimeType_setDescription(QWebPluginFactory__MimeType* self, struct seaqt_string description);
struct seaqt_array /* of struct seaqt_string */  QWebPluginFactory__MimeType_fileExtensions(const QWebPluginFactory__MimeType* self);
void QWebPluginFactory__MimeType_setFileExtensions(QWebPluginFactory__MimeType* self, struct seaqt_array /* of struct seaqt_string */  fileExtensions);
bool QWebPluginFactory__MimeType_operatorEqual(const QWebPluginFactory__MimeType* self, QWebPluginFactory__MimeType* other);
bool QWebPluginFactory__MimeType_operatorNotEqual(const QWebPluginFactory__MimeType* self, QWebPluginFactory__MimeType* other);
void QWebPluginFactory__MimeType_operatorAssign(QWebPluginFactory__MimeType* self, QWebPluginFactory__MimeType* from);

void QWebPluginFactory__MimeType_delete(QWebPluginFactory__MimeType* self);

QWebPluginFactory__Plugin* QWebPluginFactory__Plugin_new_from(QWebPluginFactory__Plugin* from);
QWebPluginFactory__Plugin* QWebPluginFactory__Plugin_new();

struct seaqt_string QWebPluginFactory__Plugin_name(const QWebPluginFactory__Plugin* self);
void QWebPluginFactory__Plugin_setName(QWebPluginFactory__Plugin* self, struct seaqt_string name);
struct seaqt_string QWebPluginFactory__Plugin_description(const QWebPluginFactory__Plugin* self);
void QWebPluginFactory__Plugin_setDescription(QWebPluginFactory__Plugin* self, struct seaqt_string description);
struct seaqt_array /* of QWebPluginFactory__MimeType* */  QWebPluginFactory__Plugin_mimeTypes(const QWebPluginFactory__Plugin* self);
void QWebPluginFactory__Plugin_setMimeTypes(QWebPluginFactory__Plugin* self, struct seaqt_array /* of QWebPluginFactory__MimeType* */  mimeTypes);
void QWebPluginFactory__Plugin_operatorAssign(QWebPluginFactory__Plugin* self, QWebPluginFactory__Plugin* from);

void QWebPluginFactory__Plugin_delete(QWebPluginFactory__Plugin* self);

void QWebPluginFactory__ExtensionOption_delete(QWebPluginFactory__ExtensionOption* self);

void QWebPluginFactory__ExtensionReturn_delete(QWebPluginFactory__ExtensionReturn* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
