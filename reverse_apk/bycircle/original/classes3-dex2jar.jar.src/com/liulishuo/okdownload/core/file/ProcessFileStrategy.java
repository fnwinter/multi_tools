package com.liulishuo.okdownload.core.file;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import java.io.File;
import java.io.IOException;

public class ProcessFileStrategy {
  private final FileLock fileLock = new FileLock();
  
  public void completeProcessStream(MultiPointOutputStream paramMultiPointOutputStream, DownloadTask paramDownloadTask) {}
  
  public MultiPointOutputStream createProcessStream(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, DownloadStore paramDownloadStore) {
    return new MultiPointOutputStream(paramDownloadTask, paramBreakpointInfo, paramDownloadStore);
  }
  
  public void discardProcess(DownloadTask paramDownloadTask) throws IOException {
    File file = paramDownloadTask.getFile();
    if (file == null)
      return; 
    if (!file.exists() || file.delete())
      return; 
    throw new IOException("Delete file failed!");
  }
  
  public FileLock getFileLock() {
    return this.fileLock;
  }
  
  public boolean isPreAllocateLength(DownloadTask paramDownloadTask) {
    return !OkDownload.with().outputStreamFactory().supportSeek() ? false : ((paramDownloadTask.getSetPreAllocateLength() != null) ? paramDownloadTask.getSetPreAllocateLength().booleanValue() : true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\file\ProcessFileStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */