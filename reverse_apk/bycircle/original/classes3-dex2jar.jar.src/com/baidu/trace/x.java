package com.baidu.trace;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;

final class x implements Runnable {
  private SQLiteDatabase a;
  
  private w b;
  
  x(w paramw, SQLiteDatabase paramSQLiteDatabase) {}
  
  public final void run() {
    Cursor cursor;
    try {
    
    } catch (Exception exception) {
    
    } finally {
      cursor = null;
      SQLiteDatabase sQLiteDatabase = null;
      if (cursor != null)
        cursor.close(); 
      if (sQLiteDatabase != null)
        sQLiteDatabase.close(); 
      if (w.-$$Nest$fgeta(this.b) != null) {
        w.-$$Nest$fgeta(this.b).close();
        w.-$$Nest$fputa(this.b, null);
      } 
      if (w.-$$Nest$fgetb(this.b) != null) {
        w.-$$Nest$fgetb(this.b).deleteDatabase("LBSTRACE.db");
        w.-$$Nest$fputb(this.b, null);
      } 
    } 
    if (cursor != null)
      cursor.close(); 
    if (SYNTHETIC_LOCAL_VARIABLE_4 != null)
      SYNTHETIC_LOCAL_VARIABLE_4.close(); 
    if (w.-$$Nest$fgeta(this.b) != null) {
      w.-$$Nest$fgeta(this.b).close();
      w.-$$Nest$fputa(this.b, null);
    } 
    if (w.-$$Nest$fgetb(this.b) != null) {
      w.-$$Nest$fgetb(this.b).deleteDatabase("LBSTRACE.db");
      w.-$$Nest$fputb(this.b, null);
      return;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\x.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */