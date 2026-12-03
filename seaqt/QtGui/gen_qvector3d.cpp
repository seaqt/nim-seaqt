#include <QMatrix4x4>
#include <QPoint>
#include <QPointF>
#include <QRect>
#include <QVariant>
#include <QVector2D>
#include <QVector3D>
#include <QVector4D>
#include <qvector3d.h>
#include "gen_qvector3d.h"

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

QVector3D* QVector3D_new() {
	return new (std::nothrow) QVector3D();
}

QVector3D* QVector3D_new_Qt_Initialization(int param1) {
	return new (std::nothrow) QVector3D(static_cast<Qt::Initialization>(param1));
}

QVector3D* QVector3D_new_float_float_float(float xpos, float ypos, float zpos) {
	return new (std::nothrow) QVector3D(static_cast<float>(xpos), static_cast<float>(ypos), static_cast<float>(zpos));
}

QVector3D* QVector3D_new_QPoint(QPoint* point) {
	return new (std::nothrow) QVector3D(*point);
}

QVector3D* QVector3D_new_QPointF(QPointF* point) {
	return new (std::nothrow) QVector3D(*point);
}

QVector3D* QVector3D_new_QVector2D(QVector2D* vector) {
	return new (std::nothrow) QVector3D(*vector);
}

QVector3D* QVector3D_new_QVector2D_float(QVector2D* vector, float zpos) {
	return new (std::nothrow) QVector3D(*vector, static_cast<float>(zpos));
}

QVector3D* QVector3D_new_QVector4D(QVector4D* vector) {
	return new (std::nothrow) QVector3D(*vector);
}

QVector3D* QVector3D_new_QVector3D(QVector3D* from) {
	return new (std::nothrow) QVector3D(*from);
}

bool QVector3D_isNull(const QVector3D* self) {
	return self->isNull();
}

float QVector3D_x(const QVector3D* self) {
	return self->x();
}

float QVector3D_y(const QVector3D* self) {
	return self->y();
}

float QVector3D_z(const QVector3D* self) {
	return self->z();
}

void QVector3D_setX(QVector3D* self, float x) {
	self->setX(static_cast<float>(x));
}

void QVector3D_setY(QVector3D* self, float y) {
	self->setY(static_cast<float>(y));
}

void QVector3D_setZ(QVector3D* self, float z) {
	self->setZ(static_cast<float>(z));
}

float QVector3D_operatorSubscript(const QVector3D* self, int i) {
	return self->operator[](static_cast<int>(i));
}

float QVector3D_length(const QVector3D* self) {
	return self->length();
}

float QVector3D_lengthSquared(const QVector3D* self) {
	return self->lengthSquared();
}

QVector3D* QVector3D_normalized(const QVector3D* self) {
	return new QVector3D(self->normalized());
}

void QVector3D_normalize(QVector3D* self) {
	self->normalize();
}

QVector3D* QVector3D_operatorPlusAssign(QVector3D* self, QVector3D* vector) {
	QVector3D& _ret = self->operator+=(*vector);
	// Cast returned reference into pointer
	return &_ret;
}

QVector3D* QVector3D_operatorMinusAssign(QVector3D* self, QVector3D* vector) {
	QVector3D& _ret = self->operator-=(*vector);
	// Cast returned reference into pointer
	return &_ret;
}

QVector3D* QVector3D_operatorMultiplyAssign_factor(QVector3D* self, float factor) {
	QVector3D& _ret = self->operator*=(static_cast<float>(factor));
	// Cast returned reference into pointer
	return &_ret;
}

QVector3D* QVector3D_operatorMultiplyAssign_vector(QVector3D* self, QVector3D* vector) {
	QVector3D& _ret = self->operator*=(*vector);
	// Cast returned reference into pointer
	return &_ret;
}

QVector3D* QVector3D_operatorDivideAssign_divisor(QVector3D* self, float divisor) {
	QVector3D& _ret = self->operator/=(static_cast<float>(divisor));
	// Cast returned reference into pointer
	return &_ret;
}

QVector3D* QVector3D_operatorDivideAssign_vector(QVector3D* self, QVector3D* vector) {
	QVector3D& _ret = self->operator/=(*vector);
	// Cast returned reference into pointer
	return &_ret;
}

float QVector3D_dotProduct(QVector3D* v1, QVector3D* v2) {
	return QVector3D::dotProduct(*v1, *v2);
}

QVector3D* QVector3D_crossProduct(QVector3D* v1, QVector3D* v2) {
	return new QVector3D(QVector3D::crossProduct(*v1, *v2));
}

QVector3D* QVector3D_normal_v1_v2(QVector3D* v1, QVector3D* v2) {
	return new QVector3D(QVector3D::normal(*v1, *v2));
}

QVector3D* QVector3D_normal_v1_v2_v3(QVector3D* v1, QVector3D* v2, QVector3D* v3) {
	return new QVector3D(QVector3D::normal(*v1, *v2, *v3));
}

QVector3D* QVector3D_project(const QVector3D* self, QMatrix4x4* modelView, QMatrix4x4* projection, QRect* viewport) {
	return new QVector3D(self->project(*modelView, *projection, *viewport));
}

QVector3D* QVector3D_unproject(const QVector3D* self, QMatrix4x4* modelView, QMatrix4x4* projection, QRect* viewport) {
	return new QVector3D(self->unproject(*modelView, *projection, *viewport));
}

float QVector3D_distanceToPoint(const QVector3D* self, QVector3D* point) {
	return self->distanceToPoint(*point);
}

float QVector3D_distanceToPlane_plane_normal(const QVector3D* self, QVector3D* plane, QVector3D* normal) {
	return self->distanceToPlane(*plane, *normal);
}

float QVector3D_distanceToPlane_plane1_plane2_plane3(const QVector3D* self, QVector3D* plane1, QVector3D* plane2, QVector3D* plane3) {
	return self->distanceToPlane(*plane1, *plane2, *plane3);
}

float QVector3D_distanceToLine(const QVector3D* self, QVector3D* point, QVector3D* direction) {
	return self->distanceToLine(*point, *direction);
}

QVector2D* QVector3D_toVector2D(const QVector3D* self) {
	return new QVector2D(self->toVector2D());
}

QVector4D* QVector3D_toVector4D(const QVector3D* self) {
	return new QVector4D(self->toVector4D());
}

QPoint* QVector3D_toPoint(const QVector3D* self) {
	return new QPoint(self->toPoint());
}

QPointF* QVector3D_toPointF(const QVector3D* self) {
	return new QPointF(self->toPointF());
}

QVariant* QVector3D_ToQVariant(const QVector3D* self) {
	return new QVariant(self->operator QVariant());
}

void QVector3D_delete(QVector3D* self) {
	delete self;
}

