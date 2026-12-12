package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.listener.assist.Listener1Assist;
import com.liulishuo.okdownload.core.listener.assist.ListenerAssist;
import java.util.List;
import java.util.Map;

public abstract class DownloadListener1 implements DownloadListener, Listener1Assist.Listener1Callback, ListenerAssist {
  final Listener1Assist assist;
  
  public DownloadListener1() {
    this(new Listener1Assist());
  }
  
  DownloadListener1(Listener1Assist paramListener1Assist) {
    this.assist = paramListener1Assist;
    paramListener1Assist.setCallback(this);
  }
  
  public void connectEnd(DownloadTask paramDownloadTask, int paramInt1, int paramInt2, Map<String, List<String>> paramMap) {
    this.assist.connectEnd(paramDownloadTask);
  }
  
  public void connectStart(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {}
  
  public void connectTrialEnd(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {}
  
  public void connectTrialStart(DownloadTask paramDownloadTask, Map<String, List<String>> paramMap) {}
  
  public void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause) {
    this.assist.downloadFromBeginning(paramDownloadTask, paramBreakpointInfo, paramResumeFailedCause);
  }
  
  public void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    this.assist.downloadFromBreakpoint(paramDownloadTask, paramBreakpointInfo);
  }
  
  public void fetchEnd(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
  
  public void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    this.assist.fetchProgress(paramDownloadTask, paramLong);
  }
  
  public void fetchStart(DownloadTask paramDownloadTask, int paramInt, long paramLong) {}
  
  public boolean isAlwaysRecoverAssistModel() {
    return this.assist.isAlwaysRecoverAssistModel();
  }
  
  public void setAlwaysRecoverAssistModel(boolean paramBoolean) {
    this.assist.setAlwaysRecoverAssistModel(paramBoolean);
  }
  
  public void setAlwaysRecoverAssistModelIfNotSet(boolean paramBoolean) {
    this.assist.setAlwaysRecoverAssistModelIfNotSet(paramBoolean);
  }
  
  public final void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    this.assist.taskEnd(paramDownloadTask, paramEndCause, paramException);
  }
  
  public final void taskStart(DownloadTask paramDownloadTask) {
    this.assist.taskStart(paramDownloadTask);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListener1.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */