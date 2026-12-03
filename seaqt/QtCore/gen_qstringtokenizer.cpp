#include <QStringTokenizerBaseBase>
#include <qstringtokenizer.h>
#include "gen_qstringtokenizer.h"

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

QStringTokenizerBaseBase* QStringTokenizerBaseBase_new(QStringTokenizerBaseBase* from) {
	return new (std::nothrow) QStringTokenizerBaseBase(*from);
}

