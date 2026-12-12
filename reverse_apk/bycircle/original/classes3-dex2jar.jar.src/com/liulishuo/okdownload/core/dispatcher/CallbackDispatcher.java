package com.liulishuo.okdownload.core.dispatcher;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadMonitor;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

public class CallbackDispatcher {
  private static final String TAG = "CallbackDispatcher";
  
  private final DownloadListener transmit;
  
  private final Handler uiHandler;
  
  public CallbackDispatcher() {
    Handler handler = new Handler(Looper.getMainLooper());
    this.uiHandler = handler;
    this.transmit = new DefaultTransmitListener(handler);
  }
  
  CallbackDispatcher(Handler paramHandler, DownloadListener paramDownloadListener) {
    this.uiHandler = paramHandler;
    this.transmit = paramDownloadListener;
  }
  
  public DownloadListener dispatch() {
    return this.transmit;
  }
  
  public void endTasks(final Collection<DownloadTask> completedTaskCollection, final Collection<DownloadTask> sameTaskConflictCollection, final Collection<DownloadTask> fileBusyCollection) {
    if (completedTaskCollection.size() == 0 && sameTaskConflictCollection.size() == 0 && fileBusyCollection.size() == 0)
      return; 
    Util.d("CallbackDispatcher", "endTasks completed[" + completedTaskCollection.size() + "] sameTask[" + sameTaskConflictCollection.size() + "] fileBusy[" + fileBusyCollection.size() + "]");
    if (completedTaskCollection.size() > 0) {
      Iterator<DownloadTask> iterator = completedTaskCollection.iterator();
      while (iterator.hasNext()) {
        DownloadTask downloadTask = iterator.next();
        if (!downloadTask.isAutoCallbackToUIThread()) {
          downloadTask.getListener().taskEnd(downloadTask, EndCause.COMPLETED, null);
          iterator.remove();
        } 
      } 
    } 
    if (sameTaskConflictCollection.size() > 0) {
      Iterator<DownloadTask> iterator = sameTaskConflictCollection.iterator();
      while (iterator.hasNext()) {
        DownloadTask downloadTask = iterator.next();
        if (!downloadTask.isAutoCallbackToUIThread()) {
          downloadTask.getListener().taskEnd(downloadTask, EndCause.SAME_TASK_BUSY, null);
          iterator.remove();
        } 
      } 
    } 
    if (fileBusyCollection.size() > 0) {
      Iterator<DownloadTask> iterator = fileBusyCollection.iterator();
      while (iterator.hasNext()) {
        DownloadTask downloadTask = iterator.next();
        if (!downloadTask.isAutoCallbackToUIThread()) {
          downloadTask.getListener().taskEnd(downloadTask, EndCause.FILE_BUSY, null);
          iterator.remove();
        } 
      } 
    } 
    if (completedTaskCollection.size() == 0 && sameTaskConflictCollection.size() == 0 && fileBusyCollection.size() == 0)
      return; 
    this.uiHandler.post(new Runnable() {
          final CallbackDispatcher this$0;
          
          final Collection val$completedTaskCollection;
          
          final Collection val$fileBusyCollection;
          
          final Collection val$sameTaskConflictCollection;
          
          public void run() {
            for (DownloadTask downloadTask : completedTaskCollection)
              downloadTask.getListener().taskEnd(downloadTask, EndCause.COMPLETED, null); 
            for (DownloadTask downloadTask : sameTaskConflictCollection)
              downloadTask.getListener().taskEnd(downloadTask, EndCause.SAME_TASK_BUSY, null); 
            for (DownloadTask downloadTask : fileBusyCollection)
              downloadTask.getListener().taskEnd(downloadTask, EndCause.FILE_BUSY, null); 
          }
        });
  }
  
  public void endTasksWithCanceled(final Collection<DownloadTask> canceledCollection) {
    if (canceledCollection.size() <= 0)
      return; 
    Util.d("CallbackDispatcher", "endTasksWithCanceled canceled[" + canceledCollection.size() + "]");
    Iterator<DownloadTask> iterator = canceledCollection.iterator();
    while (iterator.hasNext()) {
      DownloadTask downloadTask = iterator.next();
      if (!downloadTask.isAutoCallbackToUIThread()) {
        downloadTask.getListener().taskEnd(downloadTask, EndCause.CANCELED, null);
        iterator.remove();
      } 
    } 
    this.uiHandler.post(new Runnable() {
          final CallbackDispatcher this$0;
          
          final Collection val$canceledCollection;
          
          public void run() {
            for (DownloadTask downloadTask : canceledCollection)
              downloadTask.getListener().taskEnd(downloadTask, EndCause.CANCELED, null); 
          }
        });
  }
  
  public void endTasksWithError(final Collection<DownloadTask> errorCollection, final Exception realCause) {
    if (errorCollection.size() <= 0)
      return; 
    Util.d("CallbackDispatcher", "endTasksWithError error[" + errorCollection.size() + "] realCause: " + realCause);
    Iterator<DownloadTask> iterator = errorCollection.iterator();
    while (iterator.hasNext()) {
      DownloadTask downloadTask = iterator.next();
      if (!downloadTask.isAutoCallbackToUIThread()) {
        downloadTask.getListener().taskEnd(downloadTask, EndCause.ERROR, realCause);
        iterator.remove();
      } 
    } 
    this.uiHandler.post(new Runnable() {
          final CallbackDispatcher this$0;
          
          final Collection val$errorCollection;
          
          final Exception val$realCause;
          
          public void run() {
            for (DownloadTask downloadTask : errorCollection)
              downloadTask.getListener().taskEnd(downloadTask, EndCause.ERROR, realCause); 
          }
        });
  }
  
  public boolean isFetchProcessMoment(DownloadTask paramDownloadTask) {
    long l2 = paramDownloadTask.getMinIntervalMillisCallbackProcess();
    long l1 = SystemClock.uptimeMillis();
    return (l2 <= 0L || l1 - DownloadTask.TaskHideWrapper.getLastCallbackProcessTs(paramDownloadTask) >= l2);
  }
  
  static class DefaultTransmitListener implements DownloadListener {
    private final Handler uiHandler;
    
    DefaultTransmitListener(Handler param1Handler) {
      this.uiHandler = param1Handler;
    }
    
    public void connectEnd(final DownloadTask task, final int blockIndex, final int responseCode, final Map<String, List<String>> requestHeaderFields) {
      Util.d("CallbackDispatcher", "<----- finish connection task(" + task.getId() + ") block(" + blockIndex + ") code[" + responseCode + "]" + requestHeaderFields);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final int val$blockIndex;
              
              final Map val$requestHeaderFields;
              
              final int val$responseCode;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().connectEnd(task, blockIndex, responseCode, requestHeaderFields);
              }
            });
      } else {
        task.getListener().connectEnd(task, blockIndex, responseCode, requestHeaderFields);
      } 
    }
    
    public void connectStart(final DownloadTask task, final int blockIndex, final Map<String, List<String>> requestHeaderFields) {
      Util.d("CallbackDispatcher", "-----> start connection task(" + task.getId() + ") block(" + blockIndex + ") " + requestHeaderFields);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final int val$blockIndex;
              
              final Map val$requestHeaderFields;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().connectStart(task, blockIndex, requestHeaderFields);
              }
            });
      } else {
        task.getListener().connectStart(task, blockIndex, requestHeaderFields);
      } 
    }
    
    public void connectTrialEnd(final DownloadTask task, final int responseCode, final Map<String, List<String>> headerFields) {
      Util.d("CallbackDispatcher", "<----- finish trial task(" + task.getId() + ") code[" + responseCode + "]" + headerFields);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final Map val$headerFields;
              
              final int val$responseCode;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().connectTrialEnd(task, responseCode, headerFields);
              }
            });
      } else {
        task.getListener().connectTrialEnd(task, responseCode, headerFields);
      } 
    }
    
    public void connectTrialStart(final DownloadTask task, final Map<String, List<String>> headerFields) {
      Util.d("CallbackDispatcher", "-----> start trial task(" + task.getId() + ") " + headerFields);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final Map val$headerFields;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().connectTrialStart(task, headerFields);
              }
            });
      } else {
        task.getListener().connectTrialStart(task, headerFields);
      } 
    }
    
    public void downloadFromBeginning(final DownloadTask task, final BreakpointInfo info, final ResumeFailedCause cause) {
      Util.d("CallbackDispatcher", "downloadFromBeginning: " + task.getId());
      inspectDownloadFromBeginning(task, info, cause);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final ResumeFailedCause val$cause;
              
              final BreakpointInfo val$info;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().downloadFromBeginning(task, info, cause);
              }
            });
      } else {
        task.getListener().downloadFromBeginning(task, info, cause);
      } 
    }
    
    public void downloadFromBreakpoint(final DownloadTask task, final BreakpointInfo info) {
      Util.d("CallbackDispatcher", "downloadFromBreakpoint: " + task.getId());
      inspectDownloadFromBreakpoint(task, info);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final BreakpointInfo val$info;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().downloadFromBreakpoint(task, info);
              }
            });
      } else {
        task.getListener().downloadFromBreakpoint(task, info);
      } 
    }
    
    public void fetchEnd(final DownloadTask task, final int blockIndex, final long contentLength) {
      Util.d("CallbackDispatcher", "fetchEnd: " + task.getId());
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final int val$blockIndex;
              
              final long val$contentLength;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().fetchEnd(task, blockIndex, contentLength);
              }
            });
      } else {
        task.getListener().fetchEnd(task, blockIndex, contentLength);
      } 
    }
    
    public void fetchProgress(final DownloadTask task, final int blockIndex, final long increaseBytes) {
      if (task.getMinIntervalMillisCallbackProcess() > 0)
        DownloadTask.TaskHideWrapper.setLastCallbackProcessTs(task, SystemClock.uptimeMillis()); 
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final int val$blockIndex;
              
              final long val$increaseBytes;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().fetchProgress(task, blockIndex, increaseBytes);
              }
            });
      } else {
        task.getListener().fetchProgress(task, blockIndex, increaseBytes);
      } 
    }
    
    public void fetchStart(final DownloadTask task, final int blockIndex, final long contentLength) {
      Util.d("CallbackDispatcher", "fetchStart: " + task.getId());
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final int val$blockIndex;
              
              final long val$contentLength;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().fetchStart(task, blockIndex, contentLength);
              }
            });
      } else {
        task.getListener().fetchStart(task, blockIndex, contentLength);
      } 
    }
    
    void inspectDownloadFromBeginning(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, ResumeFailedCause param1ResumeFailedCause) {
      DownloadMonitor downloadMonitor = OkDownload.with().getMonitor();
      if (downloadMonitor != null)
        downloadMonitor.taskDownloadFromBeginning(param1DownloadTask, param1BreakpointInfo, param1ResumeFailedCause); 
    }
    
    void inspectDownloadFromBreakpoint(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo) {
      DownloadMonitor downloadMonitor = OkDownload.with().getMonitor();
      if (downloadMonitor != null)
        downloadMonitor.taskDownloadFromBreakpoint(param1DownloadTask, param1BreakpointInfo); 
    }
    
    void inspectTaskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception) {
      DownloadMonitor downloadMonitor = OkDownload.with().getMonitor();
      if (downloadMonitor != null)
        downloadMonitor.taskEnd(param1DownloadTask, param1EndCause, param1Exception); 
    }
    
    void inspectTaskStart(DownloadTask param1DownloadTask) {
      DownloadMonitor downloadMonitor = OkDownload.with().getMonitor();
      if (downloadMonitor != null)
        downloadMonitor.taskStart(param1DownloadTask); 
    }
    
    public void taskEnd(final DownloadTask task, final EndCause cause, final Exception realCause) {
      if (cause == EndCause.ERROR)
        Util.d("CallbackDispatcher", "taskEnd: " + task.getId() + " " + cause + " " + realCause); 
      inspectTaskEnd(task, cause, realCause);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final EndCause val$cause;
              
              final Exception val$realCause;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().taskEnd(task, cause, realCause);
              }
            });
      } else {
        task.getListener().taskEnd(task, cause, realCause);
      } 
    }
    
    public void taskStart(final DownloadTask task) {
      Util.d("CallbackDispatcher", "taskStart: " + task.getId());
      inspectTaskStart(task);
      if (task.isAutoCallbackToUIThread()) {
        this.uiHandler.post(new Runnable() {
              final CallbackDispatcher.DefaultTransmitListener this$0;
              
              final DownloadTask val$task;
              
              public void run() {
                task.getListener().taskStart(task);
              }
            });
      } else {
        task.getListener().taskStart(task);
      } 
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().taskStart(task);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final int val$blockIndex;
    
    final long val$contentLength;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().fetchEnd(task, blockIndex, contentLength);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final EndCause val$cause;
    
    final Exception val$realCause;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().taskEnd(task, cause, realCause);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final Map val$headerFields;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().connectTrialStart(task, headerFields);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final Map val$headerFields;
    
    final int val$responseCode;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().connectTrialEnd(task, responseCode, headerFields);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final ResumeFailedCause val$cause;
    
    final BreakpointInfo val$info;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().downloadFromBeginning(task, info, cause);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final BreakpointInfo val$info;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().downloadFromBreakpoint(task, info);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final int val$blockIndex;
    
    final Map val$requestHeaderFields;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().connectStart(task, blockIndex, requestHeaderFields);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final int val$blockIndex;
    
    final Map val$requestHeaderFields;
    
    final int val$responseCode;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().connectEnd(task, blockIndex, responseCode, requestHeaderFields);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final int val$blockIndex;
    
    final long val$contentLength;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().fetchStart(task, blockIndex, contentLength);
    }
  }
  
  class null implements Runnable {
    final CallbackDispatcher.DefaultTransmitListener this$0;
    
    final int val$blockIndex;
    
    final long val$increaseBytes;
    
    final DownloadTask val$task;
    
    public void run() {
      task.getListener().fetchProgress(task, blockIndex, increaseBytes);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\dispatcher\CallbackDispatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */