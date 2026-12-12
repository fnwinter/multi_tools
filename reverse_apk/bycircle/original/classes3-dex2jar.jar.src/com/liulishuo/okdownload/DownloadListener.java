package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.List;
import java.util.Map;

public interface DownloadListener {
  void connectEnd(DownloadTask paramDownloadTask, int paramInt1, int paramInt2, Map<String, List<String>> paramMap);
  
  void connectStart(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap);
  
  void connectTrialEnd(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap);
  
  void connectTrialStart(DownloadTask paramDownloadTask, Map<String, List<String>> paramMap);
  
  void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause);
  
  void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo);
  
  void fetchEnd(DownloadTask paramDownloadTask, int paramInt, long paramLong);
  
  void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong);
  
  void fetchStart(DownloadTask paramDownloadTask, int paramInt, long paramLong);
  
  void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException);
  
  void taskStart(DownloadTask paramDownloadTask);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */