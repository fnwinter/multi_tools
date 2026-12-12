package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.DownloadListener2;
import com.liulishuo.okdownload.core.listener.DownloadListenerBunch;
import java.util.ArrayList;
import java.util.concurrent.Executor;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

public class DownloadSerialQueue extends DownloadListener2 implements Runnable {
  static final int ID_INVALID = 0;
  
  private static final Executor SERIAL_EXECUTOR = new ThreadPoolExecutor(0, 2147483647, 30L, TimeUnit.SECONDS, new SynchronousQueue<>(), Util.threadFactory("OkDownload DynamicSerial", false));
  
  private static final String TAG = "DownloadSerialQueue";
  
  DownloadListenerBunch listenerBunch;
  
  volatile boolean looping = false;
  
  volatile boolean paused = false;
  
  volatile DownloadTask runningTask;
  
  volatile boolean shutedDown = false;
  
  private final ArrayList<DownloadTask> taskList;
  
  public DownloadSerialQueue() {
    this(null);
  }
  
  public DownloadSerialQueue(DownloadListener paramDownloadListener) {
    this(paramDownloadListener, new ArrayList<>());
  }
  
  DownloadSerialQueue(DownloadListener paramDownloadListener, ArrayList<DownloadTask> paramArrayList) {
    this.listenerBunch = (new DownloadListenerBunch.Builder()).append((DownloadListener)this).append(paramDownloadListener).build();
    this.taskList = paramArrayList;
  }
  
  public void enqueue(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield taskList : Ljava/util/ArrayList;
    //   6: aload_1
    //   7: invokevirtual add : (Ljava/lang/Object;)Z
    //   10: pop
    //   11: aload_0
    //   12: getfield taskList : Ljava/util/ArrayList;
    //   15: invokestatic sort : (Ljava/util/List;)V
    //   18: aload_0
    //   19: getfield paused : Z
    //   22: ifne -> 41
    //   25: aload_0
    //   26: getfield looping : Z
    //   29: ifne -> 41
    //   32: aload_0
    //   33: iconst_1
    //   34: putfield looping : Z
    //   37: aload_0
    //   38: invokevirtual startNewLooper : ()V
    //   41: aload_0
    //   42: monitorexit
    //   43: return
    //   44: astore_1
    //   45: aload_0
    //   46: monitorexit
    //   47: aload_1
    //   48: athrow
    // Exception table:
    //   from	to	target	type
    //   2	41	44	finally
    //   45	47	44	finally
  }
  
  public int getWaitingTaskCount() {
    return this.taskList.size();
  }
  
  public int getWorkingTaskId() {
    boolean bool;
    if (this.runningTask != null) {
      bool = this.runningTask.getId();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void pause() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield paused : Z
    //   6: ifeq -> 46
    //   9: new java/lang/StringBuilder
    //   12: astore_1
    //   13: aload_1
    //   14: ldc 'require pause this queue(remain '
    //   16: invokespecial <init> : (Ljava/lang/String;)V
    //   19: ldc 'DownloadSerialQueue'
    //   21: aload_1
    //   22: aload_0
    //   23: getfield taskList : Ljava/util/ArrayList;
    //   26: invokevirtual size : ()I
    //   29: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   32: ldc '), butit has already been paused'
    //   34: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   37: invokevirtual toString : ()Ljava/lang/String;
    //   40: invokestatic w : (Ljava/lang/String;Ljava/lang/String;)V
    //   43: aload_0
    //   44: monitorexit
    //   45: return
    //   46: aload_0
    //   47: iconst_1
    //   48: putfield paused : Z
    //   51: aload_0
    //   52: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   55: ifnull -> 82
    //   58: aload_0
    //   59: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   62: invokevirtual cancel : ()V
    //   65: aload_0
    //   66: getfield taskList : Ljava/util/ArrayList;
    //   69: iconst_0
    //   70: aload_0
    //   71: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   74: invokevirtual add : (ILjava/lang/Object;)V
    //   77: aload_0
    //   78: aconst_null
    //   79: putfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   82: aload_0
    //   83: monitorexit
    //   84: return
    //   85: astore_1
    //   86: aload_0
    //   87: monitorexit
    //   88: aload_1
    //   89: athrow
    // Exception table:
    //   from	to	target	type
    //   2	43	85	finally
    //   46	82	85	finally
    //   86	88	85	finally
  }
  
  public void resume() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield paused : Z
    //   6: ifne -> 46
    //   9: new java/lang/StringBuilder
    //   12: astore_1
    //   13: aload_1
    //   14: ldc 'require resume this queue(remain '
    //   16: invokespecial <init> : (Ljava/lang/String;)V
    //   19: ldc 'DownloadSerialQueue'
    //   21: aload_1
    //   22: aload_0
    //   23: getfield taskList : Ljava/util/ArrayList;
    //   26: invokevirtual size : ()I
    //   29: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   32: ldc '), but it is still running'
    //   34: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   37: invokevirtual toString : ()Ljava/lang/String;
    //   40: invokestatic w : (Ljava/lang/String;Ljava/lang/String;)V
    //   43: aload_0
    //   44: monitorexit
    //   45: return
    //   46: aload_0
    //   47: iconst_0
    //   48: putfield paused : Z
    //   51: aload_0
    //   52: getfield taskList : Ljava/util/ArrayList;
    //   55: invokevirtual isEmpty : ()Z
    //   58: ifne -> 77
    //   61: aload_0
    //   62: getfield looping : Z
    //   65: ifne -> 77
    //   68: aload_0
    //   69: iconst_1
    //   70: putfield looping : Z
    //   73: aload_0
    //   74: invokevirtual startNewLooper : ()V
    //   77: aload_0
    //   78: monitorexit
    //   79: return
    //   80: astore_1
    //   81: aload_0
    //   82: monitorexit
    //   83: aload_1
    //   84: athrow
    // Exception table:
    //   from	to	target	type
    //   2	43	80	finally
    //   46	77	80	finally
    //   81	83	80	finally
  }
  
  public void run() {
    // Byte code:
    //   0: aload_0
    //   1: getfield shutedDown : Z
    //   4: ifne -> 74
    //   7: aload_0
    //   8: monitorenter
    //   9: aload_0
    //   10: getfield taskList : Ljava/util/ArrayList;
    //   13: invokevirtual isEmpty : ()Z
    //   16: ifne -> 54
    //   19: aload_0
    //   20: getfield paused : Z
    //   23: ifeq -> 29
    //   26: goto -> 54
    //   29: aload_0
    //   30: getfield taskList : Ljava/util/ArrayList;
    //   33: iconst_0
    //   34: invokevirtual remove : (I)Ljava/lang/Object;
    //   37: checkcast com/liulishuo/okdownload/DownloadTask
    //   40: astore_1
    //   41: aload_0
    //   42: monitorexit
    //   43: aload_1
    //   44: aload_0
    //   45: getfield listenerBunch : Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    //   48: invokevirtual execute : (Lcom/liulishuo/okdownload/DownloadListener;)V
    //   51: goto -> 0
    //   54: aload_0
    //   55: aconst_null
    //   56: putfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   59: aload_0
    //   60: iconst_0
    //   61: putfield looping : Z
    //   64: aload_0
    //   65: monitorexit
    //   66: goto -> 74
    //   69: astore_1
    //   70: aload_0
    //   71: monitorexit
    //   72: aload_1
    //   73: athrow
    //   74: return
    // Exception table:
    //   from	to	target	type
    //   9	26	69	finally
    //   29	43	69	finally
    //   54	66	69	finally
    //   70	72	69	finally
  }
  
  public void setListener(DownloadListener paramDownloadListener) {
    this.listenerBunch = (new DownloadListenerBunch.Builder()).append((DownloadListener)this).append(paramDownloadListener).build();
  }
  
  public DownloadTask[] shutdown() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: iconst_1
    //   4: putfield shutedDown : Z
    //   7: aload_0
    //   8: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   11: ifnull -> 21
    //   14: aload_0
    //   15: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   18: invokevirtual cancel : ()V
    //   21: aload_0
    //   22: getfield taskList : Ljava/util/ArrayList;
    //   25: invokevirtual size : ()I
    //   28: anewarray com/liulishuo/okdownload/DownloadTask
    //   31: astore_1
    //   32: aload_0
    //   33: getfield taskList : Ljava/util/ArrayList;
    //   36: aload_1
    //   37: invokevirtual toArray : ([Ljava/lang/Object;)[Ljava/lang/Object;
    //   40: pop
    //   41: aload_0
    //   42: getfield taskList : Ljava/util/ArrayList;
    //   45: invokevirtual clear : ()V
    //   48: aload_0
    //   49: monitorexit
    //   50: aload_1
    //   51: areturn
    //   52: astore_1
    //   53: aload_0
    //   54: monitorexit
    //   55: aload_1
    //   56: athrow
    // Exception table:
    //   from	to	target	type
    //   2	21	52	finally
    //   21	48	52	finally
    //   53	55	52	finally
  }
  
  void startNewLooper() {
    SERIAL_EXECUTOR.execute(this);
  }
  
  public void taskEnd(DownloadTask paramDownloadTask, EndCause paramEndCause, Exception paramException) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_2
    //   3: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   6: if_acmpeq -> 22
    //   9: aload_1
    //   10: aload_0
    //   11: getfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   14: if_acmpne -> 22
    //   17: aload_0
    //   18: aconst_null
    //   19: putfield runningTask : Lcom/liulishuo/okdownload/DownloadTask;
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_1
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_1
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  public void taskStart(DownloadTask paramDownloadTask) {
    this.runningTask = paramDownloadTask;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadSerialQueue.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */