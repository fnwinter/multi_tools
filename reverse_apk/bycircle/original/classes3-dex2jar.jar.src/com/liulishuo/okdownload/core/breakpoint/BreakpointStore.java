package com.liulishuo.okdownload.core.breakpoint;

import com.liulishuo.okdownload.DownloadTask;
import java.io.IOException;

public interface BreakpointStore {
  BreakpointInfo createAndInsert(DownloadTask paramDownloadTask) throws IOException;
  
  BreakpointInfo findAnotherInfoFromCompare(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo);
  
  int findOrCreateId(DownloadTask paramDownloadTask);
  
  BreakpointInfo get(int paramInt);
  
  String getResponseFilename(String paramString);
  
  boolean isFileDirty(int paramInt);
  
  boolean isOnlyMemoryCache();
  
  void remove(int paramInt);
  
  boolean update(BreakpointInfo paramBreakpointInfo) throws IOException;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\BreakpointStore.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */