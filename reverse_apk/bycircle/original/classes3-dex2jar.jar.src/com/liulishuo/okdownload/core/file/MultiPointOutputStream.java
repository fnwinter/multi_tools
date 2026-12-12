package com.liulishuo.okdownload.core.file;

import android.os.StatFs;
import android.os.SystemClock;
import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.exception.PreAllocateException;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.locks.LockSupport;

public class MultiPointOutputStream {
  private static final ExecutorService FILE_IO_EXECUTOR = new ThreadPoolExecutor(0, 2147483647, 60L, TimeUnit.SECONDS, new SynchronousQueue<>(), Util.threadFactory("OkDownload file io", false));
  
  private static final String TAG = "MultiPointOutputStream";
  
  final AtomicLong allNoSyncLength = new AtomicLong();
  
  boolean canceled = false;
  
  final StreamsState doneState = new StreamsState();
  
  private volatile boolean firstOutputStream = true;
  
  private final int flushBufferSize;
  
  private final BreakpointInfo info;
  
  private final boolean isPreAllocateLength;
  
  final AtomicLong lastSyncTimestamp = new AtomicLong();
  
  ArrayList<Integer> noMoreStreamList;
  
  final SparseArray<AtomicLong> noSyncLengthMap = new SparseArray();
  
  final SparseArray<DownloadOutputStream> outputStreamMap = new SparseArray();
  
  final SparseArray<Thread> parkedRunBlockThreadMap = new SparseArray();
  
  private String path;
  
  List<Integer> requireStreamBlocks;
  
  volatile Thread runSyncThread;
  
  StreamsState state = new StreamsState();
  
  private final DownloadStore store;
  
  private final boolean supportSeek;
  
  private final int syncBufferIntervalMills;
  
  private final int syncBufferSize;
  
  IOException syncException;
  
  volatile Future syncFuture;
  
  private final Runnable syncRunnable;
  
  private final DownloadTask task;
  
  public MultiPointOutputStream(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, DownloadStore paramDownloadStore) {
    this(paramDownloadTask, paramBreakpointInfo, paramDownloadStore, null);
  }
  
  MultiPointOutputStream(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, DownloadStore paramDownloadStore, Runnable paramRunnable) {
    this.task = paramDownloadTask;
    this.flushBufferSize = paramDownloadTask.getFlushBufferSize();
    this.syncBufferSize = paramDownloadTask.getSyncBufferSize();
    this.syncBufferIntervalMills = paramDownloadTask.getSyncBufferIntervalMills();
    this.info = paramBreakpointInfo;
    this.store = paramDownloadStore;
    this.supportSeek = OkDownload.with().outputStreamFactory().supportSeek();
    this.isPreAllocateLength = OkDownload.with().processFileStrategy().isPreAllocateLength(paramDownloadTask);
    this.noMoreStreamList = new ArrayList<>();
    if (paramRunnable == null) {
      this.syncRunnable = new Runnable() {
          final MultiPointOutputStream this$0;
          
          public void run() {
            MultiPointOutputStream.this.runSyncDelayException();
          }
        };
    } else {
      this.syncRunnable = paramRunnable;
    } 
    File file = paramDownloadTask.getFile();
    if (file != null)
      this.path = file.getAbsolutePath(); 
  }
  
  private void inspectValidPath() {
    if (this.path == null && this.task.getFile() != null)
      this.path = this.task.getFile().getAbsolutePath(); 
  }
  
  public void cancel() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield requireStreamBlocks : Ljava/util/List;
    //   6: astore #4
    //   8: aload #4
    //   10: ifnonnull -> 16
    //   13: aload_0
    //   14: monitorexit
    //   15: return
    //   16: aload_0
    //   17: getfield canceled : Z
    //   20: istore_1
    //   21: iload_1
    //   22: ifeq -> 28
    //   25: aload_0
    //   26: monitorexit
    //   27: return
    //   28: aload_0
    //   29: iconst_1
    //   30: putfield canceled : Z
    //   33: aload_0
    //   34: getfield noMoreStreamList : Ljava/util/ArrayList;
    //   37: aload #4
    //   39: invokevirtual addAll : (Ljava/util/Collection;)Z
    //   42: pop
    //   43: aload_0
    //   44: getfield allNoSyncLength : Ljava/util/concurrent/atomic/AtomicLong;
    //   47: invokevirtual get : ()J
    //   50: lstore_2
    //   51: lload_2
    //   52: lconst_0
    //   53: lcmp
    //   54: ifgt -> 186
    //   57: aload_0
    //   58: getfield requireStreamBlocks : Ljava/util/List;
    //   61: invokeinterface iterator : ()Ljava/util/Iterator;
    //   66: astore #6
    //   68: aload #6
    //   70: invokeinterface hasNext : ()Z
    //   75: ifeq -> 163
    //   78: aload #6
    //   80: invokeinterface next : ()Ljava/lang/Object;
    //   85: checkcast java/lang/Integer
    //   88: astore #5
    //   90: aload_0
    //   91: aload #5
    //   93: invokevirtual intValue : ()I
    //   96: invokevirtual close : (I)V
    //   99: goto -> 68
    //   102: astore #4
    //   104: new java/lang/StringBuilder
    //   107: astore #7
    //   109: aload #7
    //   111: invokespecial <init> : ()V
    //   114: ldc 'MultiPointOutputStream'
    //   116: aload #7
    //   118: ldc 'OutputStream close failed task['
    //   120: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   123: aload_0
    //   124: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   127: invokevirtual getId : ()I
    //   130: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   133: ldc '] block['
    //   135: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   138: aload #5
    //   140: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   143: ldc_w ']'
    //   146: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   149: aload #4
    //   151: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   154: invokevirtual toString : ()Ljava/lang/String;
    //   157: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   160: goto -> 68
    //   163: aload_0
    //   164: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   167: aload_0
    //   168: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   171: invokevirtual getId : ()I
    //   174: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   177: aconst_null
    //   178: invokeinterface onTaskEnd : (ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   183: aload_0
    //   184: monitorexit
    //   185: return
    //   186: aload_0
    //   187: getfield syncFuture : Ljava/util/concurrent/Future;
    //   190: ifnull -> 271
    //   193: aload_0
    //   194: getfield syncFuture : Ljava/util/concurrent/Future;
    //   197: invokeinterface isDone : ()Z
    //   202: ifne -> 271
    //   205: aload_0
    //   206: invokespecial inspectValidPath : ()V
    //   209: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   212: invokevirtual processFileStrategy : ()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    //   215: invokevirtual getFileLock : ()Lcom/liulishuo/okdownload/core/file/FileLock;
    //   218: aload_0
    //   219: getfield path : Ljava/lang/String;
    //   222: invokevirtual increaseLock : (Ljava/lang/String;)V
    //   225: aload_0
    //   226: iconst_1
    //   227: iconst_m1
    //   228: invokevirtual ensureSync : (ZI)V
    //   231: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   234: invokevirtual processFileStrategy : ()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    //   237: invokevirtual getFileLock : ()Lcom/liulishuo/okdownload/core/file/FileLock;
    //   240: aload_0
    //   241: getfield path : Ljava/lang/String;
    //   244: invokevirtual decreaseLock : (Ljava/lang/String;)V
    //   247: goto -> 271
    //   250: astore #4
    //   252: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   255: invokevirtual processFileStrategy : ()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    //   258: invokevirtual getFileLock : ()Lcom/liulishuo/okdownload/core/file/FileLock;
    //   261: aload_0
    //   262: getfield path : Ljava/lang/String;
    //   265: invokevirtual decreaseLock : (Ljava/lang/String;)V
    //   268: aload #4
    //   270: athrow
    //   271: aload_0
    //   272: getfield requireStreamBlocks : Ljava/util/List;
    //   275: invokeinterface iterator : ()Ljava/util/Iterator;
    //   280: astore #6
    //   282: aload #6
    //   284: invokeinterface hasNext : ()Z
    //   289: ifeq -> 377
    //   292: aload #6
    //   294: invokeinterface next : ()Ljava/lang/Object;
    //   299: checkcast java/lang/Integer
    //   302: astore #4
    //   304: aload_0
    //   305: aload #4
    //   307: invokevirtual intValue : ()I
    //   310: invokevirtual close : (I)V
    //   313: goto -> 282
    //   316: astore #5
    //   318: new java/lang/StringBuilder
    //   321: astore #7
    //   323: aload #7
    //   325: invokespecial <init> : ()V
    //   328: ldc 'MultiPointOutputStream'
    //   330: aload #7
    //   332: ldc 'OutputStream close failed task['
    //   334: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   337: aload_0
    //   338: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   341: invokevirtual getId : ()I
    //   344: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   347: ldc '] block['
    //   349: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   352: aload #4
    //   354: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   357: ldc_w ']'
    //   360: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   363: aload #5
    //   365: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   368: invokevirtual toString : ()Ljava/lang/String;
    //   371: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   374: goto -> 282
    //   377: aload_0
    //   378: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   381: aload_0
    //   382: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   385: invokevirtual getId : ()I
    //   388: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   391: aconst_null
    //   392: invokeinterface onTaskEnd : (ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   397: aload_0
    //   398: monitorexit
    //   399: return
    //   400: astore #6
    //   402: aload_0
    //   403: getfield requireStreamBlocks : Ljava/util/List;
    //   406: invokeinterface iterator : ()Ljava/util/Iterator;
    //   411: astore #4
    //   413: aload #4
    //   415: invokeinterface hasNext : ()Z
    //   420: ifeq -> 508
    //   423: aload #4
    //   425: invokeinterface next : ()Ljava/lang/Object;
    //   430: checkcast java/lang/Integer
    //   433: astore #8
    //   435: aload_0
    //   436: aload #8
    //   438: invokevirtual intValue : ()I
    //   441: invokevirtual close : (I)V
    //   444: goto -> 413
    //   447: astore #7
    //   449: new java/lang/StringBuilder
    //   452: astore #5
    //   454: aload #5
    //   456: invokespecial <init> : ()V
    //   459: ldc 'MultiPointOutputStream'
    //   461: aload #5
    //   463: ldc 'OutputStream close failed task['
    //   465: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   468: aload_0
    //   469: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   472: invokevirtual getId : ()I
    //   475: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   478: ldc '] block['
    //   480: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   483: aload #8
    //   485: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   488: ldc_w ']'
    //   491: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   494: aload #7
    //   496: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   499: invokevirtual toString : ()Ljava/lang/String;
    //   502: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   505: goto -> 413
    //   508: aload_0
    //   509: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   512: aload_0
    //   513: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   516: invokevirtual getId : ()I
    //   519: getstatic com/liulishuo/okdownload/core/cause/EndCause.CANCELED : Lcom/liulishuo/okdownload/core/cause/EndCause;
    //   522: aconst_null
    //   523: invokeinterface onTaskEnd : (ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    //   528: aload #6
    //   530: athrow
    //   531: astore #4
    //   533: aload_0
    //   534: monitorexit
    //   535: aload #4
    //   537: athrow
    // Exception table:
    //   from	to	target	type
    //   2	8	531	finally
    //   16	21	531	finally
    //   28	43	531	finally
    //   43	51	400	finally
    //   57	68	531	finally
    //   68	90	531	finally
    //   90	99	102	java/io/IOException
    //   90	99	531	finally
    //   104	160	531	finally
    //   163	183	531	finally
    //   186	225	400	finally
    //   225	231	250	finally
    //   231	247	400	finally
    //   252	271	400	finally
    //   271	282	531	finally
    //   282	304	531	finally
    //   304	313	316	java/io/IOException
    //   304	313	531	finally
    //   318	374	531	finally
    //   377	397	531	finally
    //   402	413	531	finally
    //   413	435	531	finally
    //   435	444	447	java/io/IOException
    //   435	444	531	finally
    //   449	505	531	finally
    //   508	531	531	finally
    //   533	535	531	finally
  }
  
  public void cancelAsync() {
    FILE_IO_EXECUTOR.execute(new Runnable() {
          final MultiPointOutputStream this$0;
          
          public void run() {
            MultiPointOutputStream.this.cancel();
          }
        });
  }
  
  public void catchBlockConnectException(int paramInt) {
    this.noMoreStreamList.add(Integer.valueOf(paramInt));
  }
  
  void close(int paramInt) throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield outputStreamMap : Landroid/util/SparseArray;
    //   6: iload_1
    //   7: invokevirtual get : (I)Ljava/lang/Object;
    //   10: checkcast com/liulishuo/okdownload/core/file/DownloadOutputStream
    //   13: astore_2
    //   14: aload_2
    //   15: ifnull -> 77
    //   18: aload_2
    //   19: invokeinterface close : ()V
    //   24: aload_0
    //   25: getfield outputStreamMap : Landroid/util/SparseArray;
    //   28: iload_1
    //   29: invokevirtual remove : (I)V
    //   32: new java/lang/StringBuilder
    //   35: astore_2
    //   36: aload_2
    //   37: ldc_w 'OutputStream close task['
    //   40: invokespecial <init> : (Ljava/lang/String;)V
    //   43: ldc 'MultiPointOutputStream'
    //   45: aload_2
    //   46: aload_0
    //   47: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   50: invokevirtual getId : ()I
    //   53: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   56: ldc '] block['
    //   58: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   61: iload_1
    //   62: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   65: ldc_w ']'
    //   68: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   71: invokevirtual toString : ()Ljava/lang/String;
    //   74: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   77: aload_0
    //   78: monitorexit
    //   79: return
    //   80: astore_2
    //   81: aload_0
    //   82: monitorexit
    //   83: aload_2
    //   84: athrow
    // Exception table:
    //   from	to	target	type
    //   2	14	80	finally
    //   18	77	80	finally
    //   81	83	80	finally
  }
  
  public void done(int paramInt) throws IOException {
    this.noMoreStreamList.add(Integer.valueOf(paramInt));
    try {
      StringBuilder stringBuilder;
      IOException iOException = this.syncException;
      if (iOException == null) {
        if (this.syncFuture != null && !this.syncFuture.isDone()) {
          AtomicLong atomicLong = (AtomicLong)this.noSyncLengthMap.get(paramInt);
          if (atomicLong != null && atomicLong.get() > 0L) {
            inspectStreamState(this.doneState);
            ensureSync(this.doneState.isNoMoreStream, paramInt);
          } 
        } else {
          Future future = this.syncFuture;
          if (future == null) {
            stringBuilder = new StringBuilder();
            this("OutputStream done but no need to ensure sync, because the sync job not run yet. task[");
            Util.d("MultiPointOutputStream", stringBuilder.append(this.task.getId()).append("] block[").append(paramInt).append("]").toString());
          } else {
            stringBuilder = new StringBuilder();
            this("OutputStream done but no need to ensure sync, because the syncFuture.isDone[");
            Util.d("MultiPointOutputStream", stringBuilder.append(this.syncFuture.isDone()).append("] task[").append(this.task.getId()).append("] block[").append(paramInt).append("]").toString());
          } 
        } 
        return;
      } 
      throw stringBuilder;
    } finally {
      close(paramInt);
    } 
  }
  
  void ensureSync(boolean paramBoolean, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield syncFuture : Ljava/util/concurrent/Future;
    //   4: ifnull -> 110
    //   7: aload_0
    //   8: getfield syncFuture : Ljava/util/concurrent/Future;
    //   11: invokeinterface isDone : ()Z
    //   16: ifeq -> 22
    //   19: goto -> 110
    //   22: iload_1
    //   23: ifne -> 37
    //   26: aload_0
    //   27: getfield parkedRunBlockThreadMap : Landroid/util/SparseArray;
    //   30: iload_2
    //   31: invokestatic currentThread : ()Ljava/lang/Thread;
    //   34: invokevirtual put : (ILjava/lang/Object;)V
    //   37: aload_0
    //   38: getfield runSyncThread : Ljava/lang/Thread;
    //   41: ifnull -> 55
    //   44: aload_0
    //   45: aload_0
    //   46: getfield runSyncThread : Ljava/lang/Thread;
    //   49: invokevirtual unparkThread : (Ljava/lang/Thread;)V
    //   52: goto -> 70
    //   55: aload_0
    //   56: invokevirtual isRunSyncThreadValid : ()Z
    //   59: ifeq -> 100
    //   62: aload_0
    //   63: aload_0
    //   64: getfield runSyncThread : Ljava/lang/Thread;
    //   67: invokevirtual unparkThread : (Ljava/lang/Thread;)V
    //   70: iload_1
    //   71: ifeq -> 95
    //   74: aload_0
    //   75: aload_0
    //   76: getfield runSyncThread : Ljava/lang/Thread;
    //   79: invokevirtual unparkThread : (Ljava/lang/Thread;)V
    //   82: aload_0
    //   83: getfield syncFuture : Ljava/util/concurrent/Future;
    //   86: invokeinterface get : ()Ljava/lang/Object;
    //   91: pop
    //   92: goto -> 99
    //   95: aload_0
    //   96: invokevirtual parkThread : ()V
    //   99: return
    //   100: aload_0
    //   101: ldc2_w 25
    //   104: invokevirtual parkThread : (J)V
    //   107: goto -> 55
    //   110: return
    //   111: astore_3
    //   112: goto -> 99
    // Exception table:
    //   from	to	target	type
    //   82	92	111	java/lang/InterruptedException
    //   82	92	111	java/util/concurrent/ExecutionException
  }
  
  Future executeSyncRunnableAsync() {
    return FILE_IO_EXECUTOR.submit(this.syncRunnable);
  }
  
  void flushProcess() throws IOException {
    SparseArray<AtomicLong> sparseArray;
    synchronized (this.noSyncLengthMap) {
      int k = this.noSyncLengthMap.size();
      sparseArray = new SparseArray(k);
      int j = 0;
      int i = 0;
      while (true) {
        long l = 0L;
        if (i < k)
          try {
            int m = this.outputStreamMap.keyAt(i);
            l = ((AtomicLong)this.noSyncLengthMap.get(m)).get();
            if (l > 0L) {
              sparseArray.put(m, Long.valueOf(l));
              ((DownloadOutputStream)this.outputStreamMap.get(m)).flushAndSync();
            } 
            i++;
            continue;
          } catch (IOException iOException) {
            Util.w("MultiPointOutputStream", "OutputStream flush and sync data to filesystem failed " + iOException);
            break;
          }  
        k = iOException.size();
        for (i = j; i < k; i++) {
          j = iOException.keyAt(i);
          long l1 = ((Long)iOException.valueAt(i)).longValue();
          this.store.onSyncToFilesystemSuccess(this.info, j, l1);
          l += l1;
          ((AtomicLong)this.noSyncLengthMap.get(j)).addAndGet(-l1);
          Util.d("MultiPointOutputStream", "OutputStream sync success (" + this.task.getId() + ") block(" + j + ")  syncLength(" + l1 + ") currentOffset(" + this.info.getBlock(j).getCurrentOffset() + ")");
        } 
        this.allNoSyncLength.addAndGet(-l);
        this.lastSyncTimestamp.set(SystemClock.uptimeMillis());
        break;
      } 
      return;
    } 
  }
  
  long getNextParkMillisecond() {
    long l1 = now();
    long l2 = this.lastSyncTimestamp.get();
    return this.syncBufferIntervalMills - l1 - l2;
  }
  
  void inspectAndPersist() throws IOException {
    IOException iOException = this.syncException;
    if (iOException == null) {
      if (this.syncFuture == null)
        synchronized (this.syncRunnable) {
          if (this.syncFuture == null)
            this.syncFuture = executeSyncRunnableAsync(); 
        }  
      return;
    } 
    throw iOException;
  }
  
  public void inspectComplete(int paramInt) throws IOException {
    BlockInfo blockInfo = this.info.getBlock(paramInt);
    if (Util.isCorrectFull(blockInfo.getCurrentOffset(), blockInfo.getContentLength()))
      return; 
    throw new IOException("The current offset on block-info isn't update correct, " + blockInfo.getCurrentOffset() + " != " + blockInfo.getContentLength() + " on " + paramInt);
  }
  
  void inspectFreeSpace(StatFs paramStatFs, long paramLong) throws PreAllocateException {
    long l = Util.getFreeSpaceBytes(paramStatFs);
    if (l >= paramLong)
      return; 
    throw new PreAllocateException(paramLong, l);
  }
  
  void inspectStreamState(StreamsState paramStreamsState) {
    paramStreamsState.newNoMoreStreamBlockList.clear();
    int i = (new HashSet((List)this.noMoreStreamList.clone())).size();
    int j = this.requireStreamBlocks.size();
    byte b = 0;
    if (i != j) {
      Util.d("MultiPointOutputStream", "task[" + this.task.getId() + "] current need fetching block count " + this.requireStreamBlocks.size() + " is not equal to no more stream block count " + i);
      paramStreamsState.isNoMoreStream = false;
    } else {
      Util.d("MultiPointOutputStream", "task[" + this.task.getId() + "] current need fetching block count " + this.requireStreamBlocks.size() + " is equal to no more stream block count " + i);
      paramStreamsState.isNoMoreStream = true;
    } 
    SparseArray sparseArray = this.outputStreamMap.clone();
    i = sparseArray.size();
    while (b < i) {
      j = sparseArray.keyAt(b);
      if (this.noMoreStreamList.contains(Integer.valueOf(j)) && !paramStreamsState.noMoreStreamBlockList.contains(Integer.valueOf(j))) {
        paramStreamsState.noMoreStreamBlockList.add(Integer.valueOf(j));
        paramStreamsState.newNoMoreStreamBlockList.add(Integer.valueOf(j));
      } 
      b++;
    } 
  }
  
  boolean isNoNeedFlushForLength() {
    boolean bool;
    if (this.allNoSyncLength.get() < this.syncBufferSize) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isRunSyncThreadValid() {
    boolean bool;
    if (this.runSyncThread != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  long now() {
    return SystemClock.uptimeMillis();
  }
  
  DownloadOutputStream outputStream(int paramInt) throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield outputStreamMap : Landroid/util/SparseArray;
    //   6: iload_1
    //   7: invokevirtual get : (I)Ljava/lang/Object;
    //   10: checkcast com/liulishuo/okdownload/core/file/DownloadOutputStream
    //   13: astore #8
    //   15: aload #8
    //   17: astore #7
    //   19: aload #8
    //   21: ifnonnull -> 474
    //   24: aload_0
    //   25: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   28: invokevirtual getUri : ()Landroid/net/Uri;
    //   31: invokestatic isUriFileScheme : (Landroid/net/Uri;)Z
    //   34: istore #6
    //   36: iload #6
    //   38: ifeq -> 164
    //   41: aload_0
    //   42: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   45: invokevirtual getFile : ()Ljava/io/File;
    //   48: astore #7
    //   50: aload #7
    //   52: ifnull -> 148
    //   55: aload_0
    //   56: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   59: invokevirtual getParentFile : ()Ljava/io/File;
    //   62: astore #8
    //   64: aload #8
    //   66: invokevirtual exists : ()Z
    //   69: ifne -> 99
    //   72: aload #8
    //   74: invokevirtual mkdirs : ()Z
    //   77: ifeq -> 83
    //   80: goto -> 99
    //   83: new java/io/IOException
    //   86: astore #7
    //   88: aload #7
    //   90: ldc_w 'Create parent folder failed!'
    //   93: invokespecial <init> : (Ljava/lang/String;)V
    //   96: aload #7
    //   98: athrow
    //   99: aload #7
    //   101: invokevirtual createNewFile : ()Z
    //   104: ifeq -> 138
    //   107: new java/lang/StringBuilder
    //   110: astore #8
    //   112: aload #8
    //   114: ldc_w 'Create new file: '
    //   117: invokespecial <init> : (Ljava/lang/String;)V
    //   120: ldc 'MultiPointOutputStream'
    //   122: aload #8
    //   124: aload #7
    //   126: invokevirtual getName : ()Ljava/lang/String;
    //   129: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   132: invokevirtual toString : ()Ljava/lang/String;
    //   135: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   138: aload #7
    //   140: invokestatic fromFile : (Ljava/io/File;)Landroid/net/Uri;
    //   143: astore #7
    //   145: goto -> 173
    //   148: new java/io/FileNotFoundException
    //   151: astore #7
    //   153: aload #7
    //   155: ldc_w 'Filename is not ready!'
    //   158: invokespecial <init> : (Ljava/lang/String;)V
    //   161: aload #7
    //   163: athrow
    //   164: aload_0
    //   165: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   168: invokevirtual getUri : ()Landroid/net/Uri;
    //   171: astore #7
    //   173: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   176: invokevirtual outputStreamFactory : ()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    //   179: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   182: invokevirtual context : ()Landroid/content/Context;
    //   185: aload #7
    //   187: aload_0
    //   188: getfield flushBufferSize : I
    //   191: invokeinterface create : (Landroid/content/Context;Landroid/net/Uri;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    //   196: astore #7
    //   198: aload_0
    //   199: getfield supportSeek : Z
    //   202: ifeq -> 284
    //   205: aload_0
    //   206: getfield info : Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   209: iload_1
    //   210: invokevirtual getBlock : (I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    //   213: invokevirtual getRangeLeft : ()J
    //   216: lstore_2
    //   217: lload_2
    //   218: lconst_0
    //   219: lcmp
    //   220: ifle -> 284
    //   223: aload #7
    //   225: lload_2
    //   226: invokeinterface seek : (J)V
    //   231: new java/lang/StringBuilder
    //   234: astore #8
    //   236: aload #8
    //   238: ldc_w 'Create output stream write from ('
    //   241: invokespecial <init> : (Ljava/lang/String;)V
    //   244: ldc 'MultiPointOutputStream'
    //   246: aload #8
    //   248: aload_0
    //   249: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   252: invokevirtual getId : ()I
    //   255: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   258: ldc_w ') block('
    //   261: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   264: iload_1
    //   265: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   268: ldc_w ') '
    //   271: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   274: lload_2
    //   275: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   278: invokevirtual toString : ()Ljava/lang/String;
    //   281: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   284: aload_0
    //   285: getfield firstOutputStream : Z
    //   288: ifeq -> 308
    //   291: aload_0
    //   292: getfield store : Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    //   295: aload_0
    //   296: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   299: invokevirtual getId : ()I
    //   302: invokeinterface markFileDirty : (I)Z
    //   307: pop
    //   308: aload_0
    //   309: getfield info : Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   312: invokevirtual isChunked : ()Z
    //   315: ifne -> 412
    //   318: aload_0
    //   319: getfield firstOutputStream : Z
    //   322: ifeq -> 412
    //   325: aload_0
    //   326: getfield isPreAllocateLength : Z
    //   329: ifeq -> 412
    //   332: aload_0
    //   333: getfield info : Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   336: invokevirtual getTotalLength : ()J
    //   339: lstore_2
    //   340: iload #6
    //   342: ifeq -> 404
    //   345: aload_0
    //   346: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   349: invokevirtual getFile : ()Ljava/io/File;
    //   352: astore #9
    //   354: lload_2
    //   355: aload #9
    //   357: invokevirtual length : ()J
    //   360: lsub
    //   361: lstore #4
    //   363: lload #4
    //   365: lconst_0
    //   366: lcmp
    //   367: ifle -> 412
    //   370: new android/os/StatFs
    //   373: astore #8
    //   375: aload #8
    //   377: aload #9
    //   379: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   382: invokespecial <init> : (Ljava/lang/String;)V
    //   385: aload_0
    //   386: aload #8
    //   388: lload #4
    //   390: invokevirtual inspectFreeSpace : (Landroid/os/StatFs;J)V
    //   393: aload #7
    //   395: lload_2
    //   396: invokeinterface setLength : (J)V
    //   401: goto -> 412
    //   404: aload #7
    //   406: lload_2
    //   407: invokeinterface setLength : (J)V
    //   412: aload_0
    //   413: getfield noSyncLengthMap : Landroid/util/SparseArray;
    //   416: astore #8
    //   418: aload #8
    //   420: monitorenter
    //   421: aload_0
    //   422: getfield outputStreamMap : Landroid/util/SparseArray;
    //   425: iload_1
    //   426: aload #7
    //   428: invokevirtual put : (ILjava/lang/Object;)V
    //   431: aload_0
    //   432: getfield noSyncLengthMap : Landroid/util/SparseArray;
    //   435: astore #9
    //   437: new java/util/concurrent/atomic/AtomicLong
    //   440: astore #10
    //   442: aload #10
    //   444: invokespecial <init> : ()V
    //   447: aload #9
    //   449: iload_1
    //   450: aload #10
    //   452: invokevirtual put : (ILjava/lang/Object;)V
    //   455: aload #8
    //   457: monitorexit
    //   458: aload_0
    //   459: iconst_0
    //   460: putfield firstOutputStream : Z
    //   463: goto -> 474
    //   466: astore #7
    //   468: aload #8
    //   470: monitorexit
    //   471: aload #7
    //   473: athrow
    //   474: aload_0
    //   475: monitorexit
    //   476: aload #7
    //   478: areturn
    //   479: astore #7
    //   481: aload_0
    //   482: monitorexit
    //   483: aload #7
    //   485: athrow
    // Exception table:
    //   from	to	target	type
    //   2	15	479	finally
    //   24	36	479	finally
    //   41	50	479	finally
    //   55	80	479	finally
    //   83	99	479	finally
    //   99	138	479	finally
    //   138	145	479	finally
    //   148	164	479	finally
    //   164	173	479	finally
    //   173	217	479	finally
    //   223	284	479	finally
    //   284	308	479	finally
    //   308	340	479	finally
    //   345	363	479	finally
    //   370	401	479	finally
    //   404	412	479	finally
    //   412	421	479	finally
    //   421	458	466	finally
    //   458	463	479	finally
    //   468	471	466	finally
    //   471	474	479	finally
    //   481	483	479	finally
  }
  
  void parkThread() {
    LockSupport.park();
  }
  
  void parkThread(long paramLong) {
    LockSupport.parkNanos(TimeUnit.MILLISECONDS.toNanos(paramLong));
  }
  
  void runSync() throws IOException {
    Util.d("MultiPointOutputStream", "OutputStream start flush looper task[" + this.task.getId() + "] with syncBufferIntervalMills[" + this.syncBufferIntervalMills + "] syncBufferSize[" + this.syncBufferSize + "]");
    this.runSyncThread = Thread.currentThread();
    long l = this.syncBufferIntervalMills;
    flushProcess();
    while (true) {
      int i;
      parkThread(l);
      inspectStreamState(this.state);
      if (this.state.isStreamsEndOrChanged()) {
        Util.d("MultiPointOutputStream", "runSync state change isNoMoreStream[" + this.state.isNoMoreStream + "] newNoMoreStreamBlockList[" + this.state.newNoMoreStreamBlockList + "]");
        if (this.allNoSyncLength.get() > 0L)
          flushProcess(); 
        for (Integer integer : this.state.newNoMoreStreamBlockList) {
          Thread thread = (Thread)this.parkedRunBlockThreadMap.get(integer.intValue());
          this.parkedRunBlockThreadMap.remove(integer.intValue());
          if (thread != null)
            unparkThread(thread); 
        } 
        if (this.state.isNoMoreStream) {
          int j = this.parkedRunBlockThreadMap.size();
          for (i = 0; i < j; i++) {
            Thread thread = (Thread)this.parkedRunBlockThreadMap.valueAt(i);
            if (thread != null)
              unparkThread(thread); 
          } 
          this.parkedRunBlockThreadMap.clear();
          Util.d("MultiPointOutputStream", "OutputStream stop flush looper task[" + this.task.getId() + "]");
          return;
        } 
        continue;
      } 
      if (isNoNeedFlushForLength()) {
        i = this.syncBufferIntervalMills;
      } else {
        l = getNextParkMillisecond();
        if (l > 0L)
          continue; 
        flushProcess();
        i = this.syncBufferIntervalMills;
      } 
      l = i;
    } 
  }
  
  void runSyncDelayException() {
    try {
      runSync();
    } catch (IOException iOException) {
      this.syncException = iOException;
      Util.w("MultiPointOutputStream", "Sync to breakpoint-store for task[" + this.task.getId() + "] failed with cause: " + iOException);
    } 
  }
  
  public void setRequireStreamBlocks(List<Integer> paramList) {
    this.requireStreamBlocks = paramList;
  }
  
  void unparkThread(Thread paramThread) {
    LockSupport.unpark(paramThread);
  }
  
  public void write(int paramInt1, byte[] paramArrayOfbyte, int paramInt2) throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield canceled : Z
    //   6: istore #6
    //   8: iload #6
    //   10: ifeq -> 16
    //   13: aload_0
    //   14: monitorexit
    //   15: return
    //   16: aload_0
    //   17: iload_1
    //   18: invokevirtual outputStream : (I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    //   21: aload_2
    //   22: iconst_0
    //   23: iload_3
    //   24: invokeinterface write : ([BII)V
    //   29: aload_0
    //   30: getfield allNoSyncLength : Ljava/util/concurrent/atomic/AtomicLong;
    //   33: astore_2
    //   34: iload_3
    //   35: i2l
    //   36: lstore #4
    //   38: aload_2
    //   39: lload #4
    //   41: invokevirtual addAndGet : (J)J
    //   44: pop2
    //   45: aload_0
    //   46: getfield noSyncLengthMap : Landroid/util/SparseArray;
    //   49: iload_1
    //   50: invokevirtual get : (I)Ljava/lang/Object;
    //   53: checkcast java/util/concurrent/atomic/AtomicLong
    //   56: lload #4
    //   58: invokevirtual addAndGet : (J)J
    //   61: pop2
    //   62: aload_0
    //   63: invokevirtual inspectAndPersist : ()V
    //   66: aload_0
    //   67: monitorexit
    //   68: return
    //   69: astore_2
    //   70: aload_0
    //   71: monitorexit
    //   72: aload_2
    //   73: athrow
    // Exception table:
    //   from	to	target	type
    //   2	8	69	finally
    //   16	34	69	finally
    //   38	66	69	finally
    //   70	72	69	finally
  }
  
  static class StreamsState {
    boolean isNoMoreStream;
    
    List<Integer> newNoMoreStreamBlockList = new ArrayList<>();
    
    List<Integer> noMoreStreamBlockList = new ArrayList<>();
    
    boolean isStreamsEndOrChanged() {
      return (this.isNoMoreStream || this.newNoMoreStreamBlockList.size() > 0);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\file\MultiPointOutputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */