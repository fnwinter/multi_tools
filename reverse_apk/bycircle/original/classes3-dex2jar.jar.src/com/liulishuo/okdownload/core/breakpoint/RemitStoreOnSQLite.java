package com.liulishuo.okdownload.core.breakpoint;

import android.database.sqlite.SQLiteDatabase;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.cause.EndCause;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

public class RemitStoreOnSQLite implements RemitSyncExecutor.RemitAgent, DownloadStore {
  private static final String TAG = "RemitStoreOnSQLite";
  
  private final BreakpointStoreOnSQLite onSQLiteWrapper;
  
  private final RemitSyncToDBHelper remitHelper = new RemitSyncToDBHelper(this);
  
  private final BreakpointSQLiteHelper sqLiteHelper;
  
  private final DownloadStore sqliteCache;
  
  RemitStoreOnSQLite(BreakpointStoreOnSQLite paramBreakpointStoreOnSQLite) {
    this.onSQLiteWrapper = paramBreakpointStoreOnSQLite;
    this.sqliteCache = paramBreakpointStoreOnSQLite.onCache;
    this.sqLiteHelper = paramBreakpointStoreOnSQLite.helper;
  }
  
  RemitStoreOnSQLite(RemitSyncToDBHelper paramRemitSyncToDBHelper, BreakpointStoreOnSQLite paramBreakpointStoreOnSQLite, DownloadStore paramDownloadStore, BreakpointSQLiteHelper paramBreakpointSQLiteHelper) {
    this.onSQLiteWrapper = paramBreakpointStoreOnSQLite;
    this.sqliteCache = paramDownloadStore;
    this.sqLiteHelper = paramBreakpointSQLiteHelper;
  }
  
  public static void setRemitToDBDelayMillis(int paramInt) {
    BreakpointStore breakpointStore = OkDownload.with().breakpointStore();
    if (breakpointStore instanceof RemitStoreOnSQLite) {
      paramInt = Math.max(0, paramInt);
      ((RemitStoreOnSQLite)breakpointStore).remitHelper.delayMillis = paramInt;
      return;
    } 
    throw new IllegalStateException("The current store is " + breakpointStore + " not RemitStoreOnSQLite!");
  }
  
  public BreakpointInfo createAndInsert(DownloadTask paramDownloadTask) throws IOException {
    return this.remitHelper.isNotFreeToDatabase(paramDownloadTask.getId()) ? this.sqliteCache.createAndInsert(paramDownloadTask) : this.onSQLiteWrapper.createAndInsert(paramDownloadTask);
  }
  
  public BreakpointInfo findAnotherInfoFromCompare(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    return this.onSQLiteWrapper.findAnotherInfoFromCompare(paramDownloadTask, paramBreakpointInfo);
  }
  
  public int findOrCreateId(DownloadTask paramDownloadTask) {
    return this.onSQLiteWrapper.findOrCreateId(paramDownloadTask);
  }
  
  public BreakpointInfo get(int paramInt) {
    return this.onSQLiteWrapper.get(paramInt);
  }
  
  public BreakpointInfo getAfterCompleted(int paramInt) {
    return null;
  }
  
  public String getResponseFilename(String paramString) {
    return this.onSQLiteWrapper.getResponseFilename(paramString);
  }
  
  public boolean isFileDirty(int paramInt) {
    return this.onSQLiteWrapper.isFileDirty(paramInt);
  }
  
  public boolean isOnlyMemoryCache() {
    return false;
  }
  
  public boolean markFileClear(int paramInt) {
    return this.onSQLiteWrapper.markFileClear(paramInt);
  }
  
  public boolean markFileDirty(int paramInt) {
    return this.onSQLiteWrapper.markFileDirty(paramInt);
  }
  
  public void onSyncToFilesystemSuccess(BreakpointInfo paramBreakpointInfo, int paramInt, long paramLong) throws IOException {
    if (this.remitHelper.isNotFreeToDatabase(paramBreakpointInfo.getId())) {
      this.sqliteCache.onSyncToFilesystemSuccess(paramBreakpointInfo, paramInt, paramLong);
      return;
    } 
    this.onSQLiteWrapper.onSyncToFilesystemSuccess(paramBreakpointInfo, paramInt, paramLong);
  }
  
  public void onTaskEnd(int paramInt, EndCause paramEndCause, Exception paramException) {
    this.sqliteCache.onTaskEnd(paramInt, paramEndCause, paramException);
    if (paramEndCause == EndCause.COMPLETED) {
      this.remitHelper.discard(paramInt);
    } else {
      this.remitHelper.endAndEnsureToDB(paramInt);
    } 
  }
  
  public void onTaskStart(int paramInt) {
    this.onSQLiteWrapper.onTaskStart(paramInt);
    this.remitHelper.onTaskStart(paramInt);
  }
  
  public void remove(int paramInt) {
    this.sqliteCache.remove(paramInt);
    this.remitHelper.discard(paramInt);
  }
  
  public void removeInfo(int paramInt) {
    this.sqLiteHelper.removeInfo(paramInt);
  }
  
  public void syncCacheToDB(int paramInt) throws IOException {
    this.sqLiteHelper.removeInfo(paramInt);
    BreakpointInfo breakpointInfo = this.sqliteCache.get(paramInt);
    if (breakpointInfo != null && breakpointInfo.getFilename() != null && breakpointInfo.getTotalOffset() > 0L)
      this.sqLiteHelper.insert(breakpointInfo); 
  }
  
  public void syncCacheToDB(List<Integer> paramList) throws IOException {
    SQLiteDatabase sQLiteDatabase = this.sqLiteHelper.getWritableDatabase();
    sQLiteDatabase.beginTransaction();
    try {
      Iterator<Integer> iterator = paramList.iterator();
      while (iterator.hasNext())
        syncCacheToDB(((Integer)iterator.next()).intValue()); 
      sQLiteDatabase.setTransactionSuccessful();
      return;
    } finally {
      sQLiteDatabase.endTransaction();
    } 
  }
  
  public boolean update(BreakpointInfo paramBreakpointInfo) throws IOException {
    return this.remitHelper.isNotFreeToDatabase(paramBreakpointInfo.getId()) ? this.sqliteCache.update(paramBreakpointInfo) : this.onSQLiteWrapper.update(paramBreakpointInfo);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\RemitStoreOnSQLite.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */