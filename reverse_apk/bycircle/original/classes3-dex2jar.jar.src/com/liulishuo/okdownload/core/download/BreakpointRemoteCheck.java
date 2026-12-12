package com.liulishuo.okdownload.core.download;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.exception.FileBusyAfterRunException;
import com.liulishuo.okdownload.core.exception.ServerCanceledException;
import java.io.IOException;

public class BreakpointRemoteCheck {
  private boolean acceptRange;
  
  ResumeFailedCause failedCause;
  
  private final BreakpointInfo info;
  
  private long instanceLength;
  
  private boolean resumable;
  
  private final DownloadTask task;
  
  public BreakpointRemoteCheck(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    this.task = paramDownloadTask;
    this.info = paramBreakpointInfo;
  }
  
  public void check() throws IOException {
    DownloadStrategy downloadStrategy = OkDownload.with().downloadStrategy();
    ConnectTrial connectTrial = createConnectTrial();
    connectTrial.executeTrial();
    boolean bool2 = connectTrial.isAcceptRange();
    boolean bool1 = connectTrial.isChunked();
    long l = connectTrial.getInstanceLength();
    String str1 = connectTrial.getResponseEtag();
    String str2 = connectTrial.getResponseFilename();
    int i = connectTrial.getResponseCode();
    downloadStrategy.validFilenameFromResponse(str2, this.task, this.info);
    this.info.setChunked(bool1);
    this.info.setEtag(str1);
    if (!OkDownload.with().downloadDispatcher().isFileConflictAfterRun(this.task)) {
      long l1 = this.info.getTotalOffset();
      boolean bool = true;
      if (l1 != 0L) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      ResumeFailedCause resumeFailedCause = downloadStrategy.getPreconditionFailedCause(i, bool1, this.info, str1);
      if (resumeFailedCause == null) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.resumable = bool1;
      this.failedCause = resumeFailedCause;
      this.instanceLength = l;
      this.acceptRange = bool2;
      if (!isTrialSpecialPass(i, l, bool1)) {
        if (this.info.getTotalOffset() != 0L) {
          bool1 = bool;
        } else {
          bool1 = false;
        } 
        if (downloadStrategy.isServerCanceled(i, bool1))
          throw new ServerCanceledException(i, this.info.getTotalOffset()); 
      } 
      return;
    } 
    throw FileBusyAfterRunException.SIGNAL;
  }
  
  ConnectTrial createConnectTrial() {
    return new ConnectTrial(this.task, this.info);
  }
  
  public ResumeFailedCause getCause() {
    return this.failedCause;
  }
  
  public ResumeFailedCause getCauseOrThrow() {
    ResumeFailedCause resumeFailedCause = this.failedCause;
    if (resumeFailedCause != null)
      return resumeFailedCause; 
    throw new IllegalStateException("No cause find with resumable: " + this.resumable);
  }
  
  public long getInstanceLength() {
    return this.instanceLength;
  }
  
  public boolean isAcceptRange() {
    return this.acceptRange;
  }
  
  public boolean isResumable() {
    return this.resumable;
  }
  
  boolean isTrialSpecialPass(int paramInt, long paramLong, boolean paramBoolean) {
    return (paramInt == 416 && paramLong >= 0L && paramBoolean);
  }
  
  public String toString() {
    return "acceptRange[" + this.acceptRange + "] resumable[" + this.resumable + "] failedCause[" + this.failedCause + "] instanceLength[" + this.instanceLength + "] " + super.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\BreakpointRemoteCheck.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */