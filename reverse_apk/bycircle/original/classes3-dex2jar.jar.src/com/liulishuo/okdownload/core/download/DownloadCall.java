package com.liulishuo.okdownload.core.download;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.NamedRunnable;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

public class DownloadCall extends NamedRunnable implements Comparable<DownloadCall> {
  private static final ExecutorService EXECUTOR = new ThreadPoolExecutor(0, 2147483647, 60L, TimeUnit.SECONDS, new SynchronousQueue<>(), Util.threadFactory("OkDownload Block", false));
  
  static final int MAX_COUNT_RETRY_FOR_PRECONDITION_FAILED = 1;
  
  private static final String TAG = "DownloadCall";
  
  public final boolean asyncExecuted;
  
  final ArrayList<DownloadChain> blockChainList;
  
  volatile DownloadCache cache;
  
  volatile boolean canceled;
  
  volatile Thread currentThread;
  
  volatile boolean finishing;
  
  private final DownloadStore store;
  
  public final DownloadTask task;
  
  private DownloadCall(DownloadTask paramDownloadTask, boolean paramBoolean, DownloadStore paramDownloadStore) {
    this(paramDownloadTask, paramBoolean, new ArrayList<>(), paramDownloadStore);
  }
  
  DownloadCall(DownloadTask paramDownloadTask, boolean paramBoolean, ArrayList<DownloadChain> paramArrayList, DownloadStore paramDownloadStore) {
    super("download call: " + paramDownloadTask.getId());
    this.task = paramDownloadTask;
    this.asyncExecuted = paramBoolean;
    this.blockChainList = paramArrayList;
    this.store = paramDownloadStore;
  }
  
  public static DownloadCall create(DownloadTask paramDownloadTask, boolean paramBoolean, DownloadStore paramDownloadStore) {
    return new DownloadCall(paramDownloadTask, paramBoolean, paramDownloadStore);
  }
  
  private void inspectTaskEnd(DownloadCache paramDownloadCache, EndCause paramEndCause, Exception paramException) {
    // Byte code:
    //   0: aload_2
    //   1: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   4: if_acmpeq -> 111
    //   7: aload_0
    //   8: monitorenter
    //   9: aload_0
    //   10: getfield canceled : Z
    //   13: ifeq -> 19
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: aload_0
    //   20: iconst_1
    //   21: putfield finishing : Z
    //   24: aload_0
    //   25: monitorexit
    //   26: aload_0
    //   27: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   30: aload_0
    //   31: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   34: invokevirtual getId : ()I
    //   37: aload_2
    //   38: aload_3
    //   39: invokeinterface onTaskEnd : (ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   44: aload_2
    //   45: getstatic com/liulishuo/okdownload/core/cause/EndCause.COMPLETED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   48: if_acmpne -> 85
    //   51: aload_0
    //   52: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   55: aload_0
    //   56: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   59: invokevirtual getId : ()I
    //   62: invokeinterface markFileClear : (I)Z
    //   67: pop
    //   68: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   71: invokevirtual processFileStrategy : ()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    //   74: aload_1
    //   75: invokevirtual getOutputStream : ()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    //   78: aload_0
    //   79: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   82: invokevirtual completeProcessStream : (Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;Lcom/liulishuo/okdownload/DownloadTask;)V
    //   85: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   88: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   91: invokevirtual dispatch : ()Lcom/liulishuo/okdownload/DownloadListener;
    //   94: aload_0
    //   95: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   98: aload_2
    //   99: aload_3
    //   100: invokeinterface taskEnd : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   105: return
    //   106: astore_1
    //   107: aload_0
    //   108: monitorexit
    //   109: aload_1
    //   110: athrow
    //   111: new java/lang/IllegalAccessError
    //   114: dup
    //   115: ldc 'can't recognize cancelled on here'
    //   117: invokespecial <init> : (Ljava/lang/String;)V
    //   120: athrow
    // Exception table:
    //   from	to	target	type
    //   9	18	106	finally
    //   19	26	106	finally
    //   107	109	106	finally
  }
  
  private void inspectTaskStart() {
    this.store.onTaskStart(this.task.getId());
    OkDownload.with().callbackDispatcher().dispatch().taskStart(this.task);
  }
  
  void assembleBlockAndCallbackFromBeginning(BreakpointInfo paramBreakpointInfo, BreakpointRemoteCheck paramBreakpointRemoteCheck, ResumeFailedCause paramResumeFailedCause) {
    Util.assembleBlock(this.task, paramBreakpointInfo, paramBreakpointRemoteCheck.getInstanceLength(), paramBreakpointRemoteCheck.isAcceptRange());
    OkDownload.with().callbackDispatcher().dispatch().downloadFromBeginning(this.task, paramBreakpointInfo, paramResumeFailedCause);
  }
  
  public boolean cancel() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield canceled : Z
    //   6: istore #5
    //   8: iconst_0
    //   9: istore_1
    //   10: iload #5
    //   12: ifeq -> 19
    //   15: aload_0
    //   16: monitorexit
    //   17: iconst_0
    //   18: ireturn
    //   19: aload_0
    //   20: getfield finishing : Z
    //   23: ifeq -> 30
    //   26: aload_0
    //   27: monitorexit
    //   28: iconst_0
    //   29: ireturn
    //   30: aload_0
    //   31: iconst_1
    //   32: putfield canceled : Z
    //   35: aload_0
    //   36: monitorexit
    //   37: invokestatic uptimeMillis : ()J
    //   40: lstore_3
    //   41: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   44: invokevirtual downloadDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    //   47: aload_0
    //   48: invokevirtual flyingCanceled : (Lcom/liulishuo/okdownload/core/download/DownloadCall;)V
    //   51: aload_0
    //   52: getfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   55: astore #6
    //   57: aload #6
    //   59: ifnull -> 67
    //   62: aload #6
    //   64: invokevirtual setUserCanceled : ()V
    //   67: aload_0
    //   68: getfield blockChainList : Ljava/util/ArrayList;
    //   71: invokevirtual toArray : ()[Ljava/lang/Object;
    //   74: astore #8
    //   76: aload #8
    //   78: ifnull -> 127
    //   81: aload #8
    //   83: arraylength
    //   84: ifne -> 90
    //   87: goto -> 127
    //   90: aload #8
    //   92: arraylength
    //   93: istore_2
    //   94: iload_1
    //   95: iload_2
    //   96: if_icmpge -> 168
    //   99: aload #8
    //   101: iload_1
    //   102: aaload
    //   103: astore #7
    //   105: aload #7
    //   107: instanceof com/liulishuo/okdownload/core/download/DownloadChain
    //   110: ifeq -> 121
    //   113: aload #7
    //   115: checkcast com/liulishuo/okdownload/core/download/DownloadChain
    //   118: invokevirtual cancel : ()V
    //   121: iinc #1, 1
    //   124: goto -> 94
    //   127: aload_0
    //   128: getfield currentThread : Ljava/lang/Thread;
    //   131: ifnull -> 168
    //   134: ldc 'DownloadCall'
    //   136: new java/lang/StringBuilder
    //   139: dup
    //   140: ldc 'interrupt thread with cancel operation because of chains are not running '
    //   142: invokespecial <init> : (Ljava/lang/String;)V
    //   145: aload_0
    //   146: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   149: invokevirtual getId : ()I
    //   152: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   155: invokevirtual toString : ()Ljava/lang/String;
    //   158: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   161: aload_0
    //   162: getfield currentThread : Ljava/lang/Thread;
    //   165: invokevirtual interrupt : ()V
    //   168: aload #6
    //   170: ifnull -> 181
    //   173: aload #6
    //   175: invokevirtual getOutputStream : ()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    //   178: invokevirtual cancelAsync : ()V
    //   181: ldc 'DownloadCall'
    //   183: new java/lang/StringBuilder
    //   186: dup
    //   187: ldc 'cancel task '
    //   189: invokespecial <init> : (Ljava/lang/String;)V
    //   192: aload_0
    //   193: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   196: invokevirtual getId : ()I
    //   199: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   202: ldc ' consume: '
    //   204: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   207: invokestatic uptimeMillis : ()J
    //   210: lload_3
    //   211: lsub
    //   212: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   215: ldc_w 'ms'
    //   218: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   221: invokevirtual toString : ()Ljava/lang/String;
    //   224: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   227: iconst_1
    //   228: ireturn
    //   229: astore #6
    //   231: aload_0
    //   232: monitorexit
    //   233: aload #6
    //   235: athrow
    // Exception table:
    //   from	to	target	type
    //   2	8	229	finally
    //   15	17	229	finally
    //   19	28	229	finally
    //   30	37	229	finally
    //   231	233	229	finally
  }
  
  public int compareTo(DownloadCall paramDownloadCall) {
    return paramDownloadCall.getPriority() - getPriority();
  }
  
  DownloadCache createCache(BreakpointInfo paramBreakpointInfo) {
    return new DownloadCache(OkDownload.with().processFileStrategy().createProcessStream(this.task, paramBreakpointInfo, this.store));
  }
  
  BreakpointLocalCheck createLocalCheck(BreakpointInfo paramBreakpointInfo, long paramLong) {
    return new BreakpointLocalCheck(this.task, paramBreakpointInfo, paramLong);
  }
  
  BreakpointRemoteCheck createRemoteCheck(BreakpointInfo paramBreakpointInfo) {
    return new BreakpointRemoteCheck(this.task, paramBreakpointInfo);
  }
  
  public boolean equalsTask(DownloadTask paramDownloadTask) {
    return this.task.equals(paramDownloadTask);
  }
  
  public void execute() throws InterruptedException {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic currentThread : ()Ljava/lang/Thread;
    //   4: putfield currentThread : Ljava/lang/Thread;
    //   7: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   10: astore #8
    //   12: aload #8
    //   14: invokevirtual processFileStrategy : ()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    //   17: astore #7
    //   19: aload_0
    //   20: invokespecial inspectTaskStart : ()V
    //   23: iconst_0
    //   24: istore_2
    //   25: aload_0
    //   26: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   29: invokevirtual getUrl : ()Ljava/lang/String;
    //   32: invokevirtual length : ()I
    //   35: ifgt -> 82
    //   38: aload_0
    //   39: new com/liulishuo/okdownload/core/download/DownloadCache$PreError
    //   42: dup
    //   43: new java/io/IOException
    //   46: dup
    //   47: new java/lang/StringBuilder
    //   50: dup
    //   51: ldc_w 'unexpected url: '
    //   54: invokespecial <init> : (Ljava/lang/String;)V
    //   57: aload_0
    //   58: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   61: invokevirtual getUrl : ()Ljava/lang/String;
    //   64: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   67: invokevirtual toString : ()Ljava/lang/String;
    //   70: invokespecial <init> : (Ljava/lang/String;)V
    //   73: invokespecial <init> : (Ljava/io/IOException;)V
    //   76: putfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   79: goto -> 537
    //   82: aload_0
    //   83: getfield canceled : Z
    //   86: ifeq -> 92
    //   89: goto -> 537
    //   92: aload_0
    //   93: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   96: aload_0
    //   97: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   100: invokevirtual getId : ()I
    //   103: invokeinterface get : (I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   108: astore #6
    //   110: aload #6
    //   112: astore #5
    //   114: aload #6
    //   116: ifnonnull -> 134
    //   119: aload_0
    //   120: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   123: aload_0
    //   124: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   127: invokeinterface createAndInsert : (Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   132: astore #5
    //   134: aload_0
    //   135: aload #5
    //   137: invokevirtual setInfoToTask : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    //   140: aload_0
    //   141: getfield canceled : Z
    //   144: ifeq -> 150
    //   147: goto -> 537
    //   150: aload_0
    //   151: aload #5
    //   153: invokevirtual createCache : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   156: astore #6
    //   158: aload_0
    //   159: aload #6
    //   161: putfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   164: aload_0
    //   165: aload #5
    //   167: invokevirtual createRemoteCheck : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;
    //   170: astore #9
    //   172: aload #9
    //   174: invokevirtual check : ()V
    //   177: aload #6
    //   179: aload_0
    //   180: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   183: invokevirtual getRedirectLocation : ()Ljava/lang/String;
    //   186: invokevirtual setRedirectLocation : (Ljava/lang/String;)V
    //   189: aload #7
    //   191: invokevirtual getFileLock : ()Lcom/liulishuo/okdownload/core/file/FileLock;
    //   194: aload_0
    //   195: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   198: invokevirtual getFile : ()Ljava/io/File;
    //   201: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   204: invokevirtual waitForRelease : (Ljava/lang/String;)V
    //   207: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   210: invokevirtual downloadStrategy : ()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    //   213: aload_0
    //   214: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   217: aload #5
    //   219: aload #9
    //   221: invokevirtual getInstanceLength : ()J
    //   224: invokevirtual inspectAnotherSameInfo : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Z
    //   227: pop
    //   228: aload #9
    //   230: invokevirtual isResumable : ()Z
    //   233: istore #4
    //   235: iload #4
    //   237: ifeq -> 360
    //   240: aload_0
    //   241: aload #5
    //   243: aload #9
    //   245: invokevirtual getInstanceLength : ()J
    //   248: invokevirtual createLocalCheck : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;
    //   251: astore #10
    //   253: aload #10
    //   255: invokevirtual check : ()V
    //   258: aload #10
    //   260: invokevirtual isDirty : ()Z
    //   263: ifeq -> 338
    //   266: new java/lang/StringBuilder
    //   269: astore #11
    //   271: aload #11
    //   273: invokespecial <init> : ()V
    //   276: ldc 'DownloadCall'
    //   278: aload #11
    //   280: ldc_w 'breakpoint invalid: download from beginning because of local check is dirty '
    //   283: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   286: aload_0
    //   287: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   290: invokevirtual getId : ()I
    //   293: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   296: ldc_w ' '
    //   299: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   302: aload #10
    //   304: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   307: invokevirtual toString : ()Ljava/lang/String;
    //   310: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   313: aload #7
    //   315: aload_0
    //   316: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   319: invokevirtual discardProcess : (Lcom/liulishuo/okdownload/DownloadTask;)V
    //   322: aload_0
    //   323: aload #5
    //   325: aload #9
    //   327: aload #10
    //   329: invokevirtual getCauseOrThrow : ()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    //   332: invokevirtual assembleBlockAndCallbackFromBeginning : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    //   335: goto -> 429
    //   338: aload #8
    //   340: invokevirtual callbackDispatcher : ()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    //   343: invokevirtual dispatch : ()Lcom/liulishuo/okdownload/DownloadListener;
    //   346: aload_0
    //   347: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   350: aload #5
    //   352: invokeinterface downloadFromBreakpoint : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    //   357: goto -> 429
    //   360: new java/lang/StringBuilder
    //   363: astore #10
    //   365: aload #10
    //   367: invokespecial <init> : ()V
    //   370: ldc 'DownloadCall'
    //   372: aload #10
    //   374: ldc_w 'breakpoint invalid: download from beginning because of remote check not resumable '
    //   377: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   380: aload_0
    //   381: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   384: invokevirtual getId : ()I
    //   387: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   390: ldc_w ' '
    //   393: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   396: aload #9
    //   398: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   401: invokevirtual toString : ()Ljava/lang/String;
    //   404: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   407: aload #7
    //   409: aload_0
    //   410: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   413: invokevirtual discardProcess : (Lcom/liulishuo/okdownload/DownloadTask;)V
    //   416: aload_0
    //   417: aload #5
    //   419: aload #9
    //   421: aload #9
    //   423: invokevirtual getCauseOrThrow : ()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    //   426: invokevirtual assembleBlockAndCallbackFromBeginning : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    //   429: aload_0
    //   430: aload #6
    //   432: aload #5
    //   434: invokevirtual start : (Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    //   437: aload_0
    //   438: getfield canceled : Z
    //   441: ifeq -> 447
    //   444: goto -> 537
    //   447: iload_2
    //   448: istore_1
    //   449: aload #6
    //   451: invokevirtual isPreconditionFailed : ()Z
    //   454: ifeq -> 487
    //   457: iload_2
    //   458: iconst_1
    //   459: iadd
    //   460: istore_1
    //   461: iload_2
    //   462: iconst_1
    //   463: if_icmpge -> 487
    //   466: aload_0
    //   467: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   470: aload_0
    //   471: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   474: invokevirtual getId : ()I
    //   477: invokeinterface remove : (I)V
    //   482: iconst_1
    //   483: istore_3
    //   484: goto -> 489
    //   487: iconst_0
    //   488: istore_3
    //   489: iload_1
    //   490: istore_2
    //   491: iload_3
    //   492: ifne -> 25
    //   495: goto -> 537
    //   498: astore #5
    //   500: aload #6
    //   502: aload #5
    //   504: invokevirtual setUnknownError : (Ljava/io/IOException;)V
    //   507: goto -> 537
    //   510: astore #5
    //   512: aload #6
    //   514: aload #5
    //   516: invokevirtual catchException : (Ljava/io/IOException;)V
    //   519: goto -> 537
    //   522: astore #5
    //   524: aload_0
    //   525: new com/liulishuo/okdownload/core/download/DownloadCache$PreError
    //   528: dup
    //   529: aload #5
    //   531: invokespecial <init> : (Ljava/io/IOException;)V
    //   534: putfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   537: aload_0
    //   538: iconst_1
    //   539: putfield finishing : Z
    //   542: aload_0
    //   543: getfield blockChainList : Ljava/util/ArrayList;
    //   546: invokevirtual clear : ()V
    //   549: aload_0
    //   550: getfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   553: astore #7
    //   555: aload_0
    //   556: getfield canceled : Z
    //   559: ifne -> 673
    //   562: aload #7
    //   564: ifnonnull -> 570
    //   567: goto -> 673
    //   570: aload #7
    //   572: invokevirtual isServerCanceled : ()Z
    //   575: ifne -> 651
    //   578: aload #7
    //   580: invokevirtual isUnknownError : ()Z
    //   583: ifne -> 651
    //   586: aload #7
    //   588: invokevirtual isPreconditionFailed : ()Z
    //   591: ifeq -> 597
    //   594: goto -> 651
    //   597: aload #7
    //   599: invokevirtual isFileBusyAfterRun : ()Z
    //   602: istore #4
    //   604: aconst_null
    //   605: astore #6
    //   607: iload #4
    //   609: ifeq -> 620
    //   612: getstatic com/liulishuo/okdownload/core/cause/EndCause.FILE_BUSY : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   615: astore #5
    //   617: goto -> 663
    //   620: aload #7
    //   622: invokevirtual isPreAllocateFailed : ()Z
    //   625: ifeq -> 643
    //   628: getstatic com/liulishuo/okdownload/core/cause/EndCause.PRE_ALLOCATE_FAILED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   631: astore #5
    //   633: aload #7
    //   635: invokevirtual getRealCause : ()Ljava/io/IOException;
    //   638: astore #6
    //   640: goto -> 663
    //   643: getstatic com/liulishuo/okdownload/core/cause/EndCause.COMPLETED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   646: astore #5
    //   648: goto -> 663
    //   651: getstatic com/liulishuo/okdownload/core/cause/EndCause.ERROR : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   654: astore #5
    //   656: aload #7
    //   658: invokevirtual getRealCause : ()Ljava/io/IOException;
    //   661: astore #6
    //   663: aload_0
    //   664: aload #7
    //   666: aload #5
    //   668: aload #6
    //   670: invokespecial inspectTaskEnd : (Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   673: return
    // Exception table:
    //   from	to	target	type
    //   92	110	522	java/io/IOException
    //   119	134	522	java/io/IOException
    //   134	140	522	java/io/IOException
    //   172	177	510	java/io/IOException
    //   228	235	498	java/io/IOException
    //   240	335	498	java/io/IOException
    //   338	357	498	java/io/IOException
    //   360	429	498	java/io/IOException
  }
  
  protected void finished() {
    OkDownload.with().downloadDispatcher().finish(this);
    Util.d("DownloadCall", "call is finished " + this.task.getId());
  }
  
  public File getFile() {
    return this.task.getFile();
  }
  
  int getPriority() {
    return this.task.getPriority();
  }
  
  protected void interrupted(InterruptedException paramInterruptedException) {}
  
  public boolean isCanceled() {
    return this.canceled;
  }
  
  public boolean isFinishing() {
    return this.finishing;
  }
  
  void setInfoToTask(BreakpointInfo paramBreakpointInfo) {
    DownloadTask.TaskHideWrapper.setBreakpointInfo(this.task, paramBreakpointInfo);
  }
  
  void start(DownloadCache paramDownloadCache, BreakpointInfo paramBreakpointInfo) throws InterruptedException {
    int i = paramBreakpointInfo.getBlockCount();
    ArrayList<DownloadChain> arrayList1 = new ArrayList(paramBreakpointInfo.getBlockCount());
    ArrayList<Integer> arrayList = new ArrayList();
    for (byte b = 0; b < i; b++) {
      BlockInfo blockInfo = paramBreakpointInfo.getBlock(b);
      if (!Util.isCorrectFull(blockInfo.getCurrentOffset(), blockInfo.getContentLength())) {
        Util.resetBlockIfDirty(blockInfo);
        DownloadChain downloadChain = DownloadChain.createChain(b, this.task, paramBreakpointInfo, paramDownloadCache, this.store);
        arrayList1.add(downloadChain);
        arrayList.add(Integer.valueOf(downloadChain.getBlockIndex()));
      } 
    } 
    if (this.canceled)
      return; 
    paramDownloadCache.getOutputStream().setRequireStreamBlocks(arrayList);
    startBlocks(arrayList1);
  }
  
  void startBlocks(List<DownloadChain> paramList) throws InterruptedException {
    ArrayList<Future<?>> arrayList = new ArrayList(paramList.size());
    try {
      Iterator<DownloadChain> iterator = paramList.iterator();
      while (iterator.hasNext())
        arrayList.add(submitChain(iterator.next())); 
      this.blockChainList.addAll(paramList);
      iterator = (Iterator)arrayList.iterator();
      while (true) {
        if (iterator.hasNext()) {
          Future future = (Future)iterator.next();
          boolean bool = future.isDone();
          if (!bool)
            try {
              future.get();
            } catch (CancellationException|java.util.concurrent.ExecutionException cancellationException) {} 
          continue;
        } 
        return;
      } 
    } finally {
      Exception exception = null;
    } 
  }
  
  Future<?> submitChain(DownloadChain paramDownloadChain) {
    return EXECUTOR.submit(paramDownloadChain);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\DownloadCall.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */