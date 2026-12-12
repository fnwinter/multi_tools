package com.liulishuo.okdownload.core.dispatcher;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.StatusUtil;
import com.liulishuo.okdownload.core.IdentifiedTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.download.DownloadCall;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicInteger;

public class DownloadDispatcher {
  private static final String TAG = "DownloadDispatcher";
  
  private volatile ExecutorService executorService;
  
  private final List<DownloadCall> finishingCalls;
  
  private final AtomicInteger flyingCanceledAsyncCallCount = new AtomicInteger();
  
  int maxParallelRunningCount = 5;
  
  private final List<DownloadCall> readyAsyncCalls;
  
  private final List<DownloadCall> runningAsyncCalls;
  
  private final List<DownloadCall> runningSyncCalls;
  
  private final AtomicInteger skipProceedCallCount = new AtomicInteger();
  
  private DownloadStore store;
  
  public DownloadDispatcher() {
    this(new ArrayList<>(), new ArrayList<>(), new ArrayList<>(), new ArrayList<>());
  }
  
  DownloadDispatcher(List<DownloadCall> paramList1, List<DownloadCall> paramList2, List<DownloadCall> paramList3, List<DownloadCall> paramList4) {
    this.readyAsyncCalls = paramList1;
    this.runningAsyncCalls = paramList2;
    this.runningSyncCalls = paramList3;
    this.finishingCalls = paramList4;
  }
  
  private void cancelLocked(IdentifiedTask[] paramArrayOfIdentifiedTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: invokestatic uptimeMillis : ()J
    //   5: lstore #4
    //   7: new java/lang/StringBuilder
    //   10: astore #6
    //   12: aload #6
    //   14: ldc 'start cancel bunch task manually: '
    //   16: invokespecial <init> : (Ljava/lang/String;)V
    //   19: ldc 'DownloadDispatcher'
    //   21: aload #6
    //   23: aload_1
    //   24: arraylength
    //   25: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   28: invokevirtual toString : ()Ljava/lang/String;
    //   31: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   34: new java/util/ArrayList
    //   37: astore #7
    //   39: aload #7
    //   41: invokespecial <init> : ()V
    //   44: new java/util/ArrayList
    //   47: astore #8
    //   49: aload #8
    //   51: invokespecial <init> : ()V
    //   54: aload_1
    //   55: arraylength
    //   56: istore_3
    //   57: iconst_0
    //   58: istore_2
    //   59: iload_2
    //   60: iload_3
    //   61: if_icmpge -> 81
    //   64: aload_0
    //   65: aload_1
    //   66: iload_2
    //   67: aaload
    //   68: aload #7
    //   70: aload #8
    //   72: invokespecial filterCanceledCalls : (Lcom/liulishuo/okdownload/core/IdentifiedTask;Ljava/util/List;Ljava/util/List;)V
    //   75: iinc #2, 1
    //   78: goto -> 59
    //   81: aload_0
    //   82: aload #7
    //   84: aload #8
    //   86: invokespecial handleCanceledCalls : (Ljava/util/List;Ljava/util/List;)V
    //   89: new java/lang/StringBuilder
    //   92: astore #6
    //   94: aload #6
    //   96: invokespecial <init> : ()V
    //   99: ldc 'DownloadDispatcher'
    //   101: aload #6
    //   103: ldc 'finish cancel bunch task manually: '
    //   105: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   108: aload_1
    //   109: arraylength
    //   110: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   113: ldc ' consume '
    //   115: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   118: invokestatic uptimeMillis : ()J
    //   121: lload #4
    //   123: lsub
    //   124: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   127: ldc 'ms'
    //   129: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   132: invokevirtual toString : ()Ljava/lang/String;
    //   135: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   138: aload_0
    //   139: monitorexit
    //   140: return
    //   141: astore #6
    //   143: aload_0
    //   144: aload #7
    //   146: aload #8
    //   148: invokespecial handleCanceledCalls : (Ljava/util/List;Ljava/util/List;)V
    //   151: new java/lang/StringBuilder
    //   154: astore #7
    //   156: aload #7
    //   158: invokespecial <init> : ()V
    //   161: ldc 'DownloadDispatcher'
    //   163: aload #7
    //   165: ldc 'finish cancel bunch task manually: '
    //   167: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   170: aload_1
    //   171: arraylength
    //   172: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   175: ldc ' consume '
    //   177: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   180: invokestatic uptimeMillis : ()J
    //   183: lload #4
    //   185: lsub
    //   186: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   189: ldc 'ms'
    //   191: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   194: invokevirtual toString : ()Ljava/lang/String;
    //   197: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   200: aload #6
    //   202: athrow
    //   203: astore_1
    //   204: aload_0
    //   205: monitorexit
    //   206: aload_1
    //   207: athrow
    // Exception table:
    //   from	to	target	type
    //   2	54	203	finally
    //   54	57	141	finally
    //   64	75	141	finally
    //   81	138	203	finally
    //   143	203	203	finally
    //   204	206	203	finally
  }
  
  private void enqueueIgnorePriority(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: iconst_1
    //   4: aload_0
    //   5: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   8: invokestatic create : (Lcom/liulishuo/okdownload/DownloadTask;ZLcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/download/DownloadCall;
    //   11: astore_1
    //   12: aload_0
    //   13: invokespecial runningAsyncSize : ()I
    //   16: aload_0
    //   17: getfield maxParallelRunningCount : I
    //   20: if_icmpge -> 47
    //   23: aload_0
    //   24: getfield runningAsyncCalls : Ljava/util/List;
    //   27: aload_1
    //   28: invokeinterface add : (Ljava/lang/Object;)Z
    //   33: pop
    //   34: aload_0
    //   35: invokevirtual getExecutorService : ()Ljava/util/concurrent/ExecutorService;
    //   38: aload_1
    //   39: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   44: goto -> 58
    //   47: aload_0
    //   48: getfield readyAsyncCalls : Ljava/util/List;
    //   51: aload_1
    //   52: invokeinterface add : (Ljava/lang/Object;)Z
    //   57: pop
    //   58: aload_0
    //   59: monitorexit
    //   60: return
    //   61: astore_1
    //   62: aload_0
    //   63: monitorexit
    //   64: aload_1
    //   65: athrow
    // Exception table:
    //   from	to	target	type
    //   2	44	61	finally
    //   47	58	61	finally
    //   62	64	61	finally
  }
  
  private void enqueueLocked(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore #4
    //   7: aload #4
    //   9: ldc 'enqueueLocked for single task: '
    //   11: invokespecial <init> : (Ljava/lang/String;)V
    //   14: ldc 'DownloadDispatcher'
    //   16: aload #4
    //   18: aload_1
    //   19: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   22: invokevirtual toString : ()Ljava/lang/String;
    //   25: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   28: aload_0
    //   29: aload_1
    //   30: invokevirtual inspectCompleted : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   33: istore_3
    //   34: iload_3
    //   35: ifeq -> 41
    //   38: aload_0
    //   39: monitorexit
    //   40: return
    //   41: aload_0
    //   42: aload_1
    //   43: invokespecial inspectForConflict : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   46: istore_3
    //   47: iload_3
    //   48: ifeq -> 54
    //   51: aload_0
    //   52: monitorexit
    //   53: return
    //   54: aload_0
    //   55: getfield readyAsyncCalls : Ljava/util/List;
    //   58: invokeinterface size : ()I
    //   63: istore_2
    //   64: aload_0
    //   65: aload_1
    //   66: invokespecial enqueueIgnorePriority : (Lcom/liulishuo/okdownload/DownloadTask;)V
    //   69: iload_2
    //   70: aload_0
    //   71: getfield readyAsyncCalls : Ljava/util/List;
    //   74: invokeinterface size : ()I
    //   79: if_icmpeq -> 89
    //   82: aload_0
    //   83: getfield readyAsyncCalls : Ljava/util/List;
    //   86: invokestatic sort : (Ljava/util/List;)V
    //   89: aload_0
    //   90: monitorexit
    //   91: return
    //   92: astore_1
    //   93: aload_0
    //   94: monitorexit
    //   95: aload_1
    //   96: athrow
    // Exception table:
    //   from	to	target	type
    //   2	34	92	finally
    //   41	47	92	finally
    //   54	89	92	finally
    //   93	95	92	finally
  }
  
  private void enqueueLocked(DownloadTask[] paramArrayOfDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: invokestatic uptimeMillis : ()J
    //   5: lstore_3
    //   6: new java/lang/StringBuilder
    //   9: astore #5
    //   11: aload #5
    //   13: ldc 'start enqueueLocked for bunch task: '
    //   15: invokespecial <init> : (Ljava/lang/String;)V
    //   18: ldc 'DownloadDispatcher'
    //   20: aload #5
    //   22: aload_1
    //   23: arraylength
    //   24: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   27: invokevirtual toString : ()Ljava/lang/String;
    //   30: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   33: new java/util/ArrayList
    //   36: astore #5
    //   38: aload #5
    //   40: invokespecial <init> : ()V
    //   43: aload #5
    //   45: aload_1
    //   46: invokestatic addAll : (Ljava/util/Collection;[Ljava/lang/Object;)Z
    //   49: pop
    //   50: aload #5
    //   52: invokeinterface size : ()I
    //   57: iconst_1
    //   58: if_icmple -> 66
    //   61: aload #5
    //   63: invokestatic sort : (Ljava/util/List;)V
    //   66: aload_0
    //   67: getfield readyAsyncCalls : Ljava/util/List;
    //   70: invokeinterface size : ()I
    //   75: istore_2
    //   76: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   79: invokevirtual downloadStrategy : ()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    //   82: invokevirtual inspectNetworkAvailable : ()V
    //   85: new java/util/ArrayList
    //   88: astore #6
    //   90: aload #6
    //   92: invokespecial <init> : ()V
    //   95: new java/util/ArrayList
    //   98: astore #10
    //   100: aload #10
    //   102: invokespecial <init> : ()V
    //   105: new java/util/ArrayList
    //   108: astore #8
    //   110: aload #8
    //   112: invokespecial <init> : ()V
    //   115: aload #5
    //   117: invokeinterface iterator : ()Ljava/util/Iterator;
    //   122: astore #7
    //   124: aload #7
    //   126: invokeinterface hasNext : ()Z
    //   131: ifeq -> 185
    //   134: aload #7
    //   136: invokeinterface next : ()Ljava/lang/Object;
    //   141: checkcast com/liulishuo/okdownload/DownloadTask
    //   144: astore #9
    //   146: aload_0
    //   147: aload #9
    //   149: aload #6
    //   151: invokevirtual inspectCompleted : (Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Collection;)Z
    //   154: ifeq -> 160
    //   157: goto -> 124
    //   160: aload_0
    //   161: aload #9
    //   163: aload #10
    //   165: aload #8
    //   167: invokespecial inspectForConflict : (Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Collection;Ljava/util/Collection;)Z
    //   170: ifeq -> 176
    //   173: goto -> 124
    //   176: aload_0
    //   177: aload #9
    //   179: invokespecial enqueueIgnorePriority : (Lcom/liulishuo/okdownload/DownloadTask;)V
    //   182: goto -> 124
    //   185: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   188: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   191: aload #6
    //   193: aload #10
    //   195: aload #8
    //   197: invokevirtual endTasks : (Ljava/util/Collection;Ljava/util/Collection;Ljava/util/Collection;)V
    //   200: goto -> 230
    //   203: astore #7
    //   205: new java/util/ArrayList
    //   208: astore #6
    //   210: aload #6
    //   212: aload #5
    //   214: invokespecial <init> : (Ljava/util/Collection;)V
    //   217: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   220: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   223: aload #6
    //   225: aload #7
    //   227: invokevirtual endTasksWithError : (Ljava/util/Collection;Ljava/lang/Exception;)V
    //   230: iload_2
    //   231: aload_0
    //   232: getfield readyAsyncCalls : Ljava/util/List;
    //   235: invokeinterface size : ()I
    //   240: if_icmpeq -> 250
    //   243: aload_0
    //   244: getfield readyAsyncCalls : Ljava/util/List;
    //   247: invokestatic sort : (Ljava/util/List;)V
    //   250: new java/lang/StringBuilder
    //   253: astore #5
    //   255: aload #5
    //   257: invokespecial <init> : ()V
    //   260: ldc 'DownloadDispatcher'
    //   262: aload #5
    //   264: ldc 'end enqueueLocked for bunch task: '
    //   266: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   269: aload_1
    //   270: arraylength
    //   271: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   274: ldc ' consume '
    //   276: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   279: invokestatic uptimeMillis : ()J
    //   282: lload_3
    //   283: lsub
    //   284: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   287: ldc 'ms'
    //   289: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   292: invokevirtual toString : ()Ljava/lang/String;
    //   295: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   298: aload_0
    //   299: monitorexit
    //   300: return
    //   301: astore_1
    //   302: aload_0
    //   303: monitorexit
    //   304: aload_1
    //   305: athrow
    // Exception table:
    //   from	to	target	type
    //   2	66	301	finally
    //   66	76	301	finally
    //   76	124	203	java/net/UnknownHostException
    //   76	124	301	finally
    //   124	157	203	java/net/UnknownHostException
    //   124	157	301	finally
    //   160	173	203	java/net/UnknownHostException
    //   160	173	301	finally
    //   176	182	203	java/net/UnknownHostException
    //   176	182	301	finally
    //   185	200	203	java/net/UnknownHostException
    //   185	200	301	finally
    //   205	230	301	finally
    //   230	250	301	finally
    //   250	298	301	finally
    //   302	304	301	finally
  }
  
  private void filterCanceledCalls(IdentifiedTask paramIdentifiedTask, List<DownloadCall> paramList1, List<DownloadCall> paramList2) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield readyAsyncCalls : Ljava/util/List;
    //   6: invokeinterface iterator : ()Ljava/util/Iterator;
    //   11: astore #4
    //   13: aload #4
    //   15: invokeinterface hasNext : ()Z
    //   20: ifeq -> 100
    //   23: aload #4
    //   25: invokeinterface next : ()Ljava/lang/Object;
    //   30: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   33: astore #5
    //   35: aload #5
    //   37: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   40: aload_1
    //   41: if_acmpeq -> 59
    //   44: aload #5
    //   46: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   49: invokevirtual getId : ()I
    //   52: aload_1
    //   53: invokevirtual getId : ()I
    //   56: if_icmpne -> 13
    //   59: aload #5
    //   61: invokevirtual isCanceled : ()Z
    //   64: ifne -> 97
    //   67: aload #5
    //   69: invokevirtual isFinishing : ()Z
    //   72: ifeq -> 78
    //   75: goto -> 97
    //   78: aload #4
    //   80: invokeinterface remove : ()V
    //   85: aload_2
    //   86: aload #5
    //   88: invokeinterface add : (Ljava/lang/Object;)Z
    //   93: pop
    //   94: aload_0
    //   95: monitorexit
    //   96: return
    //   97: aload_0
    //   98: monitorexit
    //   99: return
    //   100: aload_0
    //   101: getfield runningAsyncCalls : Ljava/util/List;
    //   104: invokeinterface iterator : ()Ljava/util/Iterator;
    //   109: astore #4
    //   111: aload #4
    //   113: invokeinterface hasNext : ()Z
    //   118: ifeq -> 178
    //   121: aload #4
    //   123: invokeinterface next : ()Ljava/lang/Object;
    //   128: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   131: astore #5
    //   133: aload #5
    //   135: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   138: aload_1
    //   139: if_acmpeq -> 157
    //   142: aload #5
    //   144: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   147: invokevirtual getId : ()I
    //   150: aload_1
    //   151: invokevirtual getId : ()I
    //   154: if_icmpne -> 111
    //   157: aload_2
    //   158: aload #5
    //   160: invokeinterface add : (Ljava/lang/Object;)Z
    //   165: pop
    //   166: aload_3
    //   167: aload #5
    //   169: invokeinterface add : (Ljava/lang/Object;)Z
    //   174: pop
    //   175: aload_0
    //   176: monitorexit
    //   177: return
    //   178: aload_0
    //   179: getfield runningSyncCalls : Ljava/util/List;
    //   182: invokeinterface iterator : ()Ljava/util/Iterator;
    //   187: astore #5
    //   189: aload #5
    //   191: invokeinterface hasNext : ()Z
    //   196: ifeq -> 256
    //   199: aload #5
    //   201: invokeinterface next : ()Ljava/lang/Object;
    //   206: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   209: astore #4
    //   211: aload #4
    //   213: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   216: aload_1
    //   217: if_acmpeq -> 235
    //   220: aload #4
    //   222: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   225: invokevirtual getId : ()I
    //   228: aload_1
    //   229: invokevirtual getId : ()I
    //   232: if_icmpne -> 189
    //   235: aload_2
    //   236: aload #4
    //   238: invokeinterface add : (Ljava/lang/Object;)Z
    //   243: pop
    //   244: aload_3
    //   245: aload #4
    //   247: invokeinterface add : (Ljava/lang/Object;)Z
    //   252: pop
    //   253: aload_0
    //   254: monitorexit
    //   255: return
    //   256: aload_0
    //   257: monitorexit
    //   258: return
    //   259: astore_1
    //   260: aload_0
    //   261: monitorexit
    //   262: aload_1
    //   263: athrow
    // Exception table:
    //   from	to	target	type
    //   2	13	259	finally
    //   13	59	259	finally
    //   59	75	259	finally
    //   78	94	259	finally
    //   100	111	259	finally
    //   111	157	259	finally
    //   157	175	259	finally
    //   178	189	259	finally
    //   189	235	259	finally
    //   235	253	259	finally
    //   260	262	259	finally
  }
  
  private void handleCanceledCalls(List<DownloadCall> paramList1, List<DownloadCall> paramList2) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_3
    //   6: aload_3
    //   7: ldc 'handle cancel calls, cancel calls: '
    //   9: invokespecial <init> : (Ljava/lang/String;)V
    //   12: ldc 'DownloadDispatcher'
    //   14: aload_3
    //   15: aload_2
    //   16: invokeinterface size : ()I
    //   21: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   24: invokevirtual toString : ()Ljava/lang/String;
    //   27: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   30: aload_2
    //   31: invokeinterface isEmpty : ()Z
    //   36: ifne -> 83
    //   39: aload_2
    //   40: invokeinterface iterator : ()Ljava/util/Iterator;
    //   45: astore_2
    //   46: aload_2
    //   47: invokeinterface hasNext : ()Z
    //   52: ifeq -> 83
    //   55: aload_2
    //   56: invokeinterface next : ()Ljava/lang/Object;
    //   61: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   64: astore_3
    //   65: aload_3
    //   66: invokevirtual cancel : ()Z
    //   69: ifne -> 46
    //   72: aload_1
    //   73: aload_3
    //   74: invokeinterface remove : (Ljava/lang/Object;)Z
    //   79: pop
    //   80: goto -> 46
    //   83: new java/lang/StringBuilder
    //   86: astore_2
    //   87: aload_2
    //   88: invokespecial <init> : ()V
    //   91: ldc 'DownloadDispatcher'
    //   93: aload_2
    //   94: ldc 'handle cancel calls, callback cancel event: '
    //   96: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   99: aload_1
    //   100: invokeinterface size : ()I
    //   105: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   108: invokevirtual toString : ()Ljava/lang/String;
    //   111: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   114: aload_1
    //   115: invokeinterface isEmpty : ()Z
    //   120: ifne -> 225
    //   123: aload_1
    //   124: invokeinterface size : ()I
    //   129: iconst_1
    //   130: if_icmpgt -> 169
    //   133: aload_1
    //   134: iconst_0
    //   135: invokeinterface get : (I)Ljava/lang/Object;
    //   140: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   143: astore_1
    //   144: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   147: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   150: invokevirtual dispatch : ()Lcom/liulishuo/okdownload/DownloadListener;
    //   153: aload_1
    //   154: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   157: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   160: aconst_null
    //   161: invokeinterface taskEnd : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   166: goto -> 225
    //   169: new java/util/ArrayList
    //   172: astore_2
    //   173: aload_2
    //   174: invokespecial <init> : ()V
    //   177: aload_1
    //   178: invokeinterface iterator : ()Ljava/util/Iterator;
    //   183: astore_1
    //   184: aload_1
    //   185: invokeinterface hasNext : ()Z
    //   190: ifeq -> 215
    //   193: aload_2
    //   194: aload_1
    //   195: invokeinterface next : ()Ljava/lang/Object;
    //   200: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   203: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   206: invokeinterface add : (Ljava/lang/Object;)Z
    //   211: pop
    //   212: goto -> 184
    //   215: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   218: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   221: aload_2
    //   222: invokevirtual endTasksWithCanceled : (Ljava/util/Collection;)V
    //   225: aload_0
    //   226: monitorexit
    //   227: return
    //   228: astore_1
    //   229: aload_0
    //   230: monitorexit
    //   231: aload_1
    //   232: athrow
    // Exception table:
    //   from	to	target	type
    //   2	46	228	finally
    //   46	80	228	finally
    //   83	166	228	finally
    //   169	184	228	finally
    //   184	212	228	finally
    //   215	225	228	finally
    //   229	231	228	finally
  }
  
  private boolean inspectForConflict(DownloadTask paramDownloadTask) {
    return inspectForConflict(paramDownloadTask, null, null);
  }
  
  private boolean inspectForConflict(DownloadTask paramDownloadTask, Collection<DownloadTask> paramCollection1, Collection<DownloadTask> paramCollection2) {
    return (inspectForConflict(paramDownloadTask, this.readyAsyncCalls, paramCollection1, paramCollection2) || inspectForConflict(paramDownloadTask, this.runningAsyncCalls, paramCollection1, paramCollection2) || inspectForConflict(paramDownloadTask, this.runningSyncCalls, paramCollection1, paramCollection2));
  }
  
  private void processCalls() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield skipProceedCallCount : Ljava/util/concurrent/atomic/AtomicInteger;
    //   6: invokevirtual get : ()I
    //   9: istore_1
    //   10: iload_1
    //   11: ifle -> 17
    //   14: aload_0
    //   15: monitorexit
    //   16: return
    //   17: aload_0
    //   18: invokespecial runningAsyncSize : ()I
    //   21: istore_1
    //   22: aload_0
    //   23: getfield maxParallelRunningCount : I
    //   26: istore_2
    //   27: iload_1
    //   28: iload_2
    //   29: if_icmplt -> 35
    //   32: aload_0
    //   33: monitorexit
    //   34: return
    //   35: aload_0
    //   36: getfield readyAsyncCalls : Ljava/util/List;
    //   39: invokeinterface isEmpty : ()Z
    //   44: istore_3
    //   45: iload_3
    //   46: ifeq -> 52
    //   49: aload_0
    //   50: monitorexit
    //   51: return
    //   52: aload_0
    //   53: getfield readyAsyncCalls : Ljava/util/List;
    //   56: invokeinterface iterator : ()Ljava/util/Iterator;
    //   61: astore #4
    //   63: aload #4
    //   65: invokeinterface hasNext : ()Z
    //   70: ifeq -> 172
    //   73: aload #4
    //   75: invokeinterface next : ()Ljava/lang/Object;
    //   80: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   83: astore #5
    //   85: aload #4
    //   87: invokeinterface remove : ()V
    //   92: aload #5
    //   94: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   97: astore #6
    //   99: aload_0
    //   100: aload #6
    //   102: invokevirtual isFileConflictAfterRun : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   105: ifeq -> 131
    //   108: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   111: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   114: invokevirtual dispatch : ()Lcom/liulishuo/okdownload/DownloadListener;
    //   117: aload #6
    //   119: getstatic com/liulishuo/okdownload/core/cause/EndCause.FILE_BUSY : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   122: aconst_null
    //   123: invokeinterface taskEnd : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   128: goto -> 63
    //   131: aload_0
    //   132: getfield runningAsyncCalls : Ljava/util/List;
    //   135: aload #5
    //   137: invokeinterface add : (Ljava/lang/Object;)Z
    //   142: pop
    //   143: aload_0
    //   144: invokevirtual getExecutorService : ()Ljava/util/concurrent/ExecutorService;
    //   147: aload #5
    //   149: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   154: aload_0
    //   155: invokespecial runningAsyncSize : ()I
    //   158: istore_1
    //   159: aload_0
    //   160: getfield maxParallelRunningCount : I
    //   163: istore_2
    //   164: iload_1
    //   165: iload_2
    //   166: if_icmplt -> 63
    //   169: aload_0
    //   170: monitorexit
    //   171: return
    //   172: aload_0
    //   173: monitorexit
    //   174: return
    //   175: astore #4
    //   177: aload_0
    //   178: monitorexit
    //   179: aload #4
    //   181: athrow
    // Exception table:
    //   from	to	target	type
    //   2	10	175	finally
    //   17	27	175	finally
    //   35	45	175	finally
    //   52	63	175	finally
    //   63	128	175	finally
    //   131	164	175	finally
    //   177	179	175	finally
  }
  
  private int runningAsyncSize() {
    return this.runningAsyncCalls.size() - this.flyingCanceledAsyncCallCount.get();
  }
  
  public static void setMaxParallelRunningCount(int paramInt) {
    DownloadDispatcher downloadDispatcher = OkDownload.with().downloadDispatcher();
    if (downloadDispatcher.getClass() == DownloadDispatcher.class) {
      downloadDispatcher.maxParallelRunningCount = Math.max(1, paramInt);
      return;
    } 
    throw new IllegalStateException("The current dispatcher is " + downloadDispatcher + " not DownloadDispatcher exactly!");
  }
  
  public void cancel(IdentifiedTask[] paramArrayOfIdentifiedTask) {
    this.skipProceedCallCount.incrementAndGet();
    cancelLocked(paramArrayOfIdentifiedTask);
    this.skipProceedCallCount.decrementAndGet();
    processCalls();
  }
  
  public boolean cancel(int paramInt) {
    this.skipProceedCallCount.incrementAndGet();
    boolean bool = cancelLocked((IdentifiedTask)DownloadTask.mockTaskForCompare(paramInt));
    this.skipProceedCallCount.decrementAndGet();
    processCalls();
    return bool;
  }
  
  public boolean cancel(IdentifiedTask paramIdentifiedTask) {
    this.skipProceedCallCount.incrementAndGet();
    boolean bool = cancelLocked(paramIdentifiedTask);
    this.skipProceedCallCount.decrementAndGet();
    processCalls();
    return bool;
  }
  
  public void cancelAll() {
    this.skipProceedCallCount.incrementAndGet();
    ArrayList<DownloadTask> arrayList = new ArrayList();
    Iterator<DownloadCall> iterator = this.readyAsyncCalls.iterator();
    while (iterator.hasNext())
      arrayList.add(((DownloadCall)iterator.next()).task); 
    iterator = this.runningAsyncCalls.iterator();
    while (iterator.hasNext())
      arrayList.add(((DownloadCall)iterator.next()).task); 
    iterator = this.runningSyncCalls.iterator();
    while (iterator.hasNext())
      arrayList.add(((DownloadCall)iterator.next()).task); 
    if (!arrayList.isEmpty())
      cancelLocked((IdentifiedTask[])arrayList.toArray((Object[])new DownloadTask[arrayList.size()])); 
    this.skipProceedCallCount.decrementAndGet();
  }
  
  boolean cancelLocked(IdentifiedTask paramIdentifiedTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore #4
    //   7: aload #4
    //   9: ldc_w 'cancel manually: '
    //   12: invokespecial <init> : (Ljava/lang/String;)V
    //   15: ldc 'DownloadDispatcher'
    //   17: aload #4
    //   19: aload_1
    //   20: invokevirtual getId : ()I
    //   23: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   26: invokevirtual toString : ()Ljava/lang/String;
    //   29: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   32: new java/util/ArrayList
    //   35: astore #4
    //   37: aload #4
    //   39: invokespecial <init> : ()V
    //   42: new java/util/ArrayList
    //   45: astore #5
    //   47: aload #5
    //   49: invokespecial <init> : ()V
    //   52: aload_0
    //   53: aload_1
    //   54: aload #4
    //   56: aload #5
    //   58: invokespecial filterCanceledCalls : (Lcom/liulishuo/okdownload/core/IdentifiedTask;Ljava/util/List;Ljava/util/List;)V
    //   61: aload_0
    //   62: aload #4
    //   64: aload #5
    //   66: invokespecial handleCanceledCalls : (Ljava/util/List;Ljava/util/List;)V
    //   69: aload #4
    //   71: invokeinterface size : ()I
    //   76: ifgt -> 99
    //   79: aload #5
    //   81: invokeinterface size : ()I
    //   86: istore_2
    //   87: iload_2
    //   88: ifle -> 94
    //   91: goto -> 99
    //   94: iconst_0
    //   95: istore_3
    //   96: goto -> 101
    //   99: iconst_1
    //   100: istore_3
    //   101: aload_0
    //   102: monitorexit
    //   103: iload_3
    //   104: ireturn
    //   105: astore_1
    //   106: aload_0
    //   107: aload #4
    //   109: aload #5
    //   111: invokespecial handleCanceledCalls : (Ljava/util/List;Ljava/util/List;)V
    //   114: aload_1
    //   115: athrow
    //   116: astore_1
    //   117: aload_0
    //   118: monitorexit
    //   119: aload_1
    //   120: athrow
    // Exception table:
    //   from	to	target	type
    //   2	52	116	finally
    //   52	61	105	finally
    //   61	87	116	finally
    //   106	116	116	finally
    //   117	119	116	finally
  }
  
  public void enqueue(DownloadTask paramDownloadTask) {
    this.skipProceedCallCount.incrementAndGet();
    enqueueLocked(paramDownloadTask);
    this.skipProceedCallCount.decrementAndGet();
  }
  
  public void enqueue(DownloadTask[] paramArrayOfDownloadTask) {
    this.skipProceedCallCount.incrementAndGet();
    enqueueLocked(paramArrayOfDownloadTask);
    this.skipProceedCallCount.decrementAndGet();
  }
  
  public void execute(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: ldc 'DownloadDispatcher'
    //   2: new java/lang/StringBuilder
    //   5: dup
    //   6: ldc_w 'execute: '
    //   9: invokespecial <init> : (Ljava/lang/String;)V
    //   12: aload_1
    //   13: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   16: invokevirtual toString : ()Ljava/lang/String;
    //   19: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   22: aload_0
    //   23: monitorenter
    //   24: aload_0
    //   25: aload_1
    //   26: invokevirtual inspectCompleted : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   29: ifeq -> 35
    //   32: aload_0
    //   33: monitorexit
    //   34: return
    //   35: aload_0
    //   36: aload_1
    //   37: invokespecial inspectForConflict : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   40: ifeq -> 46
    //   43: aload_0
    //   44: monitorexit
    //   45: return
    //   46: aload_1
    //   47: iconst_0
    //   48: aload_0
    //   49: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   52: invokestatic create : (Lcom/liulishuo/okdownload/DownloadTask;ZLcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/download/DownloadCall;
    //   55: astore_1
    //   56: aload_0
    //   57: getfield runningSyncCalls : Ljava/util/List;
    //   60: aload_1
    //   61: invokeinterface add : (Ljava/lang/Object;)Z
    //   66: pop
    //   67: aload_0
    //   68: monitorexit
    //   69: aload_0
    //   70: aload_1
    //   71: invokevirtual syncRunCall : (Lcom/liulishuo/okdownload/core/download/DownloadCall;)V
    //   74: return
    //   75: astore_1
    //   76: aload_0
    //   77: monitorexit
    //   78: aload_1
    //   79: athrow
    // Exception table:
    //   from	to	target	type
    //   24	34	75	finally
    //   35	45	75	finally
    //   46	69	75	finally
    //   76	78	75	finally
  }
  
  public DownloadTask findSameTask(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_2
    //   6: aload_2
    //   7: ldc_w 'findSameTask: '
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: ldc 'DownloadDispatcher'
    //   15: aload_2
    //   16: aload_1
    //   17: invokevirtual getId : ()I
    //   20: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   29: aload_0
    //   30: getfield readyAsyncCalls : Ljava/util/List;
    //   33: invokeinterface iterator : ()Ljava/util/Iterator;
    //   38: astore_3
    //   39: aload_3
    //   40: invokeinterface hasNext : ()Z
    //   45: ifeq -> 85
    //   48: aload_3
    //   49: invokeinterface next : ()Ljava/lang/Object;
    //   54: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   57: astore_2
    //   58: aload_2
    //   59: invokevirtual isCanceled : ()Z
    //   62: ifeq -> 68
    //   65: goto -> 39
    //   68: aload_2
    //   69: aload_1
    //   70: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   73: ifeq -> 39
    //   76: aload_2
    //   77: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   80: astore_1
    //   81: aload_0
    //   82: monitorexit
    //   83: aload_1
    //   84: areturn
    //   85: aload_0
    //   86: getfield runningAsyncCalls : Ljava/util/List;
    //   89: invokeinterface iterator : ()Ljava/util/Iterator;
    //   94: astore_2
    //   95: aload_2
    //   96: invokeinterface hasNext : ()Z
    //   101: ifeq -> 141
    //   104: aload_2
    //   105: invokeinterface next : ()Ljava/lang/Object;
    //   110: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   113: astore_3
    //   114: aload_3
    //   115: invokevirtual isCanceled : ()Z
    //   118: ifeq -> 124
    //   121: goto -> 95
    //   124: aload_3
    //   125: aload_1
    //   126: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   129: ifeq -> 95
    //   132: aload_3
    //   133: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   136: astore_1
    //   137: aload_0
    //   138: monitorexit
    //   139: aload_1
    //   140: areturn
    //   141: aload_0
    //   142: getfield runningSyncCalls : Ljava/util/List;
    //   145: invokeinterface iterator : ()Ljava/util/Iterator;
    //   150: astore_2
    //   151: aload_2
    //   152: invokeinterface hasNext : ()Z
    //   157: ifeq -> 197
    //   160: aload_2
    //   161: invokeinterface next : ()Ljava/lang/Object;
    //   166: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   169: astore_3
    //   170: aload_3
    //   171: invokevirtual isCanceled : ()Z
    //   174: ifeq -> 180
    //   177: goto -> 151
    //   180: aload_3
    //   181: aload_1
    //   182: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   185: ifeq -> 151
    //   188: aload_3
    //   189: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   192: astore_1
    //   193: aload_0
    //   194: monitorexit
    //   195: aload_1
    //   196: areturn
    //   197: aload_0
    //   198: monitorexit
    //   199: aconst_null
    //   200: areturn
    //   201: astore_1
    //   202: aload_0
    //   203: monitorexit
    //   204: aload_1
    //   205: athrow
    // Exception table:
    //   from	to	target	type
    //   2	39	201	finally
    //   39	65	201	finally
    //   68	81	201	finally
    //   85	95	201	finally
    //   95	121	201	finally
    //   124	137	201	finally
    //   141	151	201	finally
    //   151	177	201	finally
    //   180	193	201	finally
    //   202	204	201	finally
  }
  
  public void finish(DownloadCall paramDownloadCall) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: getfield asyncExecuted : Z
    //   6: istore_2
    //   7: aload_0
    //   8: getfield finishingCalls : Ljava/util/List;
    //   11: aload_1
    //   12: invokeinterface contains : (Ljava/lang/Object;)Z
    //   17: ifeq -> 28
    //   20: aload_0
    //   21: getfield finishingCalls : Ljava/util/List;
    //   24: astore_3
    //   25: goto -> 45
    //   28: iload_2
    //   29: ifeq -> 40
    //   32: aload_0
    //   33: getfield runningAsyncCalls : Ljava/util/List;
    //   36: astore_3
    //   37: goto -> 45
    //   40: aload_0
    //   41: getfield runningSyncCalls : Ljava/util/List;
    //   44: astore_3
    //   45: aload_3
    //   46: aload_1
    //   47: invokeinterface remove : (Ljava/lang/Object;)Z
    //   52: ifeq -> 85
    //   55: iload_2
    //   56: ifeq -> 74
    //   59: aload_1
    //   60: invokevirtual isCanceled : ()Z
    //   63: ifeq -> 74
    //   66: aload_0
    //   67: getfield flyingCanceledAsyncCallCount : Ljava/util/concurrent/atomic/AtomicInteger;
    //   70: invokevirtual decrementAndGet : ()I
    //   73: pop
    //   74: iload_2
    //   75: ifeq -> 82
    //   78: aload_0
    //   79: invokespecial processCalls : ()V
    //   82: aload_0
    //   83: monitorexit
    //   84: return
    //   85: new java/lang/AssertionError
    //   88: astore_1
    //   89: aload_1
    //   90: ldc_w 'Call wasn't in-flight!'
    //   93: invokespecial <init> : (Ljava/lang/Object;)V
    //   96: aload_1
    //   97: athrow
    //   98: astore_1
    //   99: aload_0
    //   100: monitorexit
    //   101: aload_1
    //   102: athrow
    // Exception table:
    //   from	to	target	type
    //   2	25	98	finally
    //   32	37	98	finally
    //   40	45	98	finally
    //   45	55	98	finally
    //   59	74	98	finally
    //   78	82	98	finally
    //   85	98	98	finally
    //   99	101	98	finally
  }
  
  public void flyingCanceled(DownloadCall paramDownloadCall) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_2
    //   6: aload_2
    //   7: ldc_w 'flying canceled: '
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: ldc 'DownloadDispatcher'
    //   15: aload_2
    //   16: aload_1
    //   17: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   20: invokevirtual getId : ()I
    //   23: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   26: invokevirtual toString : ()Ljava/lang/String;
    //   29: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   32: aload_1
    //   33: getfield asyncExecuted : Z
    //   36: ifeq -> 47
    //   39: aload_0
    //   40: getfield flyingCanceledAsyncCallCount : Ljava/util/concurrent/atomic/AtomicInteger;
    //   43: invokevirtual incrementAndGet : ()I
    //   46: pop
    //   47: aload_0
    //   48: monitorexit
    //   49: return
    //   50: astore_1
    //   51: aload_0
    //   52: monitorexit
    //   53: aload_1
    //   54: athrow
    // Exception table:
    //   from	to	target	type
    //   2	47	50	finally
    //   51	53	50	finally
  }
  
  ExecutorService getExecutorService() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield executorService : Ljava/util/concurrent/ExecutorService;
    //   6: ifnonnull -> 50
    //   9: new java/util/concurrent/ThreadPoolExecutor
    //   12: astore_1
    //   13: getstatic java/util/concurrent/TimeUnit.SECONDS : Ljava/util/concurrent/TimeUnit;
    //   16: astore_2
    //   17: new java/util/concurrent/SynchronousQueue
    //   20: astore_3
    //   21: aload_3
    //   22: invokespecial <init> : ()V
    //   25: aload_1
    //   26: iconst_0
    //   27: ldc_w 2147483647
    //   30: ldc2_w 60
    //   33: aload_2
    //   34: aload_3
    //   35: ldc_w 'OkDownload Download'
    //   38: iconst_0
    //   39: invokestatic threadFactory : (Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    //   42: invokespecial <init> : (IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    //   45: aload_0
    //   46: aload_1
    //   47: putfield executorService : Ljava/util/concurrent/ExecutorService;
    //   50: aload_0
    //   51: getfield executorService : Ljava/util/concurrent/ExecutorService;
    //   54: astore_1
    //   55: aload_0
    //   56: monitorexit
    //   57: aload_1
    //   58: areturn
    //   59: astore_1
    //   60: aload_0
    //   61: monitorexit
    //   62: aload_1
    //   63: athrow
    // Exception table:
    //   from	to	target	type
    //   2	50	59	finally
    //   50	55	59	finally
    //   60	62	59	finally
  }
  
  boolean inspectCompleted(DownloadTask paramDownloadTask) {
    return inspectCompleted(paramDownloadTask, null);
  }
  
  boolean inspectCompleted(DownloadTask paramDownloadTask, Collection<DownloadTask> paramCollection) {
    if (paramDownloadTask.isPassIfAlreadyCompleted() && StatusUtil.isCompleted(paramDownloadTask)) {
      if (paramDownloadTask.getFilename() == null && !OkDownload.with().downloadStrategy().validFilenameFromStore(paramDownloadTask))
        return false; 
      OkDownload.with().downloadStrategy().validInfoOnCompleted(paramDownloadTask, this.store);
      if (paramCollection != null) {
        paramCollection.add(paramDownloadTask);
      } else {
        OkDownload.with().callbackDispatcher().dispatch().taskEnd(paramDownloadTask, EndCause.COMPLETED, null);
      } 
      return true;
    } 
    return false;
  }
  
  boolean inspectForConflict(DownloadTask paramDownloadTask, Collection<DownloadCall> paramCollection, Collection<DownloadTask> paramCollection1, Collection<DownloadTask> paramCollection2) {
    CallbackDispatcher callbackDispatcher = OkDownload.with().callbackDispatcher();
    Iterator<DownloadCall> iterator = paramCollection.iterator();
    while (iterator.hasNext()) {
      DownloadCall downloadCall = iterator.next();
      if (downloadCall.isCanceled())
        continue; 
      if (downloadCall.equalsTask(paramDownloadTask)) {
        if (downloadCall.isFinishing()) {
          Util.d("DownloadDispatcher", "task: " + paramDownloadTask.getId() + " is finishing, move it to finishing list");
          this.finishingCalls.add(downloadCall);
          iterator.remove();
          return false;
        } 
        if (paramCollection1 != null) {
          paramCollection1.add(paramDownloadTask);
        } else {
          callbackDispatcher.dispatch().taskEnd(paramDownloadTask, EndCause.SAME_TASK_BUSY, null);
        } 
        return true;
      } 
      File file1 = downloadCall.getFile();
      File file2 = paramDownloadTask.getFile();
      if (file1 != null && file2 != null && file1.equals(file2)) {
        if (paramCollection2 != null) {
          paramCollection2.add(paramDownloadTask);
        } else {
          callbackDispatcher.dispatch().taskEnd(paramDownloadTask, EndCause.FILE_BUSY, null);
        } 
        return true;
      } 
    } 
    return false;
  }
  
  public boolean isFileConflictAfterRun(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_3
    //   6: aload_3
    //   7: ldc_w 'is file conflict after run: '
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: ldc 'DownloadDispatcher'
    //   15: aload_3
    //   16: aload_1
    //   17: invokevirtual getId : ()I
    //   20: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   29: aload_1
    //   30: invokevirtual getFile : ()Ljava/io/File;
    //   33: astore_3
    //   34: aload_3
    //   35: ifnonnull -> 42
    //   38: aload_0
    //   39: monitorexit
    //   40: iconst_0
    //   41: ireturn
    //   42: aload_0
    //   43: getfield runningSyncCalls : Ljava/util/List;
    //   46: invokeinterface iterator : ()Ljava/util/Iterator;
    //   51: astore #4
    //   53: aload #4
    //   55: invokeinterface hasNext : ()Z
    //   60: ifeq -> 125
    //   63: aload #4
    //   65: invokeinterface next : ()Ljava/lang/Object;
    //   70: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   73: astore #5
    //   75: aload #5
    //   77: invokevirtual isCanceled : ()Z
    //   80: ifne -> 53
    //   83: aload #5
    //   85: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   88: aload_1
    //   89: if_acmpne -> 95
    //   92: goto -> 53
    //   95: aload #5
    //   97: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   100: invokevirtual getFile : ()Ljava/io/File;
    //   103: astore #5
    //   105: aload #5
    //   107: ifnull -> 53
    //   110: aload_3
    //   111: aload #5
    //   113: invokevirtual equals : (Ljava/lang/Object;)Z
    //   116: istore_2
    //   117: iload_2
    //   118: ifeq -> 53
    //   121: aload_0
    //   122: monitorexit
    //   123: iconst_1
    //   124: ireturn
    //   125: aload_0
    //   126: getfield runningAsyncCalls : Ljava/util/List;
    //   129: invokeinterface iterator : ()Ljava/util/Iterator;
    //   134: astore #4
    //   136: aload #4
    //   138: invokeinterface hasNext : ()Z
    //   143: ifeq -> 208
    //   146: aload #4
    //   148: invokeinterface next : ()Ljava/lang/Object;
    //   153: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   156: astore #5
    //   158: aload #5
    //   160: invokevirtual isCanceled : ()Z
    //   163: ifne -> 136
    //   166: aload #5
    //   168: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   171: aload_1
    //   172: if_acmpne -> 178
    //   175: goto -> 136
    //   178: aload #5
    //   180: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   183: invokevirtual getFile : ()Ljava/io/File;
    //   186: astore #5
    //   188: aload #5
    //   190: ifnull -> 136
    //   193: aload_3
    //   194: aload #5
    //   196: invokevirtual equals : (Ljava/lang/Object;)Z
    //   199: istore_2
    //   200: iload_2
    //   201: ifeq -> 136
    //   204: aload_0
    //   205: monitorexit
    //   206: iconst_1
    //   207: ireturn
    //   208: aload_0
    //   209: monitorexit
    //   210: iconst_0
    //   211: ireturn
    //   212: astore_1
    //   213: aload_0
    //   214: monitorexit
    //   215: aload_1
    //   216: athrow
    // Exception table:
    //   from	to	target	type
    //   2	34	212	finally
    //   42	53	212	finally
    //   53	92	212	finally
    //   95	105	212	finally
    //   110	117	212	finally
    //   125	136	212	finally
    //   136	175	212	finally
    //   178	188	212	finally
    //   193	200	212	finally
    //   213	215	212	finally
  }
  
  public boolean isPending(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_3
    //   6: aload_3
    //   7: ldc_w 'isPending: '
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: ldc 'DownloadDispatcher'
    //   15: aload_3
    //   16: aload_1
    //   17: invokevirtual getId : ()I
    //   20: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   29: aload_0
    //   30: getfield readyAsyncCalls : Ljava/util/List;
    //   33: invokeinterface iterator : ()Ljava/util/Iterator;
    //   38: astore_3
    //   39: aload_3
    //   40: invokeinterface hasNext : ()Z
    //   45: ifeq -> 85
    //   48: aload_3
    //   49: invokeinterface next : ()Ljava/lang/Object;
    //   54: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   57: astore #4
    //   59: aload #4
    //   61: invokevirtual isCanceled : ()Z
    //   64: ifeq -> 70
    //   67: goto -> 39
    //   70: aload #4
    //   72: aload_1
    //   73: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   76: istore_2
    //   77: iload_2
    //   78: ifeq -> 39
    //   81: aload_0
    //   82: monitorexit
    //   83: iconst_1
    //   84: ireturn
    //   85: aload_0
    //   86: monitorexit
    //   87: iconst_0
    //   88: ireturn
    //   89: astore_1
    //   90: aload_0
    //   91: monitorexit
    //   92: aload_1
    //   93: athrow
    // Exception table:
    //   from	to	target	type
    //   2	39	89	finally
    //   39	67	89	finally
    //   70	77	89	finally
    //   90	92	89	finally
  }
  
  public boolean isRunning(DownloadTask paramDownloadTask) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_3
    //   6: aload_3
    //   7: ldc_w 'isRunning: '
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: ldc 'DownloadDispatcher'
    //   15: aload_3
    //   16: aload_1
    //   17: invokevirtual getId : ()I
    //   20: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   29: aload_0
    //   30: getfield runningSyncCalls : Ljava/util/List;
    //   33: invokeinterface iterator : ()Ljava/util/Iterator;
    //   38: astore #4
    //   40: aload #4
    //   42: invokeinterface hasNext : ()Z
    //   47: ifeq -> 85
    //   50: aload #4
    //   52: invokeinterface next : ()Ljava/lang/Object;
    //   57: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   60: astore_3
    //   61: aload_3
    //   62: invokevirtual isCanceled : ()Z
    //   65: ifeq -> 71
    //   68: goto -> 40
    //   71: aload_3
    //   72: aload_1
    //   73: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   76: istore_2
    //   77: iload_2
    //   78: ifeq -> 40
    //   81: aload_0
    //   82: monitorexit
    //   83: iconst_1
    //   84: ireturn
    //   85: aload_0
    //   86: getfield runningAsyncCalls : Ljava/util/List;
    //   89: invokeinterface iterator : ()Ljava/util/Iterator;
    //   94: astore #4
    //   96: aload #4
    //   98: invokeinterface hasNext : ()Z
    //   103: ifeq -> 141
    //   106: aload #4
    //   108: invokeinterface next : ()Ljava/lang/Object;
    //   113: checkcast com/liulishuo/okdownload/core/download/DownloadCall
    //   116: astore_3
    //   117: aload_3
    //   118: invokevirtual isCanceled : ()Z
    //   121: ifeq -> 127
    //   124: goto -> 96
    //   127: aload_3
    //   128: aload_1
    //   129: invokevirtual equalsTask : (Lcom/liulishuo/okdownload/DownloadTask;)Z
    //   132: istore_2
    //   133: iload_2
    //   134: ifeq -> 96
    //   137: aload_0
    //   138: monitorexit
    //   139: iconst_1
    //   140: ireturn
    //   141: aload_0
    //   142: monitorexit
    //   143: iconst_0
    //   144: ireturn
    //   145: astore_1
    //   146: aload_0
    //   147: monitorexit
    //   148: aload_1
    //   149: athrow
    // Exception table:
    //   from	to	target	type
    //   2	40	145	finally
    //   40	68	145	finally
    //   71	77	145	finally
    //   85	96	145	finally
    //   96	124	145	finally
    //   127	133	145	finally
    //   146	148	145	finally
  }
  
  public void setDownloadStore(DownloadStore paramDownloadStore) {
    this.store = paramDownloadStore;
  }
  
  void syncRunCall(DownloadCall paramDownloadCall) {
    paramDownloadCall.run();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\dispatcher\DownloadDispatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */