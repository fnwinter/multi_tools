package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.cause.EndCause;

public interface DownloadContextListener {
  void queueEnd(DownloadContext paramDownloadContext);
  
  void taskEnd(DownloadContext paramDownloadContext, DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadContextListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */