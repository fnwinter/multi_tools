package com.liulishuo.okdownload;

import android.content.Context;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointStore;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.dispatcher.CallbackDispatcher;
import com.liulishuo.okdownload.core.dispatcher.DownloadDispatcher;
import com.liulishuo.okdownload.core.download.DownloadStrategy;
import com.liulishuo.okdownload.core.file.DownloadOutputStream;
import com.liulishuo.okdownload.core.file.DownloadUriOutputStream;
import com.liulishuo.okdownload.core.file.ProcessFileStrategy;

public class OkDownload {
  static volatile OkDownload singleton;
  
  private final BreakpointStore breakpointStore;
  
  private final CallbackDispatcher callbackDispatcher;
  
  private final DownloadConnection.Factory connectionFactory;
  
  private final Context context;
  
  private final DownloadDispatcher downloadDispatcher;
  
  private final DownloadStrategy downloadStrategy;
  
  DownloadMonitor monitor;
  
  private final DownloadOutputStream.Factory outputStreamFactory;
  
  private final ProcessFileStrategy processFileStrategy;
  
  OkDownload(Context paramContext, DownloadDispatcher paramDownloadDispatcher, CallbackDispatcher paramCallbackDispatcher, DownloadStore paramDownloadStore, DownloadConnection.Factory paramFactory, DownloadOutputStream.Factory paramFactory1, ProcessFileStrategy paramProcessFileStrategy, DownloadStrategy paramDownloadStrategy) {
    this.context = paramContext;
    this.downloadDispatcher = paramDownloadDispatcher;
    this.callbackDispatcher = paramCallbackDispatcher;
    this.breakpointStore = (BreakpointStore)paramDownloadStore;
    this.connectionFactory = paramFactory;
    this.outputStreamFactory = paramFactory1;
    this.processFileStrategy = paramProcessFileStrategy;
    this.downloadStrategy = paramDownloadStrategy;
    paramDownloadDispatcher.setDownloadStore(Util.createRemitDatabase(paramDownloadStore));
  }
  
  public static void setSingletonInstance(OkDownload paramOkDownload) {
    // Byte code:
    //   0: getstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   3: ifnonnull -> 41
    //   6: ldc com/liulishuo/okdownload/OkDownload
    //   8: monitorenter
    //   9: getstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   12: ifnonnull -> 23
    //   15: aload_0
    //   16: putstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   19: ldc com/liulishuo/okdownload/OkDownload
    //   21: monitorexit
    //   22: return
    //   23: new java/lang/IllegalArgumentException
    //   26: astore_0
    //   27: aload_0
    //   28: ldc 'OkDownload must be null.'
    //   30: invokespecial <init> : (Ljava/lang/String;)V
    //   33: aload_0
    //   34: athrow
    //   35: astore_0
    //   36: ldc com/liulishuo/okdownload/OkDownload
    //   38: monitorexit
    //   39: aload_0
    //   40: athrow
    //   41: new java/lang/IllegalArgumentException
    //   44: dup
    //   45: ldc 'OkDownload must be null.'
    //   47: invokespecial <init> : (Ljava/lang/String;)V
    //   50: athrow
    // Exception table:
    //   from	to	target	type
    //   9	22	35	finally
    //   23	35	35	finally
    //   36	39	35	finally
  }
  
  public static OkDownload with() {
    // Byte code:
    //   0: getstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   3: ifnonnull -> 66
    //   6: ldc com/liulishuo/okdownload/OkDownload
    //   8: monitorenter
    //   9: getstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   12: ifnonnull -> 54
    //   15: getstatic com/liulishuo/okdownload/OkDownloadProvider.context : Landroid/content/Context;
    //   18: ifnull -> 42
    //   21: new com/liulishuo/okdownload/OkDownload$Builder
    //   24: astore_0
    //   25: aload_0
    //   26: getstatic com/liulishuo/okdownload/OkDownloadProvider.context : Landroid/content/Context;
    //   29: invokespecial <init> : (Landroid/content/Context;)V
    //   32: aload_0
    //   33: invokevirtual build : ()Lcom/liulishuo/okdownload/OkDownload;
    //   36: putstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   39: goto -> 54
    //   42: new java/lang/IllegalStateException
    //   45: astore_0
    //   46: aload_0
    //   47: ldc 'context == null'
    //   49: invokespecial <init> : (Ljava/lang/String;)V
    //   52: aload_0
    //   53: athrow
    //   54: ldc com/liulishuo/okdownload/OkDownload
    //   56: monitorexit
    //   57: goto -> 66
    //   60: astore_0
    //   61: ldc com/liulishuo/okdownload/OkDownload
    //   63: monitorexit
    //   64: aload_0
    //   65: athrow
    //   66: getstatic com/liulishuo/okdownload/OkDownload.singleton : Lcom/liulishuo/okdownload/OkDownload;
    //   69: areturn
    // Exception table:
    //   from	to	target	type
    //   9	39	60	finally
    //   42	54	60	finally
    //   54	57	60	finally
    //   61	64	60	finally
  }
  
  public BreakpointStore breakpointStore() {
    return this.breakpointStore;
  }
  
  public CallbackDispatcher callbackDispatcher() {
    return this.callbackDispatcher;
  }
  
  public DownloadConnection.Factory connectionFactory() {
    return this.connectionFactory;
  }
  
  public Context context() {
    return this.context;
  }
  
  public DownloadDispatcher downloadDispatcher() {
    return this.downloadDispatcher;
  }
  
  public DownloadStrategy downloadStrategy() {
    return this.downloadStrategy;
  }
  
  public DownloadMonitor getMonitor() {
    return this.monitor;
  }
  
  public DownloadOutputStream.Factory outputStreamFactory() {
    return this.outputStreamFactory;
  }
  
  public ProcessFileStrategy processFileStrategy() {
    return this.processFileStrategy;
  }
  
  public void setMonitor(DownloadMonitor paramDownloadMonitor) {
    this.monitor = paramDownloadMonitor;
  }
  
  public static class Builder {
    private CallbackDispatcher callbackDispatcher;
    
    private DownloadConnection.Factory connectionFactory;
    
    private final Context context;
    
    private DownloadDispatcher downloadDispatcher;
    
    private DownloadStore downloadStore;
    
    private DownloadStrategy downloadStrategy;
    
    private DownloadMonitor monitor;
    
    private DownloadOutputStream.Factory outputStreamFactory;
    
    private ProcessFileStrategy processFileStrategy;
    
    public Builder(Context param1Context) {
      this.context = param1Context.getApplicationContext();
    }
    
    public OkDownload build() {
      if (this.downloadDispatcher == null)
        this.downloadDispatcher = new DownloadDispatcher(); 
      if (this.callbackDispatcher == null)
        this.callbackDispatcher = new CallbackDispatcher(); 
      if (this.downloadStore == null)
        this.downloadStore = Util.createDefaultDatabase(this.context); 
      if (this.connectionFactory == null)
        this.connectionFactory = Util.createDefaultConnectionFactory(); 
      if (this.outputStreamFactory == null)
        this.outputStreamFactory = (DownloadOutputStream.Factory)new DownloadUriOutputStream.Factory(); 
      if (this.processFileStrategy == null)
        this.processFileStrategy = new ProcessFileStrategy(); 
      if (this.downloadStrategy == null)
        this.downloadStrategy = new DownloadStrategy(); 
      OkDownload okDownload = new OkDownload(this.context, this.downloadDispatcher, this.callbackDispatcher, this.downloadStore, this.connectionFactory, this.outputStreamFactory, this.processFileStrategy, this.downloadStrategy);
      okDownload.setMonitor(this.monitor);
      Util.d("OkDownload", "downloadStore[" + this.downloadStore + "] connectionFactory[" + this.connectionFactory);
      return okDownload;
    }
    
    public Builder callbackDispatcher(CallbackDispatcher param1CallbackDispatcher) {
      this.callbackDispatcher = param1CallbackDispatcher;
      return this;
    }
    
    public Builder connectionFactory(DownloadConnection.Factory param1Factory) {
      this.connectionFactory = param1Factory;
      return this;
    }
    
    public Builder downloadDispatcher(DownloadDispatcher param1DownloadDispatcher) {
      this.downloadDispatcher = param1DownloadDispatcher;
      return this;
    }
    
    public Builder downloadStore(DownloadStore param1DownloadStore) {
      this.downloadStore = param1DownloadStore;
      return this;
    }
    
    public Builder downloadStrategy(DownloadStrategy param1DownloadStrategy) {
      this.downloadStrategy = param1DownloadStrategy;
      return this;
    }
    
    public Builder monitor(DownloadMonitor param1DownloadMonitor) {
      this.monitor = param1DownloadMonitor;
      return this;
    }
    
    public Builder outputStreamFactory(DownloadOutputStream.Factory param1Factory) {
      this.outputStreamFactory = param1Factory;
      return this;
    }
    
    public Builder processFileStrategy(ProcessFileStrategy param1ProcessFileStrategy) {
      this.processFileStrategy = param1ProcessFileStrategy;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\OkDownload.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */