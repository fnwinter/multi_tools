package com.baidu.trace;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.baidu.trace.b.a;

public final class w extends SQLiteOpenHelper {
  private SQLiteOpenHelper a = null;
  
  private Context b = null;
  
  public w(Context paramContext) {
    super(paramContext, "BAIDUTRACE.db", null, 3);
    String[] arrayOfString = paramContext.databaseList();
    if (arrayOfString != null && arrayOfString.length != 0) {
      int i = arrayOfString.length;
      boolean bool2 = false;
      byte b = 0;
      boolean bool1 = false;
      while (b < i) {
        String str = arrayOfString[b];
        if ("BAIDUTRACE.db".equals(str)) {
          paramContext.deleteDatabase("LBSTRACE.db");
          bool1 = bool2;
          break;
        } 
        if ("LBSTRACE.db".equals(str))
          bool1 = true; 
        b++;
      } 
      if (bool1) {
        this.b = paramContext;
        this.a = new z(this, paramContext, "LBSTRACE.db", null, 1);
      } 
    } 
  }
  
  protected static void a(SQLiteDatabase paramSQLiteDatabase, String paramString, String[] paramArrayOfString) {
    try {
      paramSQLiteDatabase.execSQL(paramString, (Object[])paramArrayOfString);
    } catch (Exception exception) {}
  }
  
  protected static Cursor b(SQLiteDatabase paramSQLiteDatabase, String paramString, String[] paramArrayOfString) {
    try {
      return paramSQLiteDatabase.rawQuery(paramString, paramArrayOfString);
    } catch (Exception exception) {
      return null;
    } 
  }
  
  public final void onCreate(SQLiteDatabase paramSQLiteDatabase) {
    try {
      paramSQLiteDatabase.execSQL("CREATE TABLE if not exists trace_location (loc_time INTEGER, entity_name VARCHAR(128), location_data BLOB);");
      paramSQLiteDatabase.execSQL("CREATE TABLE if not exists trace_fence (fence_id INTEGER PRIMARY KEY AUTOINCREMENT, fence_name VARCHAR(128), monitored_person VARCHAR(128), coord_type VARCHAR(16), denoise INTEGER, fence_shape VARCHAR(16), create_time VARCHAR(32), modify_time VARCHAR(32), monitored_status VARCHAR(16), fence_extern_info TEXT);");
      paramSQLiteDatabase.execSQL("CREATE TABLE if not exists trace_fence_alarm (fence_id INTEGER, fence_name VARCHAR(128), monitored_person VARCHAR(128), monitored_action VARCHAR(16), create_time INTEGER, cur_point TEXT, pre_point TEXT);");
    } catch (Exception exception) {}
    if (this.a == null)
      return; 
    if (a.a == null)
      return; 
    a.a.execute(new x(this, paramSQLiteDatabase));
  }
  
  public final void onDowngrade(SQLiteDatabase paramSQLiteDatabase, int paramInt1, int paramInt2) {
    super.onDowngrade(paramSQLiteDatabase, paramInt1, paramInt2);
  }
  
  public final void onUpgrade(SQLiteDatabase paramSQLiteDatabase, int paramInt1, int paramInt2) {
    if (a.a == null)
      return; 
    a.a.execute(new y(this, paramInt1, paramInt2, paramSQLiteDatabase));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\w.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */