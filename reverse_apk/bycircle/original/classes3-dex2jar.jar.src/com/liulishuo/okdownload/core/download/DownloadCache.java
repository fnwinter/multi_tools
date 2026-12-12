package com.liulishuo.okdownload.core.download;

import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import com.liulishuo.okdownload.core.exception.FileBusyAfterRunException;
import com.liulishuo.okdownload.core.exception.InterruptException;
import com.liulishuo.okdownload.core.exception.ResumeFailedException;
import com.liulishuo.okdownload.core.file.MultiPointOutputStream;
import java.io.IOException;

public class DownloadCache {
  private volatile boolean fileBusyAfterRun;
  
  private final MultiPointOutputStream outputStream = null;
  
  private volatile boolean preAllocateFailed;
  
  private volatile boolean preconditionFailed;
  
  private volatile IOException realCause;
  
  private String redirectLocation;
  
  private volatile boolean serverCanceled;
  
  private volatile boolean unknownError;
  
  private volatile boolean userCanceled;
  
  private DownloadCache() {}
  
  DownloadCache(MultiPointOutputStream paramMultiPointOutputStream) {}
  
  public void catchException(IOException paramIOException) {
    if (isUserCanceled())
      return; 
    if (paramIOException instanceof ResumeFailedException) {
      setPreconditionFailed(paramIOException);
    } else if (paramIOException instanceof com.liulishuo.okdownload.core.exception.ServerCanceledException) {
      setServerCanceled(paramIOException);
    } else if (paramIOException == FileBusyAfterRunException.SIGNAL) {
      setFileBusyAfterRun();
    } else if (paramIOException instanceof com.liulishuo.okdownload.core.exception.PreAllocateException) {
      setPreAllocateFailed(paramIOException);
    } else if (paramIOException != InterruptException.SIGNAL) {
      setUnknownError(paramIOException);
      if (!(paramIOException instanceof java.net.SocketException))
        Util.d("DownloadCache", "catch unknown error " + paramIOException); 
    } 
  }
  
  MultiPointOutputStream getOutputStream() {
    MultiPointOutputStream multiPointOutputStream = this.outputStream;
    if (multiPointOutputStream != null)
      return multiPointOutputStream; 
    throw new IllegalArgumentException();
  }
  
  IOException getRealCause() {
    return this.realCause;
  }
  
  String getRedirectLocation() {
    return this.redirectLocation;
  }
  
  ResumeFailedCause getResumeFailedCause() {
    return ((ResumeFailedException)this.realCause).getResumeFailedCause();
  }
  
  boolean isFileBusyAfterRun() {
    return this.fileBusyAfterRun;
  }
  
  public boolean isInterrupt() {
    return (this.preconditionFailed || this.userCanceled || this.serverCanceled || this.unknownError || this.fileBusyAfterRun || this.preAllocateFailed);
  }
  
  public boolean isPreAllocateFailed() {
    return this.preAllocateFailed;
  }
  
  boolean isPreconditionFailed() {
    return this.preconditionFailed;
  }
  
  boolean isServerCanceled() {
    return this.serverCanceled;
  }
  
  boolean isUnknownError() {
    return this.unknownError;
  }
  
  public boolean isUserCanceled() {
    return this.userCanceled;
  }
  
  public void setFileBusyAfterRun() {
    this.fileBusyAfterRun = true;
  }
  
  public void setPreAllocateFailed(IOException paramIOException) {
    this.preAllocateFailed = true;
    this.realCause = paramIOException;
  }
  
  public void setPreconditionFailed(IOException paramIOException) {
    this.preconditionFailed = true;
    this.realCause = paramIOException;
  }
  
  void setRedirectLocation(String paramString) {
    this.redirectLocation = paramString;
  }
  
  public void setServerCanceled(IOException paramIOException) {
    this.serverCanceled = true;
    this.realCause = paramIOException;
  }
  
  public void setUnknownError(IOException paramIOException) {
    this.unknownError = true;
    this.realCause = paramIOException;
  }
  
  void setUserCanceled() {
    this.userCanceled = true;
  }
  
  static class PreError extends DownloadCache {
    PreError(IOException param1IOException) {
      super(null);
      setUnknownError(param1IOException);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\DownloadCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */