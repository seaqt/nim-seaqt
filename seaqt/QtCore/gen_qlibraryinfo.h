#pragma once
#ifndef SEAQT_QTCORE_GEN_QLIBRARYINFO_H
#define SEAQT_QTCORE_GEN_QLIBRARYINFO_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
class QLibraryInfo;
class QMetaObject;
class QVersionNumber;
#else
typedef struct QLibraryInfo QLibraryInfo;
typedef struct QMetaObject QMetaObject;
typedef struct QVersionNumber QVersionNumber;
#endif

const char* QLibraryInfo_build();
bool QLibraryInfo_isDebugBuild();
bool QLibraryInfo_isSharedBuild();
QVersionNumber* QLibraryInfo_version();
struct seaqt_string QLibraryInfo_path(int p);
struct seaqt_array /* of struct seaqt_string */  QLibraryInfo_paths(int p);
struct seaqt_string QLibraryInfo_location(int location);
struct seaqt_array /* of struct seaqt_string */  QLibraryInfo_platformPluginArguments(struct seaqt_string platformName);

const QMetaObject* QLibraryInfo_staticMetaObject();
void QLibraryInfo_delete(QLibraryInfo* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
