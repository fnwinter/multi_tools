package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class DownloadListenerBunch implements DownloadListener {
  final DownloadListener[] listenerList;
  
  DownloadListenerBunch(DownloadListener[] paramArrayOfDownloadListener) {
    this.listenerList = paramArrayOfDownloadListener;
  }
  
  public void connectEnd(DownloadTask paramDownloadTask, int paramInt1, int paramInt2, Map<String, List<String>> paramMap) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].connectEnd(paramDownloadTask, paramInt1, paramInt2, paramMap); 
  }
  
  public void connectStart(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].connectStart(paramDownloadTask, paramInt, paramMap); 
  }
  
  public void connectTrialEnd(DownloadTask paramDownloadTask, int paramInt, Map<String, List<String>> paramMap) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].connectTrialEnd(paramDownloadTask, paramInt, paramMap); 
  }
  
  public void connectTrialStart(DownloadTask paramDownloadTask, Map<String, List<String>> paramMap) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].connectTrialStart(paramDownloadTask, paramMap); 
  }
  
  public boolean contain(DownloadListener paramDownloadListener) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++) {
      if (arrayOfDownloadListener[b] == paramDownloadListener)
        return true; 
    } 
    return false;
  }
  
  public void downloadFromBeginning(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, ResumeFailedCause paramResumeFailedCause) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].downloadFromBeginning(paramDownloadTask, paramBreakpointInfo, paramResumeFailedCause); 
  }
  
  public void downloadFromBreakpoint(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].downloadFromBreakpoint(paramDownloadTask, paramBreakpointInfo); 
  }
  
  public void fetchEnd(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].fetchEnd(paramDownloadTask, paramInt, paramLong); 
  }
  
  public void fetchProgress(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].fetchProgress(paramDownloadTask, paramInt, paramLong); 
  }
  
  public void fetchStart(DownloadTask paramDownloadTask, int paramInt, long paramLong) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].fetchStart(paramDownloadTask, paramInt, paramLong); 
  }
  
  public int indexOf(DownloadListener paramDownloadListener) {
    byte b = 0;
    while (true) {
      DownloadListener[] arrayOfDownloadListener = this.listenerList;
      if (b < arrayOfDownloadListener.length) {
        if (arrayOfDownloadListener[b] == paramDownloadListener)
          return b; 
        b++;
        continue;
      } 
      return -1;
    } 
  }
  
  public void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].taskEnd(paramDownloadTask, paramEndCause, paramException); 
  }
  
  public void taskStart(DownloadTask paramDownloadTask) {
    DownloadListener[] arrayOfDownloadListener = this.listenerList;
    int i = arrayOfDownloadListener.length;
    for (byte b = 0; b < i; b++)
      arrayOfDownloadListener[b].taskStart(paramDownloadTask); 
  }
  
  public static class Builder {
    private List<DownloadListener> listenerList = new ArrayList<>();
    
    public Builder append(DownloadListener param1DownloadListener) {
      if (param1DownloadListener != null && !this.listenerList.contains(param1DownloadListener))
        this.listenerList.add(param1DownloadListener); 
      return this;
    }
    
    public DownloadListenerBunch build() {
      List<DownloadListener> list = this.listenerList;
      return new DownloadListenerBunch(list.<DownloadListener>toArray(new DownloadListener[list.size()]));
    }
    
    public boolean remove(DownloadListener param1DownloadListener) {
      return this.listenerList.remove(param1DownloadListener);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListenerBunch.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */