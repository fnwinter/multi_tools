package com.liulishuo.okdownload.core.listener;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.assist.Listener1Assist;

public abstract class DownloadListener3 extends DownloadListener1 {
  protected abstract void canceled(DownloadTask paramDownloadTask);
  
  protected abstract void completed(DownloadTask paramDownloadTask);
  
  protected abstract void error(DownloadTask paramDownloadTask, Exception paramException);
  
  protected abstract void started(DownloadTask paramDownloadTask);
  
  public void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException, Listener1Assist.Listener1Model paramListener1Model) {
    switch (paramEndCause) {
      default:
        Util.w("DownloadListener3", "Don't support " + paramEndCause);
        return;
      case null:
      case null:
        warn(paramDownloadTask);
        return;
      case null:
      case null:
        error(paramDownloadTask, paramException);
        return;
      case null:
        canceled(paramDownloadTask);
        return;
      case null:
        break;
    } 
    completed(paramDownloadTask);
  }
  
  public final void taskStart(DownloadTask paramDownloadTask, Listener1Assist.Listener1Model paramListener1Model) {
    started(paramDownloadTask);
  }
  
  protected abstract void warn(DownloadTask paramDownloadTask);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\DownloadListener3.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */