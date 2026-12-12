package com.liulishuo.okdownload.core.download;

import android.net.Uri;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.io.File;

public class BreakpointLocalCheck {
  private boolean dirty;
  
  boolean fileExist;
  
  private final BreakpointInfo info;
  
  boolean infoRight;
  
  boolean outputStreamSupport;
  
  private final long responseInstanceLength;
  
  private final DownloadTask task;
  
  public BreakpointLocalCheck(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, long paramLong) {
    this.task = paramDownloadTask;
    this.info = paramBreakpointInfo;
    this.responseInstanceLength = paramLong;
  }
  
  public void check() {
    this.fileExist = isFileExistToResume();
    this.infoRight = isInfoRightToResume();
    boolean bool = isOutputStreamSupportResume();
    this.outputStreamSupport = bool;
    if (!this.infoRight || !this.fileExist || !bool) {
      bool = true;
    } else {
      bool = false;
    } 
    this.dirty = bool;
  }
  
  public ResumeFailedCause getCauseOrThrow() {
    if (!this.infoRight)
      return ResumeFailedCause.INFO_DIRTY; 
    if (!this.fileExist)
      return ResumeFailedCause.FILE_NOT_EXIST; 
    if (!this.outputStreamSupport)
      return ResumeFailedCause.OUTPUT_STREAM_NOT_SUPPORT; 
    throw new IllegalStateException("No cause find with dirty: " + this.dirty);
  }
  
  public boolean isDirty() {
    return this.dirty;
  }
  
  public boolean isFileExistToResume() {
    Uri uri = this.task.getUri();
    boolean bool = Util.isUriContentScheme(uri);
    boolean bool1 = true;
    boolean bool2 = true;
    if (bool) {
      if (Util.getSizeFromContentUri(uri) > 0L) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    File file = this.task.getFile();
    if (file == null || !file.exists())
      bool1 = false; 
    return bool1;
  }
  
  public boolean isInfoRightToResume() {
    int i = this.info.getBlockCount();
    if (i <= 0)
      return false; 
    if (this.info.isChunked())
      return false; 
    if (this.info.getFile() == null)
      return false; 
    File file = this.task.getFile();
    if (!this.info.getFile().equals(file))
      return false; 
    if (this.info.getFile().length() > this.info.getTotalLength())
      return false; 
    if (this.responseInstanceLength > 0L && this.info.getTotalLength() != this.responseInstanceLength)
      return false; 
    for (byte b = 0; b < i; b++) {
      if (this.info.getBlock(b).getContentLength() <= 0L)
        return false; 
    } 
    return true;
  }
  
  public boolean isOutputStreamSupportResume() {
    return OkDownload.with().outputStreamFactory().supportSeek() ? true : ((this.info.getBlockCount() != 1) ? false : (!OkDownload.with().processFileStrategy().isPreAllocateLength(this.task)));
  }
  
  public String toString() {
    return "fileExist[" + this.fileExist + "] infoRight[" + this.infoRight + "] outputStreamSupport[" + this.outputStreamSupport + "] " + super.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\BreakpointLocalCheck.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */