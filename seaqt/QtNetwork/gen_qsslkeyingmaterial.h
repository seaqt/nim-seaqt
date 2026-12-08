#pragma once
#ifndef SEAQT_QTNETWORK_GEN_QSSLKEYINGMATERIAL_H
#define SEAQT_QTNETWORK_GEN_QSSLKEYINGMATERIAL_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
class QSslKeyingMaterial;
#else
typedef struct QSslKeyingMaterial QSslKeyingMaterial;
#endif

QSslKeyingMaterial* QSslKeyingMaterial_new();
QSslKeyingMaterial* QSslKeyingMaterial_new_label_size(struct seaqt_string label, ptrdiff_t size);
QSslKeyingMaterial* QSslKeyingMaterial_new_label_size_context(struct seaqt_string label, ptrdiff_t size, struct seaqt_string context);
QSslKeyingMaterial* QSslKeyingMaterial_new_from(QSslKeyingMaterial* from);

void QSslKeyingMaterial_operatorAssign(QSslKeyingMaterial* self, QSslKeyingMaterial* from);
bool QSslKeyingMaterial_isValid(const QSslKeyingMaterial* self);
struct seaqt_string QSslKeyingMaterial_label(const QSslKeyingMaterial* self);
struct seaqt_string QSslKeyingMaterial_context(const QSslKeyingMaterial* self);
struct seaqt_string QSslKeyingMaterial_value(const QSslKeyingMaterial* self);
ptrdiff_t QSslKeyingMaterial_requestedSize(const QSslKeyingMaterial* self);
QSslKeyingMaterial* QSslKeyingMaterial_clone(const QSslKeyingMaterial* self);
void QSslKeyingMaterial_swap(QSslKeyingMaterial* self, QSslKeyingMaterial* other);

void QSslKeyingMaterial_delete(QSslKeyingMaterial* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
