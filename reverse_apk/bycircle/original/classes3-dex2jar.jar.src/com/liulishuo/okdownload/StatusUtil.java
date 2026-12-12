package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointStore;
import com.liulishuo.okdownload.core.dispatcher.DownloadDispatcher;
import java.io.File;

public class StatusUtil {
  static DownloadTask createFinder(String paramString1, String paramString2, String paramString3) {
    return (new DownloadTask.Builder(paramString1, paramString2, paramString3)).build();
  }
  
  public static BreakpointInfo getCurrentInfo(DownloadTask paramDownloadTask) {
    BreakpointStore breakpointStore = OkDownload.with().breakpointStore();
    BreakpointInfo breakpointInfo = breakpointStore.get(breakpointStore.findOrCreateId(paramDownloadTask));
    if (breakpointInfo == null) {
      breakpointInfo = null;
    } else {
      breakpointInfo = breakpointInfo.copy();
    } 
    return breakpointInfo;
  }
  
  public static BreakpointInfo getCurrentInfo(String paramString1, String paramString2, String paramString3) {
    return getCurrentInfo(createFinder(paramString1, paramString2, paramString3));
  }
  
  public static Status getStatus(DownloadTask paramDownloadTask) {
    Status status = isCompletedOrUnknown(paramDownloadTask);
    if (status == Status.COMPLETED)
      return Status.COMPLETED; 
    DownloadDispatcher downloadDispatcher = OkDownload.with().downloadDispatcher();
    return downloadDispatcher.isPending(paramDownloadTask) ? Status.PENDING : (downloadDispatcher.isRunning(paramDownloadTask) ? Status.RUNNING : status);
  }
  
  public static Status getStatus(String paramString1, String paramString2, String paramString3) {
    return getStatus(createFinder(paramString1, paramString2, paramString3));
  }
  
  public static boolean isCompleted(DownloadTask paramDownloadTask) {
    boolean bool;
    if (isCompletedOrUnknown(paramDownloadTask) == Status.COMPLETED) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isCompleted(String paramString1, String paramString2, String paramString3) {
    return isCompleted(createFinder(paramString1, paramString2, paramString3));
  }
  
  public static Status isCompletedOrUnknown(DownloadTask paramDownloadTask) {
    BreakpointStore breakpointStore = OkDownload.with().breakpointStore();
    BreakpointInfo breakpointInfo = breakpointStore.get(paramDownloadTask.getId());
    String str = paramDownloadTask.getFilename();
    File file1 = paramDownloadTask.getParentFile();
    File file2 = paramDownloadTask.getFile();
    if (breakpointInfo != null) {
      if (!breakpointInfo.isChunked() && breakpointInfo.getTotalLength() <= 0L)
        return Status.UNKNOWN; 
      if (file2 != null && file2.equals(breakpointInfo.getFile()) && file2.exists() && breakpointInfo.getTotalOffset() == breakpointInfo.getTotalLength())
        return Status.COMPLETED; 
      if (str == null && breakpointInfo.getFile() != null && breakpointInfo.getFile().exists())
        return Status.IDLE; 
      if (file2 != null && file2.equals(breakpointInfo.getFile()) && file2.exists())
        return Status.IDLE; 
    } else {
      if (breakpointStore.isOnlyMemoryCache() || breakpointStore.isFileDirty(paramDownloadTask.getId()))
        return Status.UNKNOWN; 
      if (file2 != null && file2.exists())
        return Status.COMPLETED; 
      String str1 = breakpointStore.getResponseFilename(paramDownloadTask.getUrl());
      if (str1 != null && (new File(file1, str1)).exists())
        return Status.COMPLETED; 
    } 
    return Status.UNKNOWN;
  }
  
  public static boolean isSameTaskPendingOrRunning(DownloadTask paramDownloadTask) {
    boolean bool;
    if (OkDownload.with().downloadDispatcher().findSameTask(paramDownloadTask) != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public enum Status {
    COMPLETED, IDLE, PENDING, RUNNING, UNKNOWN;
    
    private static final Status[] $VALUES;
    
    static {
      Status status4 = new Status("PENDING", 0);
      PENDING = status4;
      Status status1 = new Status("RUNNING", 1);
      RUNNING = status1;
      Status status3 = new Status("COMPLETED", 2);
      COMPLETED = status3;
      Status status5 = new Status("IDLE", 3);
      IDLE = status5;
      Status status2 = new Status("UNKNOWN", 4);
      UNKNOWN = status2;
      $VALUES = new Status[] { status4, status1, status3, status5, status2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\StatusUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */