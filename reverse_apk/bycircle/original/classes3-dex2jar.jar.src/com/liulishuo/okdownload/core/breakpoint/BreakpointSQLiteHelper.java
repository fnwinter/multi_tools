package com.liulishuo.okdownload.core.breakpoint;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.SparseArray;
import com.liulishuo.okdownload.core.exception.SQLiteException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

public class BreakpointSQLiteHelper extends SQLiteOpenHelper {
  private static final String BLOCK_TABLE_NAME = "block";
  
  private static final String BREAKPOINT_TABLE_NAME = "breakpoint";
  
  private static final String NAME = "okdownload-breakpoint.db";
  
  private static final String RESPONSE_FILENAME_TABLE_NAME = "okdownloadResponseFilename";
  
  static final String TASK_FILE_DIRTY_TABLE_NAME = "taskFileDirty";
  
  private static final int VERSION = 3;
  
  public BreakpointSQLiteHelper(Context paramContext) {
    super(paramContext, "okdownload-breakpoint.db", null, 3);
  }
  
  private static ContentValues toValues(int paramInt1, int paramInt2, BlockInfo paramBlockInfo) {
    ContentValues contentValues = new ContentValues();
    contentValues.put("breakpoint_id", Integer.valueOf(paramInt1));
    contentValues.put("block_index", Integer.valueOf(paramInt2));
    contentValues.put("start_offset", Long.valueOf(paramBlockInfo.getStartOffset()));
    contentValues.put("content_length", Long.valueOf(paramBlockInfo.getContentLength()));
    contentValues.put("current_offset", Long.valueOf(paramBlockInfo.getCurrentOffset()));
    return contentValues;
  }
  
  private static ContentValues toValues(BreakpointInfo paramBreakpointInfo) {
    ContentValues contentValues = new ContentValues();
    contentValues.put("id", Integer.valueOf(paramBreakpointInfo.id));
    contentValues.put("url", paramBreakpointInfo.getUrl());
    contentValues.put("etag", paramBreakpointInfo.getEtag());
    contentValues.put("parent_path", paramBreakpointInfo.parentFile.getAbsolutePath());
    contentValues.put("filename", paramBreakpointInfo.getFilename());
    contentValues.put("task_only_parent_path", Integer.valueOf(paramBreakpointInfo.isTaskOnlyProvidedParentPath()));
    contentValues.put("chunked", Integer.valueOf(paramBreakpointInfo.isChunked()));
    return contentValues;
  }
  
  public void insert(BreakpointInfo paramBreakpointInfo) throws IOException {
    int i = paramBreakpointInfo.getBlockCount();
    SQLiteDatabase sQLiteDatabase = getWritableDatabase();
    byte b = 0;
    while (b < i) {
      BlockInfo blockInfo = paramBreakpointInfo.getBlock(b);
      if (sQLiteDatabase.insert("block", null, toValues(paramBreakpointInfo.id, b, blockInfo)) != -1L) {
        b++;
        continue;
      } 
      throw new SQLiteException("insert block " + blockInfo + " failed!");
    } 
    if (sQLiteDatabase.insert("breakpoint", null, toValues(paramBreakpointInfo)) != -1L)
      return; 
    throw new SQLiteException("insert info " + paramBreakpointInfo + " failed!");
  }
  
  public List<Integer> loadDirtyFileList() {
    ArrayList<Integer> arrayList = new ArrayList();
    Cursor cursor = null;
    try {
      Cursor cursor1 = getWritableDatabase().rawQuery("SELECT * FROM taskFileDirty", null);
      while (true) {
        cursor = cursor1;
        if (cursor1.moveToNext()) {
          cursor = cursor1;
          arrayList.add(Integer.valueOf(cursor1.getInt(cursor1.getColumnIndex("id"))));
          continue;
        } 
        return arrayList;
      } 
    } finally {
      if (cursor != null)
        cursor.close(); 
    } 
  }
  
  public HashMap<String, String> loadResponseFilenameToMap() {
    null = getWritableDatabase();
    HashMap<Object, Object> hashMap = new HashMap<>();
    Cursor cursor = null;
    try {
      Cursor cursor1 = null.rawQuery("SELECT * FROM okdownloadResponseFilename", null);
      while (true) {
        cursor = cursor1;
        if (cursor1.moveToNext()) {
          cursor = cursor1;
          hashMap.put(cursor1.getString(cursor1.getColumnIndex("url")), cursor1.getString(cursor1.getColumnIndex("filename")));
          continue;
        } 
        return (HashMap)hashMap;
      } 
    } finally {
      if (cursor != null)
        cursor.close(); 
    } 
  }
  
  public SparseArray<BreakpointInfo> loadToCache() {
    SparseArray<BreakpointInfo> sparseArray1;
    ArrayList<BlockInfoRow> arrayList1;
    SparseArray<BreakpointInfo> sparseArray2;
    SQLiteDatabase sQLiteDatabase = getWritableDatabase();
    ArrayList<BreakpointInfoRow> arrayList = new ArrayList();
    ArrayList<BlockInfoRow> arrayList2 = new ArrayList();
    Cursor cursor1 = null;
    Cursor cursor2 = null;
    try {
      Cursor cursor = sQLiteDatabase.rawQuery("SELECT * FROM breakpoint", null);
      while (true) {
        Iterator<BreakpointInfoRow> iterator;
        cursor1 = cursor2;
        try {
          if (cursor.moveToNext()) {
            cursor1 = cursor2;
            BreakpointInfoRow breakpointInfoRow = new BreakpointInfoRow();
            cursor1 = cursor2;
            this(cursor);
            cursor1 = cursor2;
            arrayList.add(breakpointInfoRow);
            continue;
          } 
          cursor1 = cursor2;
          cursor2 = sQLiteDatabase.rawQuery("SELECT * FROM block", null);
          while (true) {
            cursor1 = cursor2;
            if (cursor2.moveToNext()) {
              cursor1 = cursor2;
              BlockInfoRow blockInfoRow = new BlockInfoRow();
              cursor1 = cursor2;
              this(cursor2);
              cursor1 = cursor2;
              arrayList2.add(blockInfoRow);
              continue;
            } 
            if (cursor != null)
              cursor.close(); 
            if (cursor2 != null)
              cursor2.close(); 
            return sparseArray1;
          } 
          break;
        } finally {}
        if (iterator != null)
          iterator.close(); 
        if (sparseArray1 != null)
          sparseArray1.close(); 
        throw cursor2;
      } 
    } finally {
      cursor2 = null;
      arrayList2 = null;
      sparseArray2 = sparseArray1;
    } 
    if (sparseArray2 != null)
      sparseArray2.close(); 
    if (arrayList1 != null)
      arrayList1.close(); 
    throw cursor2;
  }
  
  public void markFileClear(int paramInt) {
    getWritableDatabase().delete("taskFileDirty", "id = ?", new String[] { String.valueOf(paramInt) });
  }
  
  public void markFileDirty(int paramInt) {
    SQLiteDatabase sQLiteDatabase = getWritableDatabase();
    ContentValues contentValues = new ContentValues(1);
    contentValues.put("id", Integer.valueOf(paramInt));
    sQLiteDatabase.insert("taskFileDirty", null, contentValues);
  }
  
  public void onCreate(SQLiteDatabase paramSQLiteDatabase) {
    paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS breakpoint( id INTEGER PRIMARY KEY, url VARCHAR NOT NULL, etag VARCHAR, parent_path VARCHAR NOT NULL, filename VARCHAR, task_only_parent_path TINYINT(1) DEFAULT 0, chunked TINYINT(1) DEFAULT 0)");
    paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS block( id INTEGER PRIMARY KEY AUTOINCREMENT, breakpoint_id INTEGER, block_index INTEGER, start_offset INTEGER, content_length INTEGER, current_offset INTEGER)");
    paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS okdownloadResponseFilename( url VARCHAR NOT NULL PRIMARY KEY, filename VARCHAR NOT NULL)");
    paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS taskFileDirty( id INTEGER PRIMARY KEY)");
  }
  
  public void onDowngrade(SQLiteDatabase paramSQLiteDatabase, int paramInt1, int paramInt2) {}
  
  public void onOpen(SQLiteDatabase paramSQLiteDatabase) {
    super.onOpen(paramSQLiteDatabase);
    setWriteAheadLoggingEnabled(true);
  }
  
  public void onUpgrade(SQLiteDatabase paramSQLiteDatabase, int paramInt1, int paramInt2) {
    if (paramInt1 == 1 && paramInt2 == 2)
      paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS okdownloadResponseFilename( url VARCHAR NOT NULL PRIMARY KEY, filename VARCHAR NOT NULL)"); 
    if (paramInt1 <= 2)
      paramSQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS taskFileDirty( id INTEGER PRIMARY KEY)"); 
  }
  
  public void removeBlock(int paramInt) {
    getWritableDatabase().delete("block", "breakpoint_id = ?", new String[] { String.valueOf(paramInt) });
  }
  
  public void removeInfo(int paramInt) {
    getWritableDatabase().delete("breakpoint", "id = ?", new String[] { String.valueOf(paramInt) });
    removeBlock(paramInt);
  }
  
  public void updateBlockIncrease(BreakpointInfo paramBreakpointInfo, int paramInt, long paramLong) {
    ContentValues contentValues = new ContentValues();
    contentValues.put("current_offset", Long.valueOf(paramLong));
    getWritableDatabase().update("block", contentValues, "breakpoint_id = ? AND block_index = ?", new String[] { Integer.toString(paramBreakpointInfo.id), Integer.toString(paramInt) });
  }
  
  public void updateFilename(String paramString1, String paramString2) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getWritableDatabase : ()Landroid/database/sqlite/SQLiteDatabase;
    //   4: astore #6
    //   6: new android/content/ContentValues
    //   9: dup
    //   10: iconst_2
    //   11: invokespecial <init> : (I)V
    //   14: astore #7
    //   16: aload #7
    //   18: ldc 'url'
    //   20: aload_1
    //   21: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   24: aload #7
    //   26: ldc 'filename'
    //   28: aload_2
    //   29: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   32: aload_1
    //   33: invokevirtual intern : ()Ljava/lang/String;
    //   36: astore #5
    //   38: aload #5
    //   40: monitorenter
    //   41: aconst_null
    //   42: astore_3
    //   43: aload #6
    //   45: ldc_w 'SELECT filename FROM okdownloadResponseFilename WHERE url = ?'
    //   48: iconst_1
    //   49: anewarray java/lang/String
    //   52: dup
    //   53: iconst_0
    //   54: aload_1
    //   55: aastore
    //   56: invokevirtual rawQuery : (Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    //   59: astore #4
    //   61: aload #4
    //   63: invokeinterface moveToFirst : ()Z
    //   68: ifeq -> 108
    //   71: aload_2
    //   72: aload #4
    //   74: aload #4
    //   76: ldc 'filename'
    //   78: invokeinterface getColumnIndex : (Ljava/lang/String;)I
    //   83: invokeinterface getString : (I)Ljava/lang/String;
    //   88: invokevirtual equals : (Ljava/lang/Object;)Z
    //   91: ifne -> 119
    //   94: aload #6
    //   96: ldc 'okdownloadResponseFilename'
    //   98: aconst_null
    //   99: aload #7
    //   101: invokevirtual replace : (Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    //   104: pop2
    //   105: goto -> 119
    //   108: aload #6
    //   110: ldc 'okdownloadResponseFilename'
    //   112: aconst_null
    //   113: aload #7
    //   115: invokevirtual insert : (Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    //   118: pop2
    //   119: aload #4
    //   121: ifnull -> 131
    //   124: aload #4
    //   126: invokeinterface close : ()V
    //   131: aload #5
    //   133: monitorexit
    //   134: return
    //   135: astore_1
    //   136: aload #4
    //   138: astore_2
    //   139: goto -> 145
    //   142: astore_1
    //   143: aload_3
    //   144: astore_2
    //   145: aload_2
    //   146: ifnull -> 155
    //   149: aload_2
    //   150: invokeinterface close : ()V
    //   155: aload_1
    //   156: athrow
    //   157: astore_1
    //   158: aload #5
    //   160: monitorexit
    //   161: aload_1
    //   162: athrow
    // Exception table:
    //   from	to	target	type
    //   43	61	142	finally
    //   61	105	135	finally
    //   108	119	135	finally
    //   124	131	157	finally
    //   131	134	157	finally
    //   149	155	157	finally
    //   155	157	157	finally
    //   158	161	157	finally
  }
  
  public void updateInfo(BreakpointInfo paramBreakpointInfo) throws IOException {
    SQLiteDatabase sQLiteDatabase = getWritableDatabase();
    sQLiteDatabase.beginTransaction();
    Cursor cursor2 = null;
    Cursor cursor1 = cursor2;
    try {
      SQLiteDatabase sQLiteDatabase1 = getWritableDatabase();
      cursor1 = cursor2;
      StringBuilder stringBuilder = new StringBuilder();
      cursor1 = cursor2;
      this("SELECT id FROM breakpoint WHERE id =");
      cursor1 = cursor2;
      cursor2 = sQLiteDatabase1.rawQuery(stringBuilder.append(paramBreakpointInfo.id).append(" LIMIT 1").toString(), null);
      cursor1 = cursor2;
      boolean bool = cursor2.moveToNext();
      if (!bool)
        return; 
      cursor1 = cursor2;
      removeInfo(paramBreakpointInfo.id);
      cursor1 = cursor2;
      insert(paramBreakpointInfo);
      cursor1 = cursor2;
      sQLiteDatabase.setTransactionSuccessful();
      return;
    } finally {
      if (cursor1 != null)
        cursor1.close(); 
      sQLiteDatabase.endTransaction();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointSQLiteHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */