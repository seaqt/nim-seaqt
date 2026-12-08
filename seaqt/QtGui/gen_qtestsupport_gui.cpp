#include <QEventPoint>
#include <QPoint>
#include <QPointF>
#define WORKAROUND_INNER_CLASS_DEFINITION_QTest__QTouchEventSequence
#include <QWindow>
#include <qtestsupport_gui.h>
#include "gen_qtestsupport_gui.h"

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

QTest__QTouchEventSequence* QTest__QTouchEventSequence_press_touchId_pt(QTest__QTouchEventSequence* self, int touchId, QPoint* pt) {
	QTest::QTouchEventSequence& _ret = self->press(static_cast<int>(touchId), *pt);
	// Cast returned reference into pointer
	return &_ret;
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_move_touchId_pt(QTest__QTouchEventSequence* self, int touchId, QPoint* pt) {
	QTest::QTouchEventSequence& _ret = self->move(static_cast<int>(touchId), *pt);
	// Cast returned reference into pointer
	return &_ret;
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_release_touchId_pt(QTest__QTouchEventSequence* self, int touchId, QPoint* pt) {
	QTest::QTouchEventSequence& _ret = self->release(static_cast<int>(touchId), *pt);
	// Cast returned reference into pointer
	return &_ret;
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_stationary(QTest__QTouchEventSequence* self, int touchId) {
	QTest::QTouchEventSequence& _ret = self->stationary(static_cast<int>(touchId));
	// Cast returned reference into pointer
	return &_ret;
}

bool QTest__QTouchEventSequence_commit(QTest__QTouchEventSequence* self, bool processEvents) {
	return self->commit(processEvents);
}

bool QTest__QTouchEventSequence_cancel(QTest__QTouchEventSequence* self) {
	return self->cancel();
}

void QTest__QTouchEventSequence_operatorAssign(QTest__QTouchEventSequence* self, QTest__QTouchEventSequence* from) {
	self->operator=(*from);
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_press_touchId_pt_window(QTest__QTouchEventSequence* self, int touchId, QPoint* pt, QWindow* window) {
	QTest::QTouchEventSequence& _ret = self->press(static_cast<int>(touchId), *pt, window);
	// Cast returned reference into pointer
	return &_ret;
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_move_touchId_pt_window(QTest__QTouchEventSequence* self, int touchId, QPoint* pt, QWindow* window) {
	QTest::QTouchEventSequence& _ret = self->move(static_cast<int>(touchId), *pt, window);
	// Cast returned reference into pointer
	return &_ret;
}

QTest__QTouchEventSequence* QTest__QTouchEventSequence_release_touchId_pt_window(QTest__QTouchEventSequence* self, int touchId, QPoint* pt, QWindow* window) {
	QTest::QTouchEventSequence& _ret = self->release(static_cast<int>(touchId), *pt, window);
	// Cast returned reference into pointer
	return &_ret;
}

bool QTest__QTouchEventSequence_cancel_processEvents(QTest__QTouchEventSequence* self, bool processEvents) {
	return self->cancel(processEvents);
}

void QTest__QTouchEventSequence_delete(QTest__QTouchEventSequence* self) {
	delete self;
}

