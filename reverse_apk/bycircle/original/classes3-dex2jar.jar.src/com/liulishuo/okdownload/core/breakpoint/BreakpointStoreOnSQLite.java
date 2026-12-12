package com.liulishuo.okdownload.core.breakpoint;

import android.content.Context;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.cause.EndCause;
import java.io.IOException;

public class BreakpointStoreOnSQLite implements DownloadStore {
  private static final String TAG = "BreakpointStoreOnSQLite";
  
  protected final BreakpointSQLiteHelper helper;
  
  protected final BreakpointStoreOnCache onCache;
  
  public BreakpointStoreOnSQLite(Context paramContext) {
    BreakpointSQLiteHelper breakpointSQLiteHelper = new BreakpointSQLiteHelper(paramContext.getApplicationContext());
    this.helper = breakpointSQLiteHelper;
    this.onCache = new BreakpointStoreOnCache(breakpointSQLiteHelper.loadToCache(), breakpointSQLiteHelper.loadDirtyFileList(), breakpointSQLiteHelper.loadResponseFilenameToMap());
  }
  
  BreakpointStoreOnSQLite(BreakpointSQLiteHelper paramBreakpointSQLiteHelper, BreakpointStoreOnCache paramBreakpointStoreOnCache) {
    this.helper = paramBreakpointSQLiteHelper;
    this.onCache = paramBreakpointStoreOnCache;
  }
  
  void close() {
    this.helper.close();
  }
  
  public BreakpointInfo createAndInsert(DownloadTask paramDownloadTask) throws IOException {
    BreakpointInfo breakpointInfo = this.onCache.createAndInsert(paramDownloadTask);
    this.helper.insert(breakpointInfo);
    return breakpointInfo;
  }
  
  public DownloadStore createRemitSelf() {
    return new RemitStoreOnSQLite(this);
  }
  
  public BreakpointInfo findAnotherInfoFromCompare(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    return this.onCache.findAnotherInfoFromCompare(paramDownloadTask, paramBreakpointInfo);
  }
  
  public int findOrCreateId(DownloadTask paramDownloadTask) {
    return this.onCache.findOrCreateId(paramDownloadTask);
  }
  
  public BreakpointInfo get(int paramInt) {
    return this.onCache.get(paramInt);
  }
  
  public BreakpointInfo getAfterCompleted(int paramInt) {
    return null;
  }
  
  public String getResponseFilename(String paramString) {
    return this.onCache.getResponseFilename(paramString);
  }
  
  public boolean isFileDirty(int paramInt) {
    return this.onCache.isFileDirty(paramInt);
  }
  
  public boolean isOnlyMemoryCache() {
    return false;
  }
  
  public boolean markFileClear(int paramInt) {
    if (this.onCache.markFileClear(paramInt)) {
      this.helper.markFileClear(paramInt);
      return true;
    } 
    return false;
  }
  
  public boolean markFileDirty(int paramInt) {
    if (this.onCache.markFileDirty(paramInt)) {
      this.helper.markFileDirty(paramInt);
      return true;
    } 
    return false;
  }
  
  public void onSyncToFilesystemSuccess(BreakpointInfo paramBreakpointInfo, int paramInt, long paramLong) throws IOException {
    this.onCache.onSyncToFilesystemSuccess(paramBreakpointInfo, paramInt, paramLong);
    paramLong = paramBreakpointInfo.getBlock(paramInt).getCurrentOffset();
    this.helper.updateBlockIncrease(paramBreakpointInfo, paramInt, paramLong);
  }
  
  public void onTaskEnd(int paramInt, EndCause paramEndCause, Exception paramException) {
    this.onCache.onTaskEnd(paramInt, paramEndCause, paramException);
    if (paramEndCause == EndCause.COMPLETED)
      this.helper.removeInfo(paramInt); 
  }
  
  public void onTaskStart(int paramInt) {
    this.onCache.onTaskStart(paramInt);
  }
  
  public void remove(int paramInt) {
    this.onCache.remove(paramInt);
    this.helper.removeInfo(paramInt);
  }
  
  public boolean update(BreakpointInfo paramBreakpointInfo) throws IOException {
    boolean bool = this.onCache.update(paramBreakpointInfo);
    this.helper.updateInfo(paramBreakpointInfo);
    String str = paramBreakpointInfo.getFilename();
    Util.d("BreakpointStoreOnSQLite", "update " + paramBreakpointInfo);
    if (paramBreakpointInfo.isTaskOnlyProvidedParentPath() && str != null)
      this.helper.updateFilename(paramBreakpointInfo.getUrl(), str); 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointStoreOnSQLite.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */