package com.liulishuo.okdownload.core.breakpoint;

import com.liulishuo.okdownload.core.cause.EndCause;
import java.io.IOException;

public interface DownloadStore extends BreakpointStore {
  BreakpointInfo getAfterCompleted(int paramInt);
  
  boolean markFileClear(int paramInt);
  
  boolean markFileDirty(int paramInt);
  
  void onSyncToFilesystemSuccess(BreakpointInfo paramBreakpointInfo, int paramInt, long paramLong) throws IOException;
  
  void onTaskEnd(int paramInt, EndCause paramEndCause, Exception paramException);
  
  void onTaskStart(int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\DownloadStore.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */