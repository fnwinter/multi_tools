package com.liulishuo.okdownload;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.liulishuo.okdownload.core.IdentifiedTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.DownloadListener2;
import com.liulishuo.okdownload.core.listener.DownloadListenerBunch;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

public class DownloadContext {
  private static final Executor SERIAL_EXECUTOR = new ThreadPoolExecutor(0, 2147483647, 30L, TimeUnit.SECONDS, new SynchronousQueue<>(), Util.threadFactory("OkDownload Serial", false));
  
  private static final String TAG = "DownloadContext";
  
  final DownloadContextListener contextListener;
  
  private final QueueSet set;
  
  volatile boolean started = false;
  
  private final DownloadTask[] tasks;
  
  private Handler uiHandler;
  
  DownloadContext(DownloadTask[] paramArrayOfDownloadTask, DownloadContextListener paramDownloadContextListener, QueueSet paramQueueSet) {
    this.tasks = paramArrayOfDownloadTask;
    this.contextListener = paramDownloadContextListener;
    this.set = paramQueueSet;
  }
  
  DownloadContext(DownloadTask[] paramArrayOfDownloadTask, DownloadContextListener paramDownloadContextListener, QueueSet paramQueueSet, Handler paramHandler) {
    this(paramArrayOfDownloadTask, paramDownloadContextListener, paramQueueSet);
    this.uiHandler = paramHandler;
  }
  
  private void callbackQueueEndOnSerialLoop(boolean paramBoolean) {
    DownloadContextListener downloadContextListener = this.contextListener;
    if (downloadContextListener == null)
      return; 
    if (paramBoolean) {
      if (this.uiHandler == null)
        this.uiHandler = new Handler(Looper.getMainLooper()); 
      this.uiHandler.post(new Runnable() {
            final DownloadContext this$0;
            
            public void run() {
              DownloadContext.this.contextListener.queueEnd(DownloadContext.this);
            }
          });
    } else {
      downloadContextListener.queueEnd(this);
    } 
  }
  
  public AlterContext alter() {
    return new AlterContext(this);
  }
  
  void executeOnSerialExecutor(Runnable paramRunnable) {
    SERIAL_EXECUTOR.execute(paramRunnable);
  }
  
  public DownloadTask[] getTasks() {
    return this.tasks;
  }
  
  public boolean isStarted() {
    return this.started;
  }
  
  public void start(DownloadListener paramDownloadListener, boolean paramBoolean) {
    final DownloadListenerBunch targetListener;
    long l = SystemClock.uptimeMillis();
    Util.d("DownloadContext", "start " + paramBoolean);
    this.started = true;
    DownloadListener downloadListener = paramDownloadListener;
    if (this.contextListener != null)
      downloadListenerBunch = (new DownloadListenerBunch.Builder()).append(paramDownloadListener).append((DownloadListener)new QueueAttachListener(this, this.contextListener, this.tasks.length)).build(); 
    if (paramBoolean) {
      final ArrayList<? super DownloadTask> scheduleTaskList = new ArrayList();
      Collections.addAll(arrayList, this.tasks);
      Collections.sort(arrayList);
      executeOnSerialExecutor(new Runnable() {
            final DownloadContext this$0;
            
            final List val$scheduleTaskList;
            
            final DownloadListener val$targetListener;
            
            public void run() {
              for (DownloadTask downloadTask : scheduleTaskList) {
                if (!DownloadContext.this.isStarted()) {
                  DownloadContext.this.callbackQueueEndOnSerialLoop(downloadTask.isAutoCallbackToUIThread());
                  break;
                } 
                downloadTask.execute(targetListener);
              } 
            }
          });
    } else {
      DownloadTask.enqueue(this.tasks, (DownloadListener)downloadListenerBunch);
    } 
    Util.d("DownloadContext", "start finish " + paramBoolean + " " + (SystemClock.uptimeMillis() - l) + "ms");
  }
  
  public void startOnParallel(DownloadListener paramDownloadListener) {
    start(paramDownloadListener, false);
  }
  
  public void startOnSerial(DownloadListener paramDownloadListener) {
    start(paramDownloadListener, true);
  }
  
  public void stop() {
    if (this.started)
      OkDownload.with().downloadDispatcher().cancel((IdentifiedTask[])this.tasks); 
    this.started = false;
  }
  
  public Builder toBuilder() {
    return (new Builder(this.set, new ArrayList<>(Arrays.asList(this.tasks)))).setListener(this.contextListener);
  }
  
  public static class AlterContext {
    private final DownloadContext context;
    
    AlterContext(DownloadContext param1DownloadContext) {
      this.context = param1DownloadContext;
    }
    
    public AlterContext replaceTask(DownloadTask param1DownloadTask1, DownloadTask param1DownloadTask2) {
      DownloadTask[] arrayOfDownloadTask = this.context.tasks;
      for (byte b = 0; b < arrayOfDownloadTask.length; b++) {
        if (arrayOfDownloadTask[b] == param1DownloadTask1)
          arrayOfDownloadTask[b] = param1DownloadTask2; 
      } 
      return this;
    }
  }
  
  public static class Builder {
    final ArrayList<DownloadTask> boundTaskList;
    
    private DownloadContextListener listener;
    
    private final DownloadContext.QueueSet set;
    
    public Builder() {
      this(new DownloadContext.QueueSet());
    }
    
    public Builder(DownloadContext.QueueSet param1QueueSet) {
      this(param1QueueSet, new ArrayList<>());
    }
    
    public Builder(DownloadContext.QueueSet param1QueueSet, ArrayList<DownloadTask> param1ArrayList) {
      this.set = param1QueueSet;
      this.boundTaskList = param1ArrayList;
    }
    
    public DownloadTask bind(DownloadTask.Builder param1Builder) {
      if (this.set.headerMapFields != null)
        param1Builder.setHeaderMapFields(this.set.headerMapFields); 
      if (this.set.readBufferSize != null)
        param1Builder.setReadBufferSize(this.set.readBufferSize.intValue()); 
      if (this.set.flushBufferSize != null)
        param1Builder.setFlushBufferSize(this.set.flushBufferSize.intValue()); 
      if (this.set.syncBufferSize != null)
        param1Builder.setSyncBufferSize(this.set.syncBufferSize.intValue()); 
      if (this.set.wifiRequired != null)
        param1Builder.setWifiRequired(this.set.wifiRequired.booleanValue()); 
      if (this.set.syncBufferIntervalMillis != null)
        param1Builder.setSyncBufferIntervalMillis(this.set.syncBufferIntervalMillis.intValue()); 
      if (this.set.autoCallbackToUIThread != null)
        param1Builder.setAutoCallbackToUIThread(this.set.autoCallbackToUIThread.booleanValue()); 
      if (this.set.minIntervalMillisCallbackProcess != null)
        param1Builder.setMinIntervalMillisCallbackProcess(this.set.minIntervalMillisCallbackProcess.intValue()); 
      if (this.set.passIfAlreadyCompleted != null)
        param1Builder.setPassIfAlreadyCompleted(this.set.passIfAlreadyCompleted.booleanValue()); 
      DownloadTask downloadTask = param1Builder.build();
      if (this.set.tag != null)
        downloadTask.setTag(this.set.tag); 
      this.boundTaskList.add(downloadTask);
      return downloadTask;
    }
    
    public DownloadTask bind(String param1String) {
      if (this.set.uri != null)
        return bind((new DownloadTask.Builder(param1String, this.set.uri)).setFilenameFromResponse(Boolean.valueOf(true))); 
      throw new IllegalArgumentException("If you want to bind only with url, you have to provide parentPath on QueueSet!");
    }
    
    public Builder bindSetTask(DownloadTask param1DownloadTask) {
      int i = this.boundTaskList.indexOf(param1DownloadTask);
      if (i >= 0) {
        this.boundTaskList.set(i, param1DownloadTask);
      } else {
        this.boundTaskList.add(param1DownloadTask);
      } 
      return this;
    }
    
    public DownloadContext build() {
      DownloadTask[] arrayOfDownloadTask = new DownloadTask[this.boundTaskList.size()];
      return new DownloadContext(this.boundTaskList.<DownloadTask>toArray(arrayOfDownloadTask), this.listener, this.set);
    }
    
    public Builder setListener(DownloadContextListener param1DownloadContextListener) {
      this.listener = param1DownloadContextListener;
      return this;
    }
    
    public void unbind(int param1Int) {
      for (DownloadTask downloadTask : this.boundTaskList.clone()) {
        if (downloadTask.getId() == param1Int)
          this.boundTaskList.remove(downloadTask); 
      } 
    }
    
    public void unbind(DownloadTask param1DownloadTask) {
      this.boundTaskList.remove(param1DownloadTask);
    }
  }
  
  static class QueueAttachListener extends DownloadListener2 {
    private final DownloadContextListener contextListener;
    
    private final DownloadContext hostContext;
    
    private final AtomicInteger remainCount;
    
    QueueAttachListener(DownloadContext param1DownloadContext, DownloadContextListener param1DownloadContextListener, int param1Int) {
      this.remainCount = new AtomicInteger(param1Int);
      this.contextListener = param1DownloadContextListener;
      this.hostContext = param1DownloadContext;
    }
    
    public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception) {
      int i = this.remainCount.decrementAndGet();
      this.contextListener.taskEnd(this.hostContext, param1DownloadTask, param1EndCause, param1Exception, i);
      if (i <= 0) {
        this.contextListener.queueEnd(this.hostContext);
        Util.d("DownloadContext", "taskEnd and remainCount " + i);
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {}
  }
  
  public static class QueueSet {
    private Boolean autoCallbackToUIThread;
    
    private Integer flushBufferSize;
    
    private Map<String, List<String>> headerMapFields;
    
    private Integer minIntervalMillisCallbackProcess;
    
    private Boolean passIfAlreadyCompleted;
    
    private Integer readBufferSize;
    
    private Integer syncBufferIntervalMillis;
    
    private Integer syncBufferSize;
    
    private Object tag;
    
    private Uri uri;
    
    private Boolean wifiRequired;
    
    public DownloadContext.Builder commit() {
      return new DownloadContext.Builder(this);
    }
    
    public Uri getDirUri() {
      return this.uri;
    }
    
    public int getFlushBufferSize() {
      int i;
      Integer integer = this.flushBufferSize;
      if (integer == null) {
        i = 16384;
      } else {
        i = integer.intValue();
      } 
      return i;
    }
    
    public Map<String, List<String>> getHeaderMapFields() {
      return this.headerMapFields;
    }
    
    public int getMinIntervalMillisCallbackProcess() {
      int i;
      Integer integer = this.minIntervalMillisCallbackProcess;
      if (integer == null) {
        i = 3000;
      } else {
        i = integer.intValue();
      } 
      return i;
    }
    
    public int getReadBufferSize() {
      int i;
      Integer integer = this.readBufferSize;
      if (integer == null) {
        i = 4096;
      } else {
        i = integer.intValue();
      } 
      return i;
    }
    
    public int getSyncBufferIntervalMillis() {
      int i;
      Integer integer = this.syncBufferIntervalMillis;
      if (integer == null) {
        i = 2000;
      } else {
        i = integer.intValue();
      } 
      return i;
    }
    
    public int getSyncBufferSize() {
      int i;
      Integer integer = this.syncBufferSize;
      if (integer == null) {
        i = 65536;
      } else {
        i = integer.intValue();
      } 
      return i;
    }
    
    public Object getTag() {
      return this.tag;
    }
    
    public boolean isAutoCallbackToUIThread() {
      boolean bool;
      Boolean bool1 = this.autoCallbackToUIThread;
      if (bool1 == null) {
        bool = true;
      } else {
        bool = bool1.booleanValue();
      } 
      return bool;
    }
    
    public boolean isPassIfAlreadyCompleted() {
      boolean bool;
      Boolean bool1 = this.passIfAlreadyCompleted;
      if (bool1 == null) {
        bool = true;
      } else {
        bool = bool1.booleanValue();
      } 
      return bool;
    }
    
    public boolean isWifiRequired() {
      boolean bool;
      Boolean bool1 = this.wifiRequired;
      if (bool1 == null) {
        bool = false;
      } else {
        bool = bool1.booleanValue();
      } 
      return bool;
    }
    
    public QueueSet setAutoCallbackToUIThread(Boolean param1Boolean) {
      this.autoCallbackToUIThread = param1Boolean;
      return this;
    }
    
    public QueueSet setFlushBufferSize(int param1Int) {
      this.flushBufferSize = Integer.valueOf(param1Int);
      return this;
    }
    
    public void setHeaderMapFields(Map<String, List<String>> param1Map) {
      this.headerMapFields = param1Map;
    }
    
    public QueueSet setMinIntervalMillisCallbackProcess(Integer param1Integer) {
      this.minIntervalMillisCallbackProcess = param1Integer;
      return this;
    }
    
    public QueueSet setParentPath(String param1String) {
      return setParentPathFile(new File(param1String));
    }
    
    public QueueSet setParentPathFile(File param1File) {
      if (!param1File.isFile()) {
        this.uri = Uri.fromFile(param1File);
        return this;
      } 
      throw new IllegalArgumentException("parent path only accept directory path");
    }
    
    public QueueSet setParentPathUri(Uri param1Uri) {
      this.uri = param1Uri;
      return this;
    }
    
    public QueueSet setPassIfAlreadyCompleted(boolean param1Boolean) {
      this.passIfAlreadyCompleted = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public QueueSet setReadBufferSize(int param1Int) {
      this.readBufferSize = Integer.valueOf(param1Int);
      return this;
    }
    
    public QueueSet setSyncBufferIntervalMillis(int param1Int) {
      this.syncBufferIntervalMillis = Integer.valueOf(param1Int);
      return this;
    }
    
    public QueueSet setSyncBufferSize(int param1Int) {
      this.syncBufferSize = Integer.valueOf(param1Int);
      return this;
    }
    
    public QueueSet setTag(Object param1Object) {
      this.tag = param1Object;
      return this;
    }
    
    public QueueSet setWifiRequired(Boolean param1Boolean) {
      this.wifiRequired = param1Boolean;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadContext.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */