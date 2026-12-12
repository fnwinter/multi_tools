package com.ltwoo.estep.db;

import android.database.Cursor;
import androidx.room.EntityInsertionAdapter;
import androidx.room.RoomDatabase;
import androidx.room.RoomSQLiteQuery;
import androidx.room.SharedSQLiteStatement;
import androidx.room.rxjava3.RxRoom;
import androidx.room.util.CursorUtil;
import androidx.room.util.DBUtil;
import androidx.sqlite.db.SupportSQLiteQuery;
import androidx.sqlite.db.SupportSQLiteStatement;
import com.ltwoo.estep.module.main.GearDataListBean;
import io.reactivex.rxjava3.core.Flowable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Callable;

public final class GearDataDao_Impl implements GearDataDao {
  private final RoomDatabase __db;
  
  private final EntityInsertionAdapter<GearDataListBean.DataBean> __insertionAdapterOfDataBean;
  
  private final SharedSQLiteStatement __preparedStmtOfDeleteAll;
  
  public GearDataDao_Impl(RoomDatabase paramRoomDatabase) {
    this.__db = paramRoomDatabase;
    this.__insertionAdapterOfDataBean = new EntityInsertionAdapter<GearDataListBean.DataBean>(paramRoomDatabase) {
        final GearDataDao_Impl this$0;
        
        public void bind(SupportSQLiteStatement param1SupportSQLiteStatement, GearDataListBean.DataBean param1DataBean) {
          param1SupportSQLiteStatement.bindLong(1, param1DataBean.id);
          param1SupportSQLiteStatement.bindLong(2, param1DataBean.dmId);
          param1SupportSQLiteStatement.bindLong(3, param1DataBean.gear);
          if (param1DataBean.value == null) {
            param1SupportSQLiteStatement.bindNull(4);
          } else {
            param1SupportSQLiteStatement.bindString(4, param1DataBean.value);
          } 
        }
        
        public String createQuery() {
          return "INSERT OR REPLACE INTO `DataBean` (`id`,`dmId`,`gear`,`value`) VALUES (?,?,?,?)";
        }
      };
    this.__preparedStmtOfDeleteAll = new SharedSQLiteStatement(paramRoomDatabase) {
        final GearDataDao_Impl this$0;
        
        public String createQuery() {
          return "DELETE FROM DataBean";
        }
      };
  }
  
  public static List<Class<?>> getRequiredConverters() {
    return Collections.emptyList();
  }
  
  public void deleteAll() {
    this.__db.assertNotSuspendingTransaction();
    SupportSQLiteStatement supportSQLiteStatement = this.__preparedStmtOfDeleteAll.acquire();
    this.__db.beginTransaction();
    try {
      supportSQLiteStatement.executeUpdateDelete();
      this.__db.setTransactionSuccessful();
      return;
    } finally {
      this.__db.endTransaction();
      this.__preparedStmtOfDeleteAll.release(supportSQLiteStatement);
    } 
  }
  
  public void insertData(GearDataListBean.DataBean... paramVarArgs) {
    this.__db.assertNotSuspendingTransaction();
    this.__db.beginTransaction();
    try {
      this.__insertionAdapterOfDataBean.insert((Object[])paramVarArgs);
      this.__db.setTransactionSuccessful();
      return;
    } finally {
      this.__db.endTransaction();
    } 
  }
  
  public Flowable<List<GearDataListBean.DataBean>> loadAllData() {
    final RoomSQLiteQuery _statement = RoomSQLiteQuery.acquire("SELECT * FROM DataBean", 0);
    RoomDatabase roomDatabase = this.__db;
    Callable<List<GearDataListBean.DataBean>> callable = new Callable<List<GearDataListBean.DataBean>>() {
        final GearDataDao_Impl this$0;
        
        final RoomSQLiteQuery val$_statement;
        
        public List<GearDataListBean.DataBean> call() throws Exception {
          Cursor cursor = DBUtil.query(GearDataDao_Impl.-$$Nest$fget__db(GearDataDao_Impl.this), (SupportSQLiteQuery)_statement, false, null);
          try {
            int i = CursorUtil.getColumnIndexOrThrow(cursor, "id");
            int j = CursorUtil.getColumnIndexOrThrow(cursor, "dmId");
            int k = CursorUtil.getColumnIndexOrThrow(cursor, "gear");
            int m = CursorUtil.getColumnIndexOrThrow(cursor, "value");
            ArrayList<GearDataListBean.DataBean> arrayList = new ArrayList();
            this(cursor.getCount());
            while (cursor.moveToNext()) {
              GearDataListBean.DataBean dataBean = new GearDataListBean.DataBean();
              this();
              dataBean.id = cursor.getInt(i);
              dataBean.dmId = cursor.getInt(j);
              dataBean.gear = cursor.getInt(k);
              if (cursor.isNull(m)) {
                dataBean.value = null;
              } else {
                dataBean.value = cursor.getString(m);
              } 
              arrayList.add(dataBean);
            } 
            return arrayList;
          } finally {
            cursor.close();
          } 
        }
        
        protected void finalize() {
          _statement.release();
        }
      };
    return RxRoom.createFlowable(roomDatabase, false, new String[] { "DataBean" }, callable);
  }
  
  public Flowable<List<GearDataListBean.DataBean>> searchGearFromId(int paramInt) {
    final RoomSQLiteQuery _statement = RoomSQLiteQuery.acquire("SELECT * FROM DataBean where dmId = ?", 1);
    roomSQLiteQuery.bindLong(1, paramInt);
    RoomDatabase roomDatabase = this.__db;
    Callable<List<GearDataListBean.DataBean>> callable = new Callable<List<GearDataListBean.DataBean>>() {
        final GearDataDao_Impl this$0;
        
        final RoomSQLiteQuery val$_statement;
        
        public List<GearDataListBean.DataBean> call() throws Exception {
          Cursor cursor = DBUtil.query(GearDataDao_Impl.-$$Nest$fget__db(GearDataDao_Impl.this), (SupportSQLiteQuery)_statement, false, null);
          try {
            int k = CursorUtil.getColumnIndexOrThrow(cursor, "id");
            int j = CursorUtil.getColumnIndexOrThrow(cursor, "dmId");
            int m = CursorUtil.getColumnIndexOrThrow(cursor, "gear");
            int i = CursorUtil.getColumnIndexOrThrow(cursor, "value");
            ArrayList<GearDataListBean.DataBean> arrayList = new ArrayList();
            this(cursor.getCount());
            while (cursor.moveToNext()) {
              GearDataListBean.DataBean dataBean = new GearDataListBean.DataBean();
              this();
              dataBean.id = cursor.getInt(k);
              dataBean.dmId = cursor.getInt(j);
              dataBean.gear = cursor.getInt(m);
              if (cursor.isNull(i)) {
                dataBean.value = null;
              } else {
                dataBean.value = cursor.getString(i);
              } 
              arrayList.add(dataBean);
            } 
            return arrayList;
          } finally {
            cursor.close();
          } 
        }
        
        protected void finalize() {
          _statement.release();
        }
      };
    return RxRoom.createFlowable(roomDatabase, false, new String[] { "DataBean" }, callable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\db\GearDataDao_Impl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */