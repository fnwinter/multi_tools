package com.ltwoo.estep.db;

import androidx.room.DatabaseConfiguration;
import androidx.room.InvalidationTracker;
import androidx.room.RoomDatabase;
import androidx.room.RoomOpenHelper;
import androidx.room.migration.AutoMigrationSpec;
import androidx.room.migration.Migration;
import androidx.room.util.DBUtil;
import androidx.room.util.TableInfo;
import androidx.sqlite.db.SupportSQLiteDatabase;
import androidx.sqlite.db.SupportSQLiteOpenHelper;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

public final class AppDatabase_Impl extends AppDatabase {
  private volatile GearDataDao _gearDataDao;
  
  public void clearAllTables() {
    assertNotMainThread();
    SupportSQLiteDatabase supportSQLiteDatabase = getOpenHelper().getWritableDatabase();
    try {
      beginTransaction();
      supportSQLiteDatabase.execSQL("DELETE FROM `DataBean`");
      setTransactionSuccessful();
      return;
    } finally {
      endTransaction();
      supportSQLiteDatabase.query("PRAGMA wal_checkpoint(FULL)").close();
      if (!supportSQLiteDatabase.inTransaction())
        supportSQLiteDatabase.execSQL("VACUUM"); 
    } 
  }
  
  protected InvalidationTracker createInvalidationTracker() {
    return new InvalidationTracker(this, new HashMap<>(0), new HashMap<>(0), new String[] { "DataBean" });
  }
  
  protected SupportSQLiteOpenHelper createOpenHelper(DatabaseConfiguration paramDatabaseConfiguration) {
    RoomOpenHelper roomOpenHelper = new RoomOpenHelper(paramDatabaseConfiguration, new RoomOpenHelper.Delegate(3) {
          final AppDatabase_Impl this$0;
          
          public void createAllTables(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            param1SupportSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS `DataBean` (`id` INTEGER NOT NULL, `dmId` INTEGER NOT NULL, `gear` INTEGER NOT NULL, `value` TEXT, PRIMARY KEY(`id`))");
            param1SupportSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)");
            param1SupportSQLiteDatabase.execSQL("INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, 'c7d4cc8b394da4c5db693b33f721b138')");
          }
          
          public void dropAllTables(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            param1SupportSQLiteDatabase.execSQL("DROP TABLE IF EXISTS `DataBean`");
            if (AppDatabase_Impl.this.mCallbacks != null) {
              int i = AppDatabase_Impl.this.mCallbacks.size();
              for (byte b = 0; b < i; b++)
                ((RoomDatabase.Callback)AppDatabase_Impl.this.mCallbacks.get(b)).onDestructiveMigration(param1SupportSQLiteDatabase); 
            } 
          }
          
          protected void onCreate(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            if (AppDatabase_Impl.this.mCallbacks != null) {
              int i = AppDatabase_Impl.this.mCallbacks.size();
              for (byte b = 0; b < i; b++)
                ((RoomDatabase.Callback)AppDatabase_Impl.this.mCallbacks.get(b)).onCreate(param1SupportSQLiteDatabase); 
            } 
          }
          
          public void onOpen(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            AppDatabase_Impl.access$602(AppDatabase_Impl.this, param1SupportSQLiteDatabase);
            AppDatabase_Impl.this.internalInitInvalidationTracker(param1SupportSQLiteDatabase);
            if (AppDatabase_Impl.this.mCallbacks != null) {
              int i = AppDatabase_Impl.this.mCallbacks.size();
              for (byte b = 0; b < i; b++)
                ((RoomDatabase.Callback)AppDatabase_Impl.this.mCallbacks.get(b)).onOpen(param1SupportSQLiteDatabase); 
            } 
          }
          
          public void onPostMigrate(SupportSQLiteDatabase param1SupportSQLiteDatabase) {}
          
          public void onPreMigrate(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            DBUtil.dropFtsSyncTriggers(param1SupportSQLiteDatabase);
          }
          
          protected RoomOpenHelper.ValidationResult onValidateSchema(SupportSQLiteDatabase param1SupportSQLiteDatabase) {
            HashMap<Object, Object> hashMap = new HashMap<>(4);
            hashMap.put("id", new TableInfo.Column("id", "INTEGER", true, 1, null, 1));
            hashMap.put("dmId", new TableInfo.Column("dmId", "INTEGER", true, 0, null, 1));
            hashMap.put("gear", new TableInfo.Column("gear", "INTEGER", true, 0, null, 1));
            hashMap.put("value", new TableInfo.Column("value", "TEXT", false, 0, null, 1));
            TableInfo tableInfo2 = new TableInfo("DataBean", hashMap, new HashSet(0), new HashSet(0));
            TableInfo tableInfo1 = TableInfo.read(param1SupportSQLiteDatabase, "DataBean");
            return !tableInfo2.equals(tableInfo1) ? new RoomOpenHelper.ValidationResult(false, "DataBean(com.ltwoo.estep.module.main.GearDataListBean.DataBean).\n Expected:\n" + tableInfo2 + "\n Found:\n" + tableInfo1) : new RoomOpenHelper.ValidationResult(true, null);
          }
        }"c7d4cc8b394da4c5db693b33f721b138", "0430e200bb4289a9bc82a6226429291a");
    SupportSQLiteOpenHelper.Configuration configuration = SupportSQLiteOpenHelper.Configuration.builder(paramDatabaseConfiguration.context).name(paramDatabaseConfiguration.name).callback((SupportSQLiteOpenHelper.Callback)roomOpenHelper).build();
    return paramDatabaseConfiguration.sqliteOpenHelperFactory.create(configuration);
  }
  
  public GearDataDao gearDataDao() {
    // Byte code:
    //   0: aload_0
    //   1: getfield _gearDataDao : Lcom/ltwoo/estep/db/GearDataDao;
    //   4: ifnull -> 12
    //   7: aload_0
    //   8: getfield _gearDataDao : Lcom/ltwoo/estep/db/GearDataDao;
    //   11: areturn
    //   12: aload_0
    //   13: monitorenter
    //   14: aload_0
    //   15: getfield _gearDataDao : Lcom/ltwoo/estep/db/GearDataDao;
    //   18: ifnonnull -> 35
    //   21: new com/ltwoo/estep/db/GearDataDao_Impl
    //   24: astore_1
    //   25: aload_1
    //   26: aload_0
    //   27: invokespecial <init> : (Landroidx/room/RoomDatabase;)V
    //   30: aload_0
    //   31: aload_1
    //   32: putfield _gearDataDao : Lcom/ltwoo/estep/db/GearDataDao;
    //   35: aload_0
    //   36: getfield _gearDataDao : Lcom/ltwoo/estep/db/GearDataDao;
    //   39: astore_1
    //   40: aload_0
    //   41: monitorexit
    //   42: aload_1
    //   43: areturn
    //   44: astore_1
    //   45: aload_0
    //   46: monitorexit
    //   47: aload_1
    //   48: athrow
    // Exception table:
    //   from	to	target	type
    //   14	35	44	finally
    //   35	42	44	finally
    //   45	47	44	finally
  }
  
  public List<Migration> getAutoMigrations(Map<Class<? extends AutoMigrationSpec>, AutoMigrationSpec> paramMap) {
    return Arrays.asList(new Migration[0]);
  }
  
  public Set<Class<? extends AutoMigrationSpec>> getRequiredAutoMigrationSpecs() {
    return new HashSet<>();
  }
  
  protected Map<Class<?>, List<Class<?>>> getRequiredTypeConverters() {
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put(GearDataDao.class, GearDataDao_Impl.getRequiredConverters());
    return (Map)hashMap;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\db\AppDatabase_Impl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */