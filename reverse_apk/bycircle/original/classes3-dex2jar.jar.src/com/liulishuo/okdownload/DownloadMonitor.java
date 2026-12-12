package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;

public interface DownloadMonitor {
  void taskDownloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause);
  
  void taskDownloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo);
  
  void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException);
  
  void taskStart(DownloadTask paramDownloadTask);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadMonitor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */