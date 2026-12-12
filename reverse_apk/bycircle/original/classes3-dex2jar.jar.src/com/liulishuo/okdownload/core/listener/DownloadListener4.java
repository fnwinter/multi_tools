package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.listener.assist.Listener4Assist;
import com.liulishuo.okdownload.core.listener.assist.ListenerAssist;
import com.liulishuo.okdownload.core.listener.assist.ListenerModelHandler;
import java.util.List;
import java.util.Map;

public abstract class DownloadListener4 implements DownloadListener, Listener4Assist.Listener4Callback, ListenerAssist {
  final Listener4Assist assist;
  
  public DownloadListener4() {
    this(new Listener4Assist(new Listener4ModelCreator()));
  }
  
  DownloadListener4(Listener4Assist paramListener4Assist) {
    this.assist = paramListener4Assist;
    paramListener4Assist.setCallback(this);
  }
  
  public void connectTrialEnd(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {}
  
  public void connectTrialStart(DownloadTask paramDownloadTask, Map<String, List<String>> paramMap) {}
  
  public final void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause) {
    this.assist.infoReady(paramDownloadTask, paramBreakpointInfo, false);
  }
  
  public final void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    this.assist.infoReady(paramDownloadTask, paramBreakpointInfo, true);
  }
  
  public void fetchEnd(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    this.assist.fetchEnd(paramDownloadTask, paramInt);
  }
  
  public final void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    this.assist.fetchProgress(paramDownloadTask, paramInt, paramLong);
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
  
  public void setAssistExtend(Listener4Assist.AssistExtend paramAssistExtend) {
    this.assist.setAssistExtend(paramAssistExtend);
  }
  
  public final void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    this.assist.taskEnd(paramDownloadTask, paramEndCause, paramException);
  }
  
  static class Listener4ModelCreator implements ListenerModelHandler.ModelCreator<Listener4Assist.Listener4Model> {
    public Listener4Assist.Listener4Model create(int param1Int) {
      return new Listener4Assist.Listener4Model(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListener4.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */