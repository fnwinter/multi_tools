package com.liulishuo.okdownload.core.download;

import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.dispatcher.CallbackDispatcher;
import com.liulishuo.okdownload.core.exception.InterruptException;
import com.liulishuo.okdownload.core.file.MultiPointOutputStream;
import com.liulishuo.okdownload.core.interceptor.BreakpointInterceptor;
import com.liulishuo.okdownload.core.interceptor.FetchDataInterceptor;
import com.liulishuo.okdownload.core.interceptor.Interceptor;
import com.liulishuo.okdownload.core.interceptor.RetryInterceptor;
import com.liulishuo.okdownload.core.interceptor.connect.CallServerInterceptor;
import com.liulishuo.okdownload.core.interceptor.connect.HeaderInterceptor;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

public class DownloadChain implements Runnable {
  private static final ExecutorService EXECUTOR = new ThreadPoolExecutor(0, 2147483647, 60L, TimeUnit.SECONDS, new SynchronousQueue<>(), Util.threadFactory("OkDownload Cancel Block", false));
  
  private static final String TAG = "DownloadChain";
  
  private final int blockIndex;
  
  private final DownloadCache cache;
  
  private final CallbackDispatcher callbackDispatcher;
  
  int connectIndex = 0;
  
  final List<Interceptor.Connect> connectInterceptorList = new ArrayList<>();
  
  private volatile DownloadConnection connection;
  
  volatile Thread currentThread;
  
  int fetchIndex = 0;
  
  final List<Interceptor.Fetch> fetchInterceptorList = new ArrayList<>();
  
  final AtomicBoolean finished = new AtomicBoolean(false);
  
  private final BreakpointInfo info;
  
  long noCallbackIncreaseBytes;
  
  private final Runnable releaseConnectionRunnable = new Runnable() {
      final DownloadChain this$0;
      
      public void run() {
        DownloadChain.this.releaseConnection();
      }
    };
  
  private long responseContentLength;
  
  private final DownloadStore store;
  
  private final DownloadTask task;
  
  private DownloadChain(int paramInt, DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, DownloadCache paramDownloadCache, DownloadStore paramDownloadStore) {
    this.blockIndex = paramInt;
    this.task = paramDownloadTask;
    this.cache = paramDownloadCache;
    this.info = paramBreakpointInfo;
    this.store = paramDownloadStore;
    this.callbackDispatcher = OkDownload.with().callbackDispatcher();
  }
  
  static DownloadChain createChain(int paramInt, DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, DownloadCache paramDownloadCache, DownloadStore paramDownloadStore) {
    return new DownloadChain(paramInt, paramDownloadTask, paramBreakpointInfo, paramDownloadCache, paramDownloadStore);
  }
  
  public void cancel() {
    if (!this.finished.get() && this.currentThread != null)
      this.currentThread.interrupt(); 
  }
  
  public void flushNoCallbackIncreaseBytes() {
    if (this.noCallbackIncreaseBytes == 0L)
      return; 
    this.callbackDispatcher.dispatch().fetchProgress(this.task, this.blockIndex, this.noCallbackIncreaseBytes);
    this.noCallbackIncreaseBytes = 0L;
  }
  
  public int getBlockIndex() {
    return this.blockIndex;
  }
  
  public DownloadCache getCache() {
    return this.cache;
  }
  
  public DownloadConnection getConnection() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   6: astore_1
    //   7: aload_0
    //   8: monitorexit
    //   9: aload_1
    //   10: areturn
    //   11: astore_1
    //   12: aload_0
    //   13: monitorexit
    //   14: aload_1
    //   15: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	11	finally
    //   12	14	11	finally
  }
  
  public DownloadConnection getConnectionOrCreate() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   6: invokevirtual isInterrupt : ()Z
    //   9: ifne -> 90
    //   12: aload_0
    //   13: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   16: ifnonnull -> 81
    //   19: aload_0
    //   20: getfield cache : Lcom/liulishuo/okdownload/core/download/DownloadCache;
    //   23: invokevirtual getRedirectLocation : ()Ljava/lang/String;
    //   26: astore_1
    //   27: aload_1
    //   28: ifnull -> 34
    //   31: goto -> 42
    //   34: aload_0
    //   35: getfield info : Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    //   38: invokevirtual getUrl : ()Ljava/lang/String;
    //   41: astore_1
    //   42: new java/lang/StringBuilder
    //   45: astore_2
    //   46: aload_2
    //   47: ldc 'create connection on url: '
    //   49: invokespecial <init> : (Ljava/lang/String;)V
    //   52: ldc 'DownloadChain'
    //   54: aload_2
    //   55: aload_1
    //   56: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   59: invokevirtual toString : ()Ljava/lang/String;
    //   62: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   65: aload_0
    //   66: invokestatic with : ()Lcom/liulishuo/okdownload/OkDownload;
    //   69: invokevirtual connectionFactory : ()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
    //   72: aload_1
    //   73: invokeinterface create : (Ljava/lang/String;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   78: putfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   81: aload_0
    //   82: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   85: astore_1
    //   86: aload_0
    //   87: monitorexit
    //   88: aload_1
    //   89: areturn
    //   90: getstatic com/liulishuo/okdownload/core/exception/InterruptException.SIGNAL : Lcom/liulishuo/okdownload/core/exception/InterruptException;
    //   93: athrow
    //   94: astore_1
    //   95: aload_0
    //   96: monitorexit
    //   97: aload_1
    //   98: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	94	finally
    //   34	42	94	finally
    //   42	81	94	finally
    //   81	86	94	finally
    //   90	94	94	finally
    //   95	97	94	finally
  }
  
  public DownloadStore getDownloadStore() {
    return this.store;
  }
  
  public BreakpointInfo getInfo() {
    return this.info;
  }
  
  public MultiPointOutputStream getOutputStream() {
    return this.cache.getOutputStream();
  }
  
  public long getResponseContentLength() {
    return this.responseContentLength;
  }
  
  public DownloadTask getTask() {
    return this.task;
  }
  
  public void increaseCallbackBytes(long paramLong) {
    this.noCallbackIncreaseBytes += paramLong;
  }
  
  boolean isFinished() {
    return this.finished.get();
  }
  
  public long loopFetch() throws IOException {
    if (this.fetchIndex == this.fetchInterceptorList.size())
      this.fetchIndex--; 
    return processFetch();
  }
  
  public DownloadConnection.Connected processConnect() throws IOException {
    if (!this.cache.isInterrupt()) {
      List<Interceptor.Connect> list = this.connectInterceptorList;
      int i = this.connectIndex;
      this.connectIndex = i + 1;
      return ((Interceptor.Connect)list.get(i)).interceptConnect(this);
    } 
    throw InterruptException.SIGNAL;
  }
  
  public long processFetch() throws IOException {
    if (!this.cache.isInterrupt()) {
      List<Interceptor.Fetch> list = this.fetchInterceptorList;
      int i = this.fetchIndex;
      this.fetchIndex = i + 1;
      return ((Interceptor.Fetch)list.get(i)).interceptFetch(this);
    } 
    throw InterruptException.SIGNAL;
  }
  
  public void releaseConnection() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   6: ifnull -> 80
    //   9: aload_0
    //   10: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   13: invokeinterface release : ()V
    //   18: new java/lang/StringBuilder
    //   21: astore_1
    //   22: aload_1
    //   23: ldc_w 'release connection '
    //   26: invokespecial <init> : (Ljava/lang/String;)V
    //   29: ldc 'DownloadChain'
    //   31: aload_1
    //   32: aload_0
    //   33: getfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   36: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   39: ldc_w ' task['
    //   42: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   45: aload_0
    //   46: getfield task : Lcom/liulishuo/okdownload/DownloadTask;
    //   49: invokevirtual getId : ()I
    //   52: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   55: ldc_w '] block['
    //   58: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   61: aload_0
    //   62: getfield blockIndex : I
    //   65: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   68: ldc_w ']'
    //   71: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   74: invokevirtual toString : ()Ljava/lang/String;
    //   77: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)V
    //   80: aload_0
    //   81: aconst_null
    //   82: putfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   85: aload_0
    //   86: monitorexit
    //   87: return
    //   88: astore_1
    //   89: aload_0
    //   90: monitorexit
    //   91: aload_1
    //   92: athrow
    // Exception table:
    //   from	to	target	type
    //   2	80	88	finally
    //   80	85	88	finally
    //   89	91	88	finally
  }
  
  void releaseConnectionAsync() {
    EXECUTOR.execute(this.releaseConnectionRunnable);
  }
  
  public void resetConnectForRetry() {
    this.connectIndex = 1;
    releaseConnection();
  }
  
  public void run() {
    if (!isFinished()) {
      this.currentThread = Thread.currentThread();
      try {
      
      } catch (IOException iOException) {
      
      } finally {
        this.finished.set(true);
        releaseConnectionAsync();
      } 
      this.finished.set(true);
      releaseConnectionAsync();
      return;
    } 
    throw new IllegalAccessError("The chain has been finished!");
  }
  
  public void setConnection(DownloadConnection paramDownloadConnection) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield connection : Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    //   7: aload_0
    //   8: monitorexit
    //   9: return
    //   10: astore_1
    //   11: aload_0
    //   12: monitorexit
    //   13: aload_1
    //   14: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	10	finally
    //   11	13	10	finally
  }
  
  public void setRedirectLocation(String paramString) {
    this.cache.setRedirectLocation(paramString);
  }
  
  public void setResponseContentLength(long paramLong) {
    this.responseContentLength = paramLong;
  }
  
  void start() throws IOException {
    CallbackDispatcher callbackDispatcher = OkDownload.with().callbackDispatcher();
    RetryInterceptor retryInterceptor = new RetryInterceptor();
    BreakpointInterceptor breakpointInterceptor = new BreakpointInterceptor();
    this.connectInterceptorList.add(retryInterceptor);
    this.connectInterceptorList.add(breakpointInterceptor);
    this.connectInterceptorList.add(new HeaderInterceptor());
    this.connectInterceptorList.add(new CallServerInterceptor());
    this.connectIndex = 0;
    DownloadConnection.Connected connected = processConnect();
    if (!this.cache.isInterrupt()) {
      callbackDispatcher.dispatch().fetchStart(this.task, this.blockIndex, getResponseContentLength());
      FetchDataInterceptor fetchDataInterceptor = new FetchDataInterceptor(this.blockIndex, connected.getInputStream(), getOutputStream(), this.task);
      this.fetchInterceptorList.add(retryInterceptor);
      this.fetchInterceptorList.add(breakpointInterceptor);
      this.fetchInterceptorList.add(fetchDataInterceptor);
      this.fetchIndex = 0;
      long l = processFetch();
      callbackDispatcher.dispatch().fetchEnd(this.task, this.blockIndex, l);
      return;
    } 
    throw InterruptException.SIGNAL;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\download\DownloadChain.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */