#include <QAbstractItemModel>
#include <QAbstractTableModel>
#include <QByteArray>
#include <QChildEvent>
#include <QDataStream>
#include <QEvent>
#include <QHash>
#include <QList>
#include <QMap>
#include <QMetaMethod>
#include <QMetaObject>
#include <QMimeData>
#include <QModelIndex>
#include <QModelRoleDataSpan>
#include <QObject>
#include <QSize>
#include <QSqlDatabase>
#include <QSqlError>
#include <QSqlQuery>
#include <QSqlQueryModel>
#include <QSqlRecord>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <QVariant>
#include <qsqlquerymodel.h>
#include "gen_qsqlquerymodel.h"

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

class VirtualQSqlQueryModel final : public QSqlQueryModel {
	const QSqlQueryModel_VTable* vtbl;
public:
	friend void* QSqlQueryModel_vdata(VirtualQSqlQueryModel* self);
	friend VirtualQSqlQueryModel* vdata_QSqlQueryModel(void* vdata);

	VirtualQSqlQueryModel(const QSqlQueryModel_VTable* vtbl): QSqlQueryModel(), vtbl(vtbl) {}
	VirtualQSqlQueryModel(const QSqlQueryModel_VTable* vtbl, QObject* parent): QSqlQueryModel(parent), vtbl(vtbl) {}

	virtual ~VirtualQSqlQueryModel() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QSqlQueryModel::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QSqlQueryModel_virtualbase_metaObject(const VirtualQSqlQueryModel* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QSqlQueryModel::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QSqlQueryModel_virtualbase_metacast(VirtualQSqlQueryModel* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QSqlQueryModel::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_metacall(VirtualQSqlQueryModel* self, int param1, int param2, void** param3);

	virtual int rowCount(const QModelIndex& parent) const override {
		if (vtbl->rowCount == 0) {
			return QSqlQueryModel::rowCount(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		int callback_return_value = vtbl->rowCount(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_rowCount(const VirtualQSqlQueryModel* self, QModelIndex* parent);

	virtual int columnCount(const QModelIndex& parent) const override {
		if (vtbl->columnCount == 0) {
			return QSqlQueryModel::columnCount(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		int callback_return_value = vtbl->columnCount(this, sigval1);
		return static_cast<int>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_columnCount(const VirtualQSqlQueryModel* self, QModelIndex* parent);

	virtual QVariant data(const QModelIndex& item, int role) const override {
		if (vtbl->data == 0) {
			return QSqlQueryModel::data(item, role);
		}

		const QModelIndex& item_ret = item;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&item_ret);
		int sigval2 = role;
		QVariant* callback_return_value = vtbl->data(this, sigval1, sigval2);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QSqlQueryModel_virtualbase_data(const VirtualQSqlQueryModel* self, QModelIndex* item, int role);

	virtual QVariant headerData(int section, Qt::Orientation orientation, int role) const override {
		if (vtbl->headerData == 0) {
			return QSqlQueryModel::headerData(section, orientation, role);
		}

		int sigval1 = section;
		Qt::Orientation orientation_ret = orientation;
		int sigval2 = static_cast<int>(orientation_ret);
		int sigval3 = role;
		QVariant* callback_return_value = vtbl->headerData(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QSqlQueryModel_virtualbase_headerData(const VirtualQSqlQueryModel* self, int section, int orientation, int role);

	virtual bool setHeaderData(int section, Qt::Orientation orientation, const QVariant& value, int role) override {
		if (vtbl->setHeaderData == 0) {
			return QSqlQueryModel::setHeaderData(section, orientation, value, role);
		}

		int sigval1 = section;
		Qt::Orientation orientation_ret = orientation;
		int sigval2 = static_cast<int>(orientation_ret);
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval3 = const_cast<QVariant*>(&value_ret);
		int sigval4 = role;
		bool callback_return_value = vtbl->setHeaderData(this, sigval1, sigval2, sigval3, sigval4);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_setHeaderData(VirtualQSqlQueryModel* self, int section, int orientation, QVariant* value, int role);

	virtual bool insertColumns(int column, int count, const QModelIndex& parent) override {
		if (vtbl->insertColumns == 0) {
			return QSqlQueryModel::insertColumns(column, count, parent);
		}

		int sigval1 = column;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->insertColumns(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_insertColumns(VirtualQSqlQueryModel* self, int column, int count, QModelIndex* parent);

	virtual bool removeColumns(int column, int count, const QModelIndex& parent) override {
		if (vtbl->removeColumns == 0) {
			return QSqlQueryModel::removeColumns(column, count, parent);
		}

		int sigval1 = column;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->removeColumns(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_removeColumns(VirtualQSqlQueryModel* self, int column, int count, QModelIndex* parent);

	virtual void clear() override {
		if (vtbl->clear == 0) {
			QSqlQueryModel::clear();
			return;
		}

		vtbl->clear(this);
	}

	friend void QSqlQueryModel_virtualbase_clear(VirtualQSqlQueryModel* self);

	virtual void fetchMore(const QModelIndex& parent) override {
		if (vtbl->fetchMore == 0) {
			QSqlQueryModel::fetchMore(parent);
			return;
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		vtbl->fetchMore(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_fetchMore(VirtualQSqlQueryModel* self, QModelIndex* parent);

	virtual bool canFetchMore(const QModelIndex& parent) const override {
		if (vtbl->canFetchMore == 0) {
			return QSqlQueryModel::canFetchMore(parent);
		}

		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->canFetchMore(this, sigval1);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_canFetchMore(const VirtualQSqlQueryModel* self, QModelIndex* parent);

	virtual QHash<int, QByteArray> roleNames() const override {
		if (vtbl->roleNames == 0) {
			return QSqlQueryModel::roleNames();
		}

		struct seaqt_map /* of int to struct seaqt_string */  callback_return_value = vtbl->roleNames(this);
		QHash<int, QByteArray> callback_return_value_QMap;
		callback_return_value_QMap.reserve(callback_return_value.len);
		int* callback_return_value_karr = static_cast<int*>(callback_return_value.keys);
		struct seaqt_string* callback_return_value_varr = static_cast<struct seaqt_string*>(callback_return_value.values);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			QByteArray callback_return_value_varr_i_QByteArray(callback_return_value_varr[i].data, callback_return_value_varr[i].len);
			free(callback_return_value_varr[i].data);
			callback_return_value_QMap[static_cast<int>(callback_return_value_karr[i])] = callback_return_value_varr_i_QByteArray;
		}
		free(callback_return_value.keys);
		free(callback_return_value.values);
		return callback_return_value_QMap;
	}

	friend struct seaqt_map /* of int to struct seaqt_string */  QSqlQueryModel_virtualbase_roleNames(const VirtualQSqlQueryModel* self);

	virtual void queryChange() override {
		if (vtbl->queryChange == 0) {
			QSqlQueryModel::queryChange();
			return;
		}

		vtbl->queryChange(this);
	}

	friend void QSqlQueryModel_virtualbase_queryChange(VirtualQSqlQueryModel* self);

	virtual QModelIndex indexInQuery(const QModelIndex& item) const override {
		if (vtbl->indexInQuery == 0) {
			return QSqlQueryModel::indexInQuery(item);
		}

		const QModelIndex& item_ret = item;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&item_ret);
		QModelIndex* callback_return_value = vtbl->indexInQuery(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QSqlQueryModel_virtualbase_indexInQuery(const VirtualQSqlQueryModel* self, QModelIndex* item);

	virtual QModelIndex index(int row, int column, const QModelIndex& parent) const override {
		if (vtbl->index == 0) {
			return QSqlQueryModel::index(row, column, parent);
		}

		int sigval1 = row;
		int sigval2 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		QModelIndex* callback_return_value = vtbl->index(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QSqlQueryModel_virtualbase_index(const VirtualQSqlQueryModel* self, int row, int column, QModelIndex* parent);

	virtual QModelIndex sibling(int row, int column, const QModelIndex& idx) const override {
		if (vtbl->sibling == 0) {
			return QSqlQueryModel::sibling(row, column, idx);
		}

		int sigval1 = row;
		int sigval2 = column;
		const QModelIndex& idx_ret = idx;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&idx_ret);
		QModelIndex* callback_return_value = vtbl->sibling(this, sigval1, sigval2, sigval3);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QSqlQueryModel_virtualbase_sibling(const VirtualQSqlQueryModel* self, int row, int column, QModelIndex* idx);

	virtual bool dropMimeData(const QMimeData* data, Qt::DropAction action, int row, int column, const QModelIndex& parent) override {
		if (vtbl->dropMimeData == 0) {
			return QSqlQueryModel::dropMimeData(data, action, row, column, parent);
		}

		QMimeData* sigval1 = (QMimeData*) data;
		Qt::DropAction action_ret = action;
		int sigval2 = static_cast<int>(action_ret);
		int sigval3 = row;
		int sigval4 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval5 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->dropMimeData(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_dropMimeData(VirtualQSqlQueryModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent);

	virtual Qt::ItemFlags flags(const QModelIndex& index) const override {
		if (vtbl->flags == 0) {
			return QSqlQueryModel::flags(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		int callback_return_value = vtbl->flags(this, sigval1);
		return static_cast<Qt::ItemFlags>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_flags(const VirtualQSqlQueryModel* self, QModelIndex* index);

	virtual bool setData(const QModelIndex& index, const QVariant& value, int role) override {
		if (vtbl->setData == 0) {
			return QSqlQueryModel::setData(index, value, role);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval2 = const_cast<QVariant*>(&value_ret);
		int sigval3 = role;
		bool callback_return_value = vtbl->setData(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_setData(VirtualQSqlQueryModel* self, QModelIndex* index, QVariant* value, int role);

	virtual QMap<int, QVariant> itemData(const QModelIndex& index) const override {
		if (vtbl->itemData == 0) {
			return QSqlQueryModel::itemData(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		struct seaqt_map /* of int to QVariant* */  callback_return_value = vtbl->itemData(this, sigval1);
		QMap<int, QVariant> callback_return_value_QMap;
		int* callback_return_value_karr = static_cast<int*>(callback_return_value.keys);
		QVariant** callback_return_value_varr = static_cast<QVariant**>(callback_return_value.values);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QMap[static_cast<int>(callback_return_value_karr[i])] = *(callback_return_value_varr[i]);
		}
		free(callback_return_value.keys);
		free(callback_return_value.values);
		return callback_return_value_QMap;
	}

	friend struct seaqt_map /* of int to QVariant* */  QSqlQueryModel_virtualbase_itemData(const VirtualQSqlQueryModel* self, QModelIndex* index);

	virtual bool setItemData(const QModelIndex& index, const QMap<int, QVariant>& roles) override {
		if (vtbl->setItemData == 0) {
			return QSqlQueryModel::setItemData(index, roles);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		const QMap<int, QVariant>& roles_ret = roles;
		// Convert QMap<> from C++ memory to manually-managed C memory
		int* roles_karr = static_cast<int*>(malloc(sizeof(int) * roles_ret.size()));
		QVariant** roles_varr = static_cast<QVariant**>(malloc(sizeof(QVariant*) * roles_ret.size()));
		int roles_ctr = 0;
		for (auto roles_itr = roles_ret.keyValueBegin(); roles_itr != roles_ret.keyValueEnd(); ++roles_itr) {
			roles_karr[roles_ctr] = roles_itr->first;
			roles_varr[roles_ctr] = new QVariant(roles_itr->second);
			roles_ctr++;
		}
		struct seaqt_map roles_out;
		roles_out.len = roles_ret.size();
		roles_out.keys = static_cast<void*>(roles_karr);
		roles_out.values = static_cast<void*>(roles_varr);
		struct seaqt_map /* of int to QVariant* */  sigval2 = roles_out;
		bool callback_return_value = vtbl->setItemData(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_setItemData(VirtualQSqlQueryModel* self, QModelIndex* index, struct seaqt_map /* of int to QVariant* */  roles);

	virtual bool clearItemData(const QModelIndex& index) override {
		if (vtbl->clearItemData == 0) {
			return QSqlQueryModel::clearItemData(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		bool callback_return_value = vtbl->clearItemData(this, sigval1);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_clearItemData(VirtualQSqlQueryModel* self, QModelIndex* index);

	virtual QStringList mimeTypes() const override {
		if (vtbl->mimeTypes == 0) {
			return QSqlQueryModel::mimeTypes();
		}

		struct seaqt_array /* of struct seaqt_string */  callback_return_value = vtbl->mimeTypes(this);
		QStringList callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		struct seaqt_string* callback_return_value_arr = static_cast<struct seaqt_string*>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			QString callback_return_value_arr_i_QString = QString::fromUtf8(callback_return_value_arr[i].data, callback_return_value_arr[i].len);
			free(callback_return_value_arr[i].data);
			callback_return_value_QList.push_back(callback_return_value_arr_i_QString);
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	friend struct seaqt_array /* of struct seaqt_string */  QSqlQueryModel_virtualbase_mimeTypes(const VirtualQSqlQueryModel* self);

	virtual QMimeData* mimeData(const QModelIndexList& indexes) const override {
		if (vtbl->mimeData == 0) {
			return QSqlQueryModel::mimeData(indexes);
		}

		const QModelIndexList& indexes_ret = indexes;
		// Convert QList<> from C++ memory to manually-managed C memory
		QModelIndex** indexes_arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * indexes_ret.length()));
		for (size_t i = 0, e = indexes_ret.length(); i < e; ++i) {
			indexes_arr[i] = new QModelIndex(indexes_ret[i]);
		}
		struct seaqt_array indexes_out;
		indexes_out.len = indexes_ret.length();
		indexes_out.data = static_cast<void*>(indexes_arr);
		struct seaqt_array /* of QModelIndex* */  sigval1 = indexes_out;
		QMimeData* callback_return_value = vtbl->mimeData(this, sigval1);
		return callback_return_value;
	}

	friend QMimeData* QSqlQueryModel_virtualbase_mimeData(const VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  indexes);

	virtual bool canDropMimeData(const QMimeData* data, Qt::DropAction action, int row, int column, const QModelIndex& parent) const override {
		if (vtbl->canDropMimeData == 0) {
			return QSqlQueryModel::canDropMimeData(data, action, row, column, parent);
		}

		QMimeData* sigval1 = (QMimeData*) data;
		Qt::DropAction action_ret = action;
		int sigval2 = static_cast<int>(action_ret);
		int sigval3 = row;
		int sigval4 = column;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval5 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->canDropMimeData(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_canDropMimeData(const VirtualQSqlQueryModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent);

	virtual Qt::DropActions supportedDropActions() const override {
		if (vtbl->supportedDropActions == 0) {
			return QSqlQueryModel::supportedDropActions();
		}

		int callback_return_value = vtbl->supportedDropActions(this);
		return static_cast<Qt::DropActions>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_supportedDropActions(const VirtualQSqlQueryModel* self);

	virtual Qt::DropActions supportedDragActions() const override {
		if (vtbl->supportedDragActions == 0) {
			return QSqlQueryModel::supportedDragActions();
		}

		int callback_return_value = vtbl->supportedDragActions(this);
		return static_cast<Qt::DropActions>(callback_return_value);
	}

	friend int QSqlQueryModel_virtualbase_supportedDragActions(const VirtualQSqlQueryModel* self);

	virtual bool insertRows(int row, int count, const QModelIndex& parent) override {
		if (vtbl->insertRows == 0) {
			return QSqlQueryModel::insertRows(row, count, parent);
		}

		int sigval1 = row;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->insertRows(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_insertRows(VirtualQSqlQueryModel* self, int row, int count, QModelIndex* parent);

	virtual bool removeRows(int row, int count, const QModelIndex& parent) override {
		if (vtbl->removeRows == 0) {
			return QSqlQueryModel::removeRows(row, count, parent);
		}

		int sigval1 = row;
		int sigval2 = count;
		const QModelIndex& parent_ret = parent;
		// Cast returned reference into pointer
		QModelIndex* sigval3 = const_cast<QModelIndex*>(&parent_ret);
		bool callback_return_value = vtbl->removeRows(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_removeRows(VirtualQSqlQueryModel* self, int row, int count, QModelIndex* parent);

	virtual bool moveRows(const QModelIndex& sourceParent, int sourceRow, int count, const QModelIndex& destinationParent, int destinationChild) override {
		if (vtbl->moveRows == 0) {
			return QSqlQueryModel::moveRows(sourceParent, sourceRow, count, destinationParent, destinationChild);
		}

		const QModelIndex& sourceParent_ret = sourceParent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&sourceParent_ret);
		int sigval2 = sourceRow;
		int sigval3 = count;
		const QModelIndex& destinationParent_ret = destinationParent;
		// Cast returned reference into pointer
		QModelIndex* sigval4 = const_cast<QModelIndex*>(&destinationParent_ret);
		int sigval5 = destinationChild;
		bool callback_return_value = vtbl->moveRows(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_moveRows(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceRow, int count, QModelIndex* destinationParent, int destinationChild);

	virtual bool moveColumns(const QModelIndex& sourceParent, int sourceColumn, int count, const QModelIndex& destinationParent, int destinationChild) override {
		if (vtbl->moveColumns == 0) {
			return QSqlQueryModel::moveColumns(sourceParent, sourceColumn, count, destinationParent, destinationChild);
		}

		const QModelIndex& sourceParent_ret = sourceParent;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&sourceParent_ret);
		int sigval2 = sourceColumn;
		int sigval3 = count;
		const QModelIndex& destinationParent_ret = destinationParent;
		// Cast returned reference into pointer
		QModelIndex* sigval4 = const_cast<QModelIndex*>(&destinationParent_ret);
		int sigval5 = destinationChild;
		bool callback_return_value = vtbl->moveColumns(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_moveColumns(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceColumn, int count, QModelIndex* destinationParent, int destinationChild);

	virtual void sort(int column, Qt::SortOrder order) override {
		if (vtbl->sort == 0) {
			QSqlQueryModel::sort(column, order);
			return;
		}

		int sigval1 = column;
		Qt::SortOrder order_ret = order;
		int sigval2 = static_cast<int>(order_ret);
		vtbl->sort(this, sigval1, sigval2);
	}

	friend void QSqlQueryModel_virtualbase_sort(VirtualQSqlQueryModel* self, int column, int order);

	virtual QModelIndex buddy(const QModelIndex& index) const override {
		if (vtbl->buddy == 0) {
			return QSqlQueryModel::buddy(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QModelIndex* callback_return_value = vtbl->buddy(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QModelIndex* QSqlQueryModel_virtualbase_buddy(const VirtualQSqlQueryModel* self, QModelIndex* index);

	virtual QModelIndexList match(const QModelIndex& start, int role, const QVariant& value, int hits, Qt::MatchFlags flags) const override {
		if (vtbl->match == 0) {
			return QSqlQueryModel::match(start, role, value, hits, flags);
		}

		const QModelIndex& start_ret = start;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&start_ret);
		int sigval2 = role;
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval3 = const_cast<QVariant*>(&value_ret);
		int sigval4 = hits;
		Qt::MatchFlags flags_ret = flags;
		int sigval5 = static_cast<int>(flags_ret);
		struct seaqt_array /* of QModelIndex* */  callback_return_value = vtbl->match(this, sigval1, sigval2, sigval3, sigval4, sigval5);
		QModelIndexList callback_return_value_QList;
		callback_return_value_QList.reserve(callback_return_value.len);
		QModelIndex** callback_return_value_arr = static_cast<QModelIndex**>(callback_return_value.data);
		for(size_t i = 0; i < callback_return_value.len; ++i) {
			callback_return_value_QList.push_back(*(callback_return_value_arr[i]));
		}
		free(callback_return_value.data);
		return callback_return_value_QList;
	}

	friend struct seaqt_array /* of QModelIndex* */  QSqlQueryModel_virtualbase_match(const VirtualQSqlQueryModel* self, QModelIndex* start, int role, QVariant* value, int hits, int flags);

	virtual QSize span(const QModelIndex& index) const override {
		if (vtbl->span == 0) {
			return QSqlQueryModel::span(index);
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QSize* callback_return_value = vtbl->span(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QSize* QSqlQueryModel_virtualbase_span(const VirtualQSqlQueryModel* self, QModelIndex* index);

	virtual void multiData(const QModelIndex& index, QModelRoleDataSpan roleDataSpan) const override {
		if (vtbl->multiData == 0) {
			QSqlQueryModel::multiData(index, roleDataSpan);
			return;
		}

		const QModelIndex& index_ret = index;
		// Cast returned reference into pointer
		QModelIndex* sigval1 = const_cast<QModelIndex*>(&index_ret);
		QModelRoleDataSpan* sigval2 = new QModelRoleDataSpan(roleDataSpan);
		vtbl->multiData(this, sigval1, sigval2);
	}

	friend void QSqlQueryModel_virtualbase_multiData(const VirtualQSqlQueryModel* self, QModelIndex* index, QModelRoleDataSpan* roleDataSpan);

	virtual bool submit() override {
		if (vtbl->submit == 0) {
			return QSqlQueryModel::submit();
		}

		bool callback_return_value = vtbl->submit(this);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_submit(VirtualQSqlQueryModel* self);

	virtual void revert() override {
		if (vtbl->revert == 0) {
			QSqlQueryModel::revert();
			return;
		}

		vtbl->revert(this);
	}

	friend void QSqlQueryModel_virtualbase_revert(VirtualQSqlQueryModel* self);

	virtual void resetInternalData() override {
		if (vtbl->resetInternalData == 0) {
			QSqlQueryModel::resetInternalData();
			return;
		}

		vtbl->resetInternalData(this);
	}

	friend void QSqlQueryModel_virtualbase_resetInternalData(VirtualQSqlQueryModel* self);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QSqlQueryModel::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_event(VirtualQSqlQueryModel* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QSqlQueryModel::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QSqlQueryModel_virtualbase_eventFilter(VirtualQSqlQueryModel* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QSqlQueryModel::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_timerEvent(VirtualQSqlQueryModel* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QSqlQueryModel::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_childEvent(VirtualQSqlQueryModel* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QSqlQueryModel::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_customEvent(VirtualQSqlQueryModel* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QSqlQueryModel::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_connectNotify(VirtualQSqlQueryModel* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QSqlQueryModel::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QSqlQueryModel_virtualbase_disconnectNotify(VirtualQSqlQueryModel* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend void QSqlQueryModel_protectedbase_beginInsertRows(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last);
	friend void QSqlQueryModel_protectedbase_endInsertRows(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_beginRemoveRows(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last);
	friend void QSqlQueryModel_protectedbase_endRemoveRows(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_beginInsertColumns(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last);
	friend void QSqlQueryModel_protectedbase_endInsertColumns(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_beginRemoveColumns(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last);
	friend void QSqlQueryModel_protectedbase_endRemoveColumns(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_beginResetModel(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_endResetModel(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_setLastError(VirtualQSqlQueryModel* self, QSqlError* error);
	friend QModelIndex* QSqlQueryModel_protectedbase_createIndex_row_column(const VirtualQSqlQueryModel* self, int row, int column);
	friend void QSqlQueryModel_protectedbase_encodeData(const VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  indexes, QDataStream* stream);
	friend bool QSqlQueryModel_protectedbase_decodeData(VirtualQSqlQueryModel* self, int row, int column, QModelIndex* parent, QDataStream* stream);
	friend bool QSqlQueryModel_protectedbase_beginMoveRows(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationRow);
	friend void QSqlQueryModel_protectedbase_endMoveRows(VirtualQSqlQueryModel* self);
	friend bool QSqlQueryModel_protectedbase_beginMoveColumns(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationColumn);
	friend void QSqlQueryModel_protectedbase_endMoveColumns(VirtualQSqlQueryModel* self);
	friend void QSqlQueryModel_protectedbase_changePersistentIndex(VirtualQSqlQueryModel* self, QModelIndex* from, QModelIndex* to);
	friend void QSqlQueryModel_protectedbase_changePersistentIndexList(VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  from, struct seaqt_array /* of QModelIndex* */  to);
	friend struct seaqt_array /* of QModelIndex* */  QSqlQueryModel_protectedbase_persistentIndexList(const VirtualQSqlQueryModel* self);
	friend QObject* QSqlQueryModel_protectedbase_sender(const VirtualQSqlQueryModel* self);
	friend int QSqlQueryModel_protectedbase_senderSignalIndex(const VirtualQSqlQueryModel* self);
	friend int QSqlQueryModel_protectedbase_receivers(const VirtualQSqlQueryModel* self, const char* signal);
	friend bool QSqlQueryModel_protectedbase_isSignalConnected(const VirtualQSqlQueryModel* self, QMetaMethod* signal);
};

VirtualQSqlQueryModel* QSqlQueryModel_new(const QSqlQueryModel_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQSqlQueryModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQSqlQueryModel(vtbl) : nullptr;
}

VirtualQSqlQueryModel* QSqlQueryModel_new_parent(const QSqlQueryModel_VTable* vtbl, size_t vdata, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQSqlQueryModel>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQSqlQueryModel(vtbl, parent) : nullptr;
}

void QSqlQueryModel_virtbase(QSqlQueryModel* src, QAbstractTableModel** outptr_QAbstractTableModel) {
	*outptr_QAbstractTableModel = static_cast<QAbstractTableModel*>(src);
}

QMetaObject* QSqlQueryModel_metaObject(const QSqlQueryModel* self) {
	return (QMetaObject*) self->metaObject();
}

void* QSqlQueryModel_metacast(QSqlQueryModel* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QSqlQueryModel_metacall(QSqlQueryModel* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QSqlQueryModel_tr_s(const char* s) {
	QString _ret = QSqlQueryModel::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QSqlQueryModel_rowCount(const QSqlQueryModel* self, QModelIndex* parent) {
	return self->rowCount(*parent);
}

int QSqlQueryModel_columnCount(const QSqlQueryModel* self, QModelIndex* parent) {
	return self->columnCount(*parent);
}

QSqlRecord* QSqlQueryModel_record_row(const QSqlQueryModel* self, int row) {
	return new QSqlRecord(self->record(static_cast<int>(row)));
}

QSqlRecord* QSqlQueryModel_record(const QSqlQueryModel* self) {
	return new QSqlRecord(self->record());
}

QVariant* QSqlQueryModel_data(const QSqlQueryModel* self, QModelIndex* item, int role) {
	return new QVariant(self->data(*item, static_cast<int>(role)));
}

QVariant* QSqlQueryModel_headerData(const QSqlQueryModel* self, int section, int orientation, int role) {
	return new QVariant(self->headerData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), static_cast<int>(role)));
}

bool QSqlQueryModel_setHeaderData(QSqlQueryModel* self, int section, int orientation, QVariant* value, int role) {
	return self->setHeaderData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), *value, static_cast<int>(role));
}

bool QSqlQueryModel_insertColumns(QSqlQueryModel* self, int column, int count, QModelIndex* parent) {
	return self->insertColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

bool QSqlQueryModel_removeColumns(QSqlQueryModel* self, int column, int count, QModelIndex* parent) {
	return self->removeColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

void QSqlQueryModel_setQuery_QSqlQuery(QSqlQueryModel* self, QSqlQuery* query) {
	self->setQuery(*query);
}

void QSqlQueryModel_setQuery_QString(QSqlQueryModel* self, struct seaqt_string query) {
	QString query_QString = QString::fromUtf8(query.data, query.len);
	self->setQuery(query_QString);
}

void QSqlQueryModel_refresh(QSqlQueryModel* self) {
	self->refresh();
}

QSqlQuery* QSqlQueryModel_query(const QSqlQueryModel* self) {
	const QSqlQuery& _ret = self->query();
	// Cast returned reference into pointer
	return const_cast<QSqlQuery*>(&_ret);
}

void QSqlQueryModel_clear(QSqlQueryModel* self) {
	self->clear();
}

QSqlError* QSqlQueryModel_lastError(const QSqlQueryModel* self) {
	return new QSqlError(self->lastError());
}

void QSqlQueryModel_fetchMore(QSqlQueryModel* self, QModelIndex* parent) {
	self->fetchMore(*parent);
}

bool QSqlQueryModel_canFetchMore(const QSqlQueryModel* self, QModelIndex* parent) {
	return self->canFetchMore(*parent);
}

struct seaqt_map /* of int to struct seaqt_string */  QSqlQueryModel_roleNames(const QSqlQueryModel* self) {
	QHash<int, QByteArray> _ret = self->roleNames();
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	struct seaqt_string* _varr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		QByteArray _hashval_qb = _itr->second;
		struct seaqt_string _hashval_ms;
		_hashval_ms.len = _hashval_qb.length();
		_hashval_ms.data = static_cast<char*>(malloc(_hashval_ms.len));
		memcpy(_hashval_ms.data, _hashval_qb.data(), _hashval_ms.len);
		_varr[_ctr] = _hashval_ms;
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

struct seaqt_string QSqlQueryModel_tr_s_c(const char* s, const char* c) {
	QString _ret = QSqlQueryModel::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QSqlQueryModel_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QSqlQueryModel::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QSqlQueryModel_setQuery_QString_QSqlDatabase(QSqlQueryModel* self, struct seaqt_string query, QSqlDatabase* db) {
	QString query_QString = QString::fromUtf8(query.data, query.len);
	self->setQuery(query_QString, *db);
}

const QMetaObject* QSqlQueryModel_staticMetaObject() { return &QSqlQueryModel::staticMetaObject; }
void* QSqlQueryModel_vdata(VirtualQSqlQueryModel* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQSqlQueryModel>()); }
VirtualQSqlQueryModel* vdata_QSqlQueryModel(void* vdata) { return reinterpret_cast<VirtualQSqlQueryModel*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQSqlQueryModel>()); }

QMetaObject* QSqlQueryModel_virtualbase_metaObject(const VirtualQSqlQueryModel* self) {

	return (QMetaObject*) self->QSqlQueryModel::metaObject();
}

void* QSqlQueryModel_virtualbase_metacast(VirtualQSqlQueryModel* self, const char* param1) {

	return self->QSqlQueryModel::qt_metacast(param1);
}

int QSqlQueryModel_virtualbase_metacall(VirtualQSqlQueryModel* self, int param1, int param2, void** param3) {

	return self->QSqlQueryModel::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

int QSqlQueryModel_virtualbase_rowCount(const VirtualQSqlQueryModel* self, QModelIndex* parent) {

	return self->QSqlQueryModel::rowCount(*parent);
}

int QSqlQueryModel_virtualbase_columnCount(const VirtualQSqlQueryModel* self, QModelIndex* parent) {

	return self->QSqlQueryModel::columnCount(*parent);
}

QVariant* QSqlQueryModel_virtualbase_data(const VirtualQSqlQueryModel* self, QModelIndex* item, int role) {

	return new QVariant(self->QSqlQueryModel::data(*item, static_cast<int>(role)));
}

QVariant* QSqlQueryModel_virtualbase_headerData(const VirtualQSqlQueryModel* self, int section, int orientation, int role) {

	return new QVariant(self->QSqlQueryModel::headerData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), static_cast<int>(role)));
}

bool QSqlQueryModel_virtualbase_setHeaderData(VirtualQSqlQueryModel* self, int section, int orientation, QVariant* value, int role) {

	return self->QSqlQueryModel::setHeaderData(static_cast<int>(section), static_cast<Qt::Orientation>(orientation), *value, static_cast<int>(role));
}

bool QSqlQueryModel_virtualbase_insertColumns(VirtualQSqlQueryModel* self, int column, int count, QModelIndex* parent) {

	return self->QSqlQueryModel::insertColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

bool QSqlQueryModel_virtualbase_removeColumns(VirtualQSqlQueryModel* self, int column, int count, QModelIndex* parent) {

	return self->QSqlQueryModel::removeColumns(static_cast<int>(column), static_cast<int>(count), *parent);
}

void QSqlQueryModel_virtualbase_clear(VirtualQSqlQueryModel* self) {

	self->QSqlQueryModel::clear();
}

void QSqlQueryModel_virtualbase_fetchMore(VirtualQSqlQueryModel* self, QModelIndex* parent) {

	self->QSqlQueryModel::fetchMore(*parent);
}

bool QSqlQueryModel_virtualbase_canFetchMore(const VirtualQSqlQueryModel* self, QModelIndex* parent) {

	return self->QSqlQueryModel::canFetchMore(*parent);
}

struct seaqt_map /* of int to struct seaqt_string */  QSqlQueryModel_virtualbase_roleNames(const VirtualQSqlQueryModel* self) {

	QHash<int, QByteArray> _ret = self->QSqlQueryModel::roleNames();
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	struct seaqt_string* _varr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		QByteArray _hashval_qb = _itr->second;
		struct seaqt_string _hashval_ms;
		_hashval_ms.len = _hashval_qb.length();
		_hashval_ms.data = static_cast<char*>(malloc(_hashval_ms.len));
		memcpy(_hashval_ms.data, _hashval_qb.data(), _hashval_ms.len);
		_varr[_ctr] = _hashval_ms;
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

void QSqlQueryModel_virtualbase_queryChange(VirtualQSqlQueryModel* self) {

	self->QSqlQueryModel::queryChange();
}

QModelIndex* QSqlQueryModel_virtualbase_indexInQuery(const VirtualQSqlQueryModel* self, QModelIndex* item) {

	return new QModelIndex(self->QSqlQueryModel::indexInQuery(*item));
}

QModelIndex* QSqlQueryModel_virtualbase_index(const VirtualQSqlQueryModel* self, int row, int column, QModelIndex* parent) {

	return new QModelIndex(self->QSqlQueryModel::index(static_cast<int>(row), static_cast<int>(column), *parent));
}

QModelIndex* QSqlQueryModel_virtualbase_sibling(const VirtualQSqlQueryModel* self, int row, int column, QModelIndex* idx) {

	return new QModelIndex(self->QSqlQueryModel::sibling(static_cast<int>(row), static_cast<int>(column), *idx));
}

bool QSqlQueryModel_virtualbase_dropMimeData(VirtualQSqlQueryModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent) {

	return self->QSqlQueryModel::dropMimeData(data, static_cast<Qt::DropAction>(action), static_cast<int>(row), static_cast<int>(column), *parent);
}

int QSqlQueryModel_virtualbase_flags(const VirtualQSqlQueryModel* self, QModelIndex* index) {

	Qt::ItemFlags _ret = self->QSqlQueryModel::flags(*index);
	return static_cast<int>(_ret);
}

bool QSqlQueryModel_virtualbase_setData(VirtualQSqlQueryModel* self, QModelIndex* index, QVariant* value, int role) {

	return self->QSqlQueryModel::setData(*index, *value, static_cast<int>(role));
}

struct seaqt_map /* of int to QVariant* */  QSqlQueryModel_virtualbase_itemData(const VirtualQSqlQueryModel* self, QModelIndex* index) {

	QMap<int, QVariant> _ret = self->QSqlQueryModel::itemData(*index);
	// Convert QMap<> from C++ memory to manually-managed C memory
	int* _karr = static_cast<int*>(malloc(sizeof(int) * _ret.size()));
	QVariant** _varr = static_cast<QVariant**>(malloc(sizeof(QVariant*) * _ret.size()));
	int _ctr = 0;
	for (auto _itr = _ret.keyValueBegin(); _itr != _ret.keyValueEnd(); ++_itr) {
		_karr[_ctr] = _itr->first;
		_varr[_ctr] = new QVariant(_itr->second);
		_ctr++;
	}
	struct seaqt_map _out;
	_out.len = _ret.size();
	_out.keys = static_cast<void*>(_karr);
	_out.values = static_cast<void*>(_varr);
	return _out;
}

bool QSqlQueryModel_virtualbase_setItemData(VirtualQSqlQueryModel* self, QModelIndex* index, struct seaqt_map /* of int to QVariant* */  roles) {
	QMap<int, QVariant> roles_QMap;
	int* roles_karr = static_cast<int*>(roles.keys);
	QVariant** roles_varr = static_cast<QVariant**>(roles.values);
	for(size_t i = 0; i < roles.len; ++i) {
		roles_QMap[static_cast<int>(roles_karr[i])] = *(roles_varr[i]);
	}

	return self->QSqlQueryModel::setItemData(*index, roles_QMap);
}

bool QSqlQueryModel_virtualbase_clearItemData(VirtualQSqlQueryModel* self, QModelIndex* index) {

	return self->QSqlQueryModel::clearItemData(*index);
}

struct seaqt_array /* of struct seaqt_string */  QSqlQueryModel_virtualbase_mimeTypes(const VirtualQSqlQueryModel* self) {

	QStringList _ret = self->QSqlQueryModel::mimeTypes();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QString _lv_ret = _ret[i];
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray _lv_b = _lv_ret.toUtf8();
		struct seaqt_string _lv_ms;
		_lv_ms.len = _lv_b.length();
		_lv_ms.data = static_cast<char*>(malloc(_lv_ms.len));
		memcpy(_lv_ms.data, _lv_b.data(), _lv_ms.len);
		_arr[i] = _lv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QMimeData* QSqlQueryModel_virtualbase_mimeData(const VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  indexes) {
	QModelIndexList indexes_QList;
	indexes_QList.reserve(indexes.len);
	QModelIndex** indexes_arr = static_cast<QModelIndex**>(indexes.data);
	for(size_t i = 0; i < indexes.len; ++i) {
		indexes_QList.push_back(*(indexes_arr[i]));
	}

	return self->QSqlQueryModel::mimeData(indexes_QList);
}

bool QSqlQueryModel_virtualbase_canDropMimeData(const VirtualQSqlQueryModel* self, QMimeData* data, int action, int row, int column, QModelIndex* parent) {

	return self->QSqlQueryModel::canDropMimeData(data, static_cast<Qt::DropAction>(action), static_cast<int>(row), static_cast<int>(column), *parent);
}

int QSqlQueryModel_virtualbase_supportedDropActions(const VirtualQSqlQueryModel* self) {

	Qt::DropActions _ret = self->QSqlQueryModel::supportedDropActions();
	return static_cast<int>(_ret);
}

int QSqlQueryModel_virtualbase_supportedDragActions(const VirtualQSqlQueryModel* self) {

	Qt::DropActions _ret = self->QSqlQueryModel::supportedDragActions();
	return static_cast<int>(_ret);
}

bool QSqlQueryModel_virtualbase_insertRows(VirtualQSqlQueryModel* self, int row, int count, QModelIndex* parent) {

	return self->QSqlQueryModel::insertRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QSqlQueryModel_virtualbase_removeRows(VirtualQSqlQueryModel* self, int row, int count, QModelIndex* parent) {

	return self->QSqlQueryModel::removeRows(static_cast<int>(row), static_cast<int>(count), *parent);
}

bool QSqlQueryModel_virtualbase_moveRows(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceRow, int count, QModelIndex* destinationParent, int destinationChild) {

	return self->QSqlQueryModel::moveRows(*sourceParent, static_cast<int>(sourceRow), static_cast<int>(count), *destinationParent, static_cast<int>(destinationChild));
}

bool QSqlQueryModel_virtualbase_moveColumns(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceColumn, int count, QModelIndex* destinationParent, int destinationChild) {

	return self->QSqlQueryModel::moveColumns(*sourceParent, static_cast<int>(sourceColumn), static_cast<int>(count), *destinationParent, static_cast<int>(destinationChild));
}

void QSqlQueryModel_virtualbase_sort(VirtualQSqlQueryModel* self, int column, int order) {

	self->QSqlQueryModel::sort(static_cast<int>(column), static_cast<Qt::SortOrder>(order));
}

QModelIndex* QSqlQueryModel_virtualbase_buddy(const VirtualQSqlQueryModel* self, QModelIndex* index) {

	return new QModelIndex(self->QSqlQueryModel::buddy(*index));
}

struct seaqt_array /* of QModelIndex* */  QSqlQueryModel_virtualbase_match(const VirtualQSqlQueryModel* self, QModelIndex* start, int role, QVariant* value, int hits, int flags) {

	QModelIndexList _ret = self->QSqlQueryModel::match(*start, static_cast<int>(role), *value, static_cast<int>(hits), static_cast<Qt::MatchFlags>(flags));
	// Convert QList<> from C++ memory to manually-managed C memory
	QModelIndex** _arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QModelIndex(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QSize* QSqlQueryModel_virtualbase_span(const VirtualQSqlQueryModel* self, QModelIndex* index) {

	return new QSize(self->QSqlQueryModel::span(*index));
}

void QSqlQueryModel_virtualbase_multiData(const VirtualQSqlQueryModel* self, QModelIndex* index, QModelRoleDataSpan* roleDataSpan) {

	self->QSqlQueryModel::multiData(*index, *roleDataSpan);
}

bool QSqlQueryModel_virtualbase_submit(VirtualQSqlQueryModel* self) {

	return self->QSqlQueryModel::submit();
}

void QSqlQueryModel_virtualbase_revert(VirtualQSqlQueryModel* self) {

	self->QSqlQueryModel::revert();
}

void QSqlQueryModel_virtualbase_resetInternalData(VirtualQSqlQueryModel* self) {

	self->QSqlQueryModel::resetInternalData();
}

bool QSqlQueryModel_virtualbase_event(VirtualQSqlQueryModel* self, QEvent* event) {

	return self->QSqlQueryModel::event(event);
}

bool QSqlQueryModel_virtualbase_eventFilter(VirtualQSqlQueryModel* self, QObject* watched, QEvent* event) {

	return self->QSqlQueryModel::eventFilter(watched, event);
}

void QSqlQueryModel_virtualbase_timerEvent(VirtualQSqlQueryModel* self, QTimerEvent* event) {

	self->QSqlQueryModel::timerEvent(event);
}

void QSqlQueryModel_virtualbase_childEvent(VirtualQSqlQueryModel* self, QChildEvent* event) {

	self->QSqlQueryModel::childEvent(event);
}

void QSqlQueryModel_virtualbase_customEvent(VirtualQSqlQueryModel* self, QEvent* event) {

	self->QSqlQueryModel::customEvent(event);
}

void QSqlQueryModel_virtualbase_connectNotify(VirtualQSqlQueryModel* self, QMetaMethod* signal) {

	self->QSqlQueryModel::connectNotify(*signal);
}

void QSqlQueryModel_virtualbase_disconnectNotify(VirtualQSqlQueryModel* self, QMetaMethod* signal) {

	self->QSqlQueryModel::disconnectNotify(*signal);
}

void QSqlQueryModel_protectedbase_beginInsertRows(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last) {
	self->QSqlQueryModel::beginInsertRows(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QSqlQueryModel_protectedbase_endInsertRows(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endInsertRows();
}

void QSqlQueryModel_protectedbase_beginRemoveRows(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last) {
	self->QSqlQueryModel::beginRemoveRows(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QSqlQueryModel_protectedbase_endRemoveRows(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endRemoveRows();
}

void QSqlQueryModel_protectedbase_beginInsertColumns(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last) {
	self->QSqlQueryModel::beginInsertColumns(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QSqlQueryModel_protectedbase_endInsertColumns(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endInsertColumns();
}

void QSqlQueryModel_protectedbase_beginRemoveColumns(VirtualQSqlQueryModel* self, QModelIndex* parent, int first, int last) {
	self->QSqlQueryModel::beginRemoveColumns(*parent, static_cast<int>(first), static_cast<int>(last));
}

void QSqlQueryModel_protectedbase_endRemoveColumns(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endRemoveColumns();
}

void QSqlQueryModel_protectedbase_beginResetModel(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::beginResetModel();
}

void QSqlQueryModel_protectedbase_endResetModel(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endResetModel();
}

void QSqlQueryModel_protectedbase_setLastError(VirtualQSqlQueryModel* self, QSqlError* error) {
	self->QSqlQueryModel::setLastError(*error);
}

QModelIndex* QSqlQueryModel_protectedbase_createIndex_row_column(const VirtualQSqlQueryModel* self, int row, int column) {
	return new QModelIndex(self->QSqlQueryModel::createIndex(static_cast<int>(row), static_cast<int>(column)));
}

void QSqlQueryModel_protectedbase_encodeData(const VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  indexes, QDataStream* stream) {
		QModelIndexList indexes_QList;
		indexes_QList.reserve(indexes.len);
		QModelIndex** indexes_arr = static_cast<QModelIndex**>(indexes.data);
		for(size_t i = 0; i < indexes.len; ++i) {
			indexes_QList.push_back(*(indexes_arr[i]));
		}
	self->QSqlQueryModel::encodeData(indexes_QList, *stream);
}

bool QSqlQueryModel_protectedbase_decodeData(VirtualQSqlQueryModel* self, int row, int column, QModelIndex* parent, QDataStream* stream) {
	return self->QSqlQueryModel::decodeData(static_cast<int>(row), static_cast<int>(column), *parent, *stream);
}

bool QSqlQueryModel_protectedbase_beginMoveRows(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationRow) {
	return self->QSqlQueryModel::beginMoveRows(*sourceParent, static_cast<int>(sourceFirst), static_cast<int>(sourceLast), *destinationParent, static_cast<int>(destinationRow));
}

void QSqlQueryModel_protectedbase_endMoveRows(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endMoveRows();
}

bool QSqlQueryModel_protectedbase_beginMoveColumns(VirtualQSqlQueryModel* self, QModelIndex* sourceParent, int sourceFirst, int sourceLast, QModelIndex* destinationParent, int destinationColumn) {
	return self->QSqlQueryModel::beginMoveColumns(*sourceParent, static_cast<int>(sourceFirst), static_cast<int>(sourceLast), *destinationParent, static_cast<int>(destinationColumn));
}

void QSqlQueryModel_protectedbase_endMoveColumns(VirtualQSqlQueryModel* self) {
	self->QSqlQueryModel::endMoveColumns();
}

void QSqlQueryModel_protectedbase_changePersistentIndex(VirtualQSqlQueryModel* self, QModelIndex* from, QModelIndex* to) {
	self->QSqlQueryModel::changePersistentIndex(*from, *to);
}

void QSqlQueryModel_protectedbase_changePersistentIndexList(VirtualQSqlQueryModel* self, struct seaqt_array /* of QModelIndex* */  from, struct seaqt_array /* of QModelIndex* */  to) {
		QModelIndexList from_QList;
		from_QList.reserve(from.len);
		QModelIndex** from_arr = static_cast<QModelIndex**>(from.data);
		for(size_t i = 0; i < from.len; ++i) {
			from_QList.push_back(*(from_arr[i]));
		}
		QModelIndexList to_QList;
		to_QList.reserve(to.len);
		QModelIndex** to_arr = static_cast<QModelIndex**>(to.data);
		for(size_t i = 0; i < to.len; ++i) {
			to_QList.push_back(*(to_arr[i]));
		}
	self->QSqlQueryModel::changePersistentIndexList(from_QList, to_QList);
}

struct seaqt_array /* of QModelIndex* */  QSqlQueryModel_protectedbase_persistentIndexList(const VirtualQSqlQueryModel* self) {
	QModelIndexList _ret = self->QSqlQueryModel::persistentIndexList();
	// Convert QList<> from C++ memory to manually-managed C memory
	QModelIndex** _arr = static_cast<QModelIndex**>(malloc(sizeof(QModelIndex*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QModelIndex(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QObject* QSqlQueryModel_protectedbase_sender(const VirtualQSqlQueryModel* self) {
	return self->QSqlQueryModel::sender();
}

int QSqlQueryModel_protectedbase_senderSignalIndex(const VirtualQSqlQueryModel* self) {
	return self->QSqlQueryModel::senderSignalIndex();
}

int QSqlQueryModel_protectedbase_receivers(const VirtualQSqlQueryModel* self, const char* signal) {
	return self->QSqlQueryModel::receivers(signal);
}

bool QSqlQueryModel_protectedbase_isSignalConnected(const VirtualQSqlQueryModel* self, QMetaMethod* signal) {
	return self->QSqlQueryModel::isSignalConnected(*signal);
}

void QSqlQueryModel_delete(QSqlQueryModel* self) {
	delete self;
}

