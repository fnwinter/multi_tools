package com.liulishuo.okdownload.core.listener.assist;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.concurrent.atomic.AtomicLong;

public class Listener1Assist implements ListenerAssist, ListenerModelHandler.ModelCreator<Listener1Assist.Listener1Model> {
  private Listener1Callback callback;
  
  private final ListenerModelHandler<Listener1Model> modelHandler = new ListenerModelHandler<>(this);
  
  public Listener1Assist() {}
  
  Listener1Assist(ListenerModelHandler<Listener1Model> paramListenerModelHandler) {}
  
  public void connectEnd(DownloadTask paramDownloadTask) {
    Listener1Model listener1Model = this.modelHandler.getOrRecoverModel(paramDownloadTask, paramDownloadTask.getInfo());
    if (listener1Model == null)
      return; 
    if (listener1Model.isFromResumed.booleanValue() && listener1Model.isFirstConnect.booleanValue())
      listener1Model.isFirstConnect = Boolean.valueOf(false); 
    Listener1Callback listener1Callback = this.callback;
    if (listener1Callback != null)
      listener1Callback.connected(paramDownloadTask, listener1Model.blockCount, listener1Model.currentOffset.get(), listener1Model.totalLength); 
  }
  
  public Listener1Model create(int paramInt) {
    return new Listener1Model(paramInt);
  }
  
  public void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause) {
    Listener1Model listener1Model = this.modelHandler.getOrRecoverModel(paramDownloadTask, paramBreakpointInfo);
    if (listener1Model == null)
      return; 
    listener1Model.onInfoValid(paramBreakpointInfo);
    if (listener1Model.isStarted.booleanValue()) {
      Listener1Callback listener1Callback = this.callback;
      if (listener1Callback != null)
        listener1Callback.retry(paramDownloadTask, paramResumeFailedCause); 
    } 
    listener1Model.isStarted = Boolean.valueOf(true);
    listener1Model.isFromResumed = Boolean.valueOf(false);
    listener1Model.isFirstConnect = Boolean.valueOf(true);
  }
  
  public void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    Listener1Model listener1Model = this.modelHandler.getOrRecoverModel(paramDownloadTask, paramBreakpointInfo);
    if (listener1Model == null)
      return; 
    listener1Model.onInfoValid(paramBreakpointInfo);
    listener1Model.isStarted = Boolean.valueOf(true);
    listener1Model.isFromResumed = Boolean.valueOf(true);
    listener1Model.isFirstConnect = Boolean.valueOf(true);
  }
  
  public void fetchProgress(DownloadTask paramDownloadTask, long paramLong) {
    Listener1Model listener1Model = this.modelHandler.getOrRecoverModel(paramDownloadTask, paramDownloadTask.getInfo());
    if (listener1Model == null)
      return; 
    listener1Model.currentOffset.addAndGet(paramLong);
    Listener1Callback listener1Callback = this.callback;
    if (listener1Callback != null)
      listener1Callback.progress(paramDownloadTask, listener1Model.currentOffset.get(), listener1Model.totalLength); 
  }
  
  public boolean isAlwaysRecoverAssistModel() {
    return this.modelHandler.isAlwaysRecoverAssistModel();
  }
  
  public void setAlwaysRecoverAssistModel(boolean paramBoolean) {
    this.modelHandler.setAlwaysRecoverAssistModel(paramBoolean);
  }
  
  public void setAlwaysRecoverAssistModelIfNotSet(boolean paramBoolean) {
    this.modelHandler.setAlwaysRecoverAssistModelIfNotSet(paramBoolean);
  }
  
  public void setCallback(Listener1Callback paramListener1Callback) {
    this.callback = paramListener1Callback;
  }
  
  public void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    Listener1Model listener1Model = this.modelHandler.removeOrCreate(paramDownloadTask, paramDownloadTask.getInfo());
    Listener1Callback listener1Callback = this.callback;
    if (listener1Callback != null)
      listener1Callback.taskEnd(paramDownloadTask, paramEndCause, paramException, listener1Model); 
  }
  
  public void taskStart(DownloadTask paramDownloadTask) {
    Listener1Model listener1Model = this.modelHandler.addAndGetModel(paramDownloadTask, null);
    Listener1Callback listener1Callback = this.callback;
    if (listener1Callback != null)
      listener1Callback.taskStart(paramDownloadTask, listener1Model); 
  }
  
  public static interface Listener1Callback {
    void connected(DownloadTask param1DownloadTask, int param1Int, long param1Long1, long param1Long2);
    
    void progress(DownloadTask param1DownloadTask, long param1Long1, long param1Long2);
    
    void retry(DownloadTask param1DownloadTask, ResumeFailedCause param1ResumeFailedCause);
    
    void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, Listener1Assist.Listener1Model param1Listener1Model);
    
    void taskStart(DownloadTask param1DownloadTask, Listener1Assist.Listener1Model param1Listener1Model);
  }
  
  public static class Listener1Model implements ListenerModelHandler.ListenerModel {
    int blockCount;
    
    final AtomicLong currentOffset = new AtomicLong();
    
    final int id;
    
    volatile Boolean isFirstConnect;
    
    Boolean isFromResumed;
    
    Boolean isStarted;
    
    long totalLength;
    
    Listener1Model(int param1Int) {
      this.id = param1Int;
    }
    
    public int getId() {
      return this.id;
    }
    
    public long getTotalLength() {
      return this.totalLength;
    }
    
    public void onInfoValid(BreakpointInfo param1BreakpointInfo) {
      this.blockCount = param1BreakpointInfo.getBlockCount();
      this.totalLength = param1BreakpointInfo.getTotalLength();
      this.currentOffset.set(param1BreakpointInfo.getTotalOffset());
      Boolean bool = this.isStarted;
      boolean bool1 = false;
      if (bool == null)
        this.isStarted = Boolean.valueOf(false); 
      if (this.isFromResumed == null) {
        if (this.currentOffset.get() > 0L)
          bool1 = true; 
        this.isFromResumed = Boolean.valueOf(bool1);
      } 
      if (this.isFirstConnect == null)
        this.isFirstConnect = Boolean.valueOf(true); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\assist\Listener1Assist.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */