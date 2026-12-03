#include <QBasicMutex>
#include <QMutex>
#include <QMutexLocker>
#include <QRecursiveMutex>
#include <qmutex.h>
#include "gen_qmutex.h"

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

QBasicMutex* QBasicMutex_new() {
	return new (std::nothrow) QBasicMutex();
}

void QBasicMutex_lock(QBasicMutex* self) {
	self->lock();
}

void QBasicMutex_unlock(QBasicMutex* self) {
	self->unlock();
}

bool QBasicMutex_tryLock(QBasicMutex* self) {
	return self->tryLock();
}

bool QBasicMutex_try_lock(QBasicMutex* self) {
	return self->try_lock();
}

bool QBasicMutex_isRecursive(QBasicMutex* self) {
	return self->isRecursive();
}

bool QBasicMutex_isRecursive_const(const QBasicMutex* self) {
	return self->isRecursive();
}

void QBasicMutex_delete(QBasicMutex* self) {
	delete self;
}

QMutex* QMutex_new() {
	return new (std::nothrow) QMutex();
}

QMutex* QMutex_new_mode(int mode) {
	return new (std::nothrow) QMutex(static_cast<QMutex::RecursionMode>(mode));
}

void QMutex_virtbase(QMutex* src, QBasicMutex** outptr_QBasicMutex) {
	*outptr_QBasicMutex = static_cast<QBasicMutex*>(src);
}

void QMutex_lock(QMutex* self) {
	self->lock();
}

bool QMutex_tryLock(QMutex* self) {
	return self->tryLock();
}

void QMutex_unlock(QMutex* self) {
	self->unlock();
}

bool QMutex_try_lock(QMutex* self) {
	return self->try_lock();
}

bool QMutex_isRecursive(const QMutex* self) {
	return self->isRecursive();
}

bool QMutex_tryLock_timeout(QMutex* self, int timeout) {
	return self->tryLock(static_cast<int>(timeout));
}

void QMutex_delete(QMutex* self) {
	delete self;
}

QRecursiveMutex* QRecursiveMutex_new() {
	return new (std::nothrow) QRecursiveMutex();
}

void QRecursiveMutex_delete(QRecursiveMutex* self) {
	delete self;
}

QMutexLocker* QMutexLocker_new_QBasicMutex(QBasicMutex* m) {
	return new (std::nothrow) QMutexLocker(m);
}

QMutexLocker* QMutexLocker_new_QRecursiveMutex(QRecursiveMutex* m) {
	return new (std::nothrow) QMutexLocker(m);
}

void QMutexLocker_unlock(QMutexLocker* self) {
	self->unlock();
}

void QMutexLocker_relock(QMutexLocker* self) {
	self->relock();
}

QMutex* QMutexLocker_mutex(const QMutexLocker* self) {
	return self->mutex();
}

void QMutexLocker_delete(QMutexLocker* self) {
	delete self;
}

