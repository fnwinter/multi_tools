package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.List;
import java.util.Map;

public abstract class DownloadListener2 implements DownloadListener {
  public void connectEnd(DownloadTask paramDownloadTask, int paramInt1, int paramInt2, Map<String, List<String>> paramMap) {}
  
  public void connectStart(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {}
  
  public void connectTrialEnd(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {}
  
  public void connectTrialStart(DownloadTask paramDownloadTask, Map<String, List<String>> paramMap) {}
  
  public void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause) {}
  
  public void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {}
  
  public void fetchEnd(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
  
  public void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
  
  public void fetchStart(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListener2.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */