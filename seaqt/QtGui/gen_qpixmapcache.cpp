#include <QPixmap>
#include <QPixmapCache>
#define WORKAROUND_INNER_CLASS_DEFINITION_QPixmapCache__Key
#include <QString>
#include <QByteArray>
#include <cstring>
#include <qpixmapcache.h>
#include "gen_qpixmapcache.h"

#ifndef SEAQT_ALIGNED_SIZEOF
#define SEAQT_ALIGNED_SIZEOF 1
#include <cstddef>
#include <new>
template<typename T>
static constexpr std::size_t seaqt_aligned_sizeof() {
	constexpr auto alignment = sizeof(std::max_align_t);
	return (sizeof(T) + alignment - 1) & ~(alignment - 1);
}
#endif

int QPixmapCache_cacheLimit() {
	return QPixmapCache::cacheLimit();
}

void QPixmapCache_setCacheLimit(int cacheLimit) {
	QPixmapCache::setCacheLimit(static_cast<int>(cacheLimit));
}

QPixmap* QPixmapCache_find_cQString(struct seaqt_string key) {
	QString key_QString = QString::fromUtf8(key.data, key.len);
	return QPixmapCache::find(key_QString);
}

bool QPixmapCache_find_cQString_QPixmap(struct seaqt_string key, QPixmap* pixmap) {
	QString key_QString = QString::fromUtf8(key.data, key.len);
	return QPixmapCache::find(key_QString, *pixmap);
}

bool QPixmapCache_find_cQString_pQPixmap(struct seaqt_string key, QPixmap* pixmap) {
	QString key_QString = QString::fromUtf8(key.data, key.len);
	return QPixmapCache::find(key_QString, pixmap);
}

bool QPixmapCache_find_cQPixmapCache_Key_pQPixmap(QPixmapCache__Key* key, QPixmap* pixmap) {
	return QPixmapCache::find(*key, pixmap);
}

bool QPixmapCache_insert_key_pixmap(struct seaqt_string key, QPixmap* pixmap) {
	QString key_QString = QString::fromUtf8(key.data, key.len);
	return QPixmapCache::insert(key_QString, *pixmap);
}

QPixmapCache__Key* QPixmapCache_insert_pixmap(QPixmap* pixmap) {
	return new QPixmapCache::Key(QPixmapCache::insert(*pixmap));
}

bool QPixmapCache_replace(QPixmapCache__Key* key, QPixmap* pixmap) {
	return QPixmapCache::replace(*key, *pixmap);
}

void QPixmapCache_remove_QString(struct seaqt_string key) {
	QString key_QString = QString::fromUtf8(key.data, key.len);
	QPixmapCache::remove(key_QString);
}

void QPixmapCache_remove_QPixmapCache_Key(QPixmapCache__Key* key) {
	QPixmapCache::remove(*key);
}

void QPixmapCache_clear() {
	QPixmapCache::clear();
}

void QPixmapCache_delete(QPixmapCache* self) {
	delete self;
}

QPixmapCache__Key* QPixmapCache__Key_new() {
	return new (std::nothrow) QPixmapCache__Key();
}

QPixmapCache__Key* QPixmapCache__Key_new_from(QPixmapCache__Key* from) {
	return new (std::nothrow) QPixmapCache__Key(*from);
}

bool QPixmapCache__Key_operatorEqual(const QPixmapCache__Key* self, QPixmapCache__Key* key) {
	return (*self == *key);
}

bool QPixmapCache__Key_operatorNotEqual(const QPixmapCache__Key* self, QPixmapCache__Key* key) {
	return (*self != *key);
}

void QPixmapCache__Key_operatorAssign(QPixmapCache__Key* self, QPixmapCache__Key* from) {
	self->operator=(*from);
}

void QPixmapCache__Key_swap(QPixmapCache__Key* self, QPixmapCache__Key* other) {
	self->swap(*other);
}

bool QPixmapCache__Key_isValid(const QPixmapCache__Key* self) {
	return self->isValid();
}

void QPixmapCache__Key_delete(QPixmapCache__Key* self) {
	delete self;
}

