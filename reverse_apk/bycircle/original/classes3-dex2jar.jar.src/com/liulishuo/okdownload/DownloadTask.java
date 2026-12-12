package com.liulishuo.okdownload;

import android.net.Uri;
import android.util.SparseArray;
import com.liulishuo.okdownload.core.IdentifiedTask;
import com.liulishuo.okdownload.core.Util;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.download.DownloadStrategy;
import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;

public class DownloadTask extends IdentifiedTask implements Comparable<DownloadTask> {
  private final boolean autoCallbackToUIThread;
  
  private final Integer connectionCount;
  
  private final File directoryFile;
  
  private final boolean filenameFromResponse;
  
  private final DownloadStrategy.FilenameHolder filenameHolder;
  
  private final int flushBufferSize;
  
  private final Map<String, List<String>> headerMapFields;
  
  private final int id;
  
  private BreakpointInfo info;
  
  private final Boolean isPreAllocateLength;
  
  private volatile SparseArray<Object> keyTagMap;
  
  private final AtomicLong lastCallbackProcessTimestamp;
  
  private volatile DownloadListener listener;
  
  private final int minIntervalMillisCallbackProcess;
  
  private final boolean passIfAlreadyCompleted;
  
  private final int priority;
  
  private final File providedPathFile;
  
  private final int readBufferSize;
  
  private String redirectLocation;
  
  private final int syncBufferIntervalMills;
  
  private final int syncBufferSize;
  
  private Object tag;
  
  private File targetFile;
  
  private final Uri uri;
  
  private final String url;
  
  private final boolean wifiRequired;
  
  public DownloadTask(String paramString1, Uri paramUri, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, boolean paramBoolean1, int paramInt6, Map<String, List<String>> paramMap, String paramString2, boolean paramBoolean2, boolean paramBoolean3, Boolean paramBoolean4, Integer paramInteger, Boolean paramBoolean5) {
    File file;
    this.url = paramString1;
    this.uri = paramUri;
    this.priority = paramInt1;
    this.readBufferSize = paramInt2;
    this.flushBufferSize = paramInt3;
    this.syncBufferSize = paramInt4;
    this.syncBufferIntervalMills = paramInt5;
    this.autoCallbackToUIThread = paramBoolean1;
    this.minIntervalMillisCallbackProcess = paramInt6;
    this.headerMapFields = paramMap;
    this.lastCallbackProcessTimestamp = new AtomicLong();
    this.passIfAlreadyCompleted = paramBoolean2;
    this.wifiRequired = paramBoolean3;
    this.connectionCount = paramInteger;
    this.isPreAllocateLength = paramBoolean5;
    if (Util.isUriFileScheme(paramUri)) {
      Boolean bool;
      file = new File(paramUri.getPath());
      if (paramBoolean4 != null) {
        if (paramBoolean4.booleanValue()) {
          if (!file.exists() || !file.isFile()) {
            paramString1 = str;
            if (!Util.isEmpty(paramString2)) {
              Util.w("DownloadTask", "Discard filename[" + str + "] because you set filenameFromResponse=true");
              paramString1 = null;
            } 
            this.directoryFile = file;
            str = paramString1;
          } else {
            throw new IllegalArgumentException("If you want filename from response please make sure you provide path is directory " + file.getPath());
          } 
        } else if (!file.exists() || !file.isDirectory() || !Util.isEmpty(paramString2)) {
          if (Util.isEmpty(paramString2)) {
            str = file.getName();
            this.directoryFile = Util.getParentFile(file);
          } else {
            this.directoryFile = file;
          } 
        } else {
          throw new IllegalArgumentException("If you don't want filename from response please make sure you have already provided valid filename or not directory path " + file.getPath());
        } 
        bool = paramBoolean4;
      } else if (file.exists() && file.isDirectory()) {
        bool = Boolean.valueOf(true);
        this.directoryFile = file;
      } else {
        bool = Boolean.valueOf(false);
        if (file.exists()) {
          if (Util.isEmpty(paramString2) || file.getName().equals(str)) {
            str = file.getName();
            this.directoryFile = Util.getParentFile(file);
          } else {
            throw new IllegalArgumentException("Uri already provided filename!");
          } 
        } else if (Util.isEmpty(paramString2)) {
          str = file.getName();
          this.directoryFile = Util.getParentFile(file);
        } else {
          this.directoryFile = file;
        } 
      } 
      this.filenameFromResponse = bool.booleanValue();
    } else {
      this.filenameFromResponse = false;
      this.directoryFile = new File(file.getPath());
    } 
    if (Util.isEmpty(str)) {
      this.filenameHolder = new DownloadStrategy.FilenameHolder();
      this.providedPathFile = this.directoryFile;
    } else {
      this.filenameHolder = new DownloadStrategy.FilenameHolder(str);
      File file1 = new File(this.directoryFile, str);
      this.targetFile = file1;
      this.providedPathFile = file1;
    } 
    this.id = OkDownload.with().breakpointStore().findOrCreateId(this);
  }
  
  public static void cancel(DownloadTask[] paramArrayOfDownloadTask) {
    OkDownload.with().downloadDispatcher().cancel((IdentifiedTask[])paramArrayOfDownloadTask);
  }
  
  public static void enqueue(DownloadTask[] paramArrayOfDownloadTask, DownloadListener paramDownloadListener) {
    int i = paramArrayOfDownloadTask.length;
    for (byte b = 0; b < i; b++)
      (paramArrayOfDownloadTask[b]).listener = paramDownloadListener; 
    OkDownload.with().downloadDispatcher().enqueue(paramArrayOfDownloadTask);
  }
  
  public static MockTaskForCompare mockTaskForCompare(int paramInt) {
    return new MockTaskForCompare(paramInt);
  }
  
  public DownloadTask addTag(int paramInt, Object paramObject) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield keyTagMap : Landroid/util/SparseArray;
    //   6: ifnonnull -> 41
    //   9: aload_0
    //   10: monitorenter
    //   11: aload_0
    //   12: getfield keyTagMap : Landroid/util/SparseArray;
    //   15: ifnonnull -> 31
    //   18: new android/util/SparseArray
    //   21: astore_3
    //   22: aload_3
    //   23: invokespecial <init> : ()V
    //   26: aload_0
    //   27: aload_3
    //   28: putfield keyTagMap : Landroid/util/SparseArray;
    //   31: aload_0
    //   32: monitorexit
    //   33: goto -> 41
    //   36: astore_2
    //   37: aload_0
    //   38: monitorexit
    //   39: aload_2
    //   40: athrow
    //   41: aload_0
    //   42: getfield keyTagMap : Landroid/util/SparseArray;
    //   45: iload_1
    //   46: aload_2
    //   47: invokevirtual put : (ILjava/lang/Object;)V
    //   50: aload_0
    //   51: monitorexit
    //   52: aload_0
    //   53: areturn
    //   54: astore_2
    //   55: aload_0
    //   56: monitorexit
    //   57: aload_2
    //   58: athrow
    // Exception table:
    //   from	to	target	type
    //   2	11	54	finally
    //   11	31	36	finally
    //   31	33	36	finally
    //   37	39	36	finally
    //   39	41	54	finally
    //   41	50	54	finally
    //   55	57	54	finally
  }
  
  public void cancel() {
    OkDownload.with().downloadDispatcher().cancel(this);
  }
  
  public int compareTo(DownloadTask paramDownloadTask) {
    return paramDownloadTask.getPriority() - getPriority();
  }
  
  public void enqueue(DownloadListener paramDownloadListener) {
    this.listener = paramDownloadListener;
    OkDownload.with().downloadDispatcher().enqueue(this);
  }
  
  public boolean equals(Object paramObject) {
    if (super.equals(paramObject))
      return true; 
    if (paramObject instanceof DownloadTask) {
      paramObject = paramObject;
      return (((DownloadTask)paramObject).id == this.id) ? true : compareIgnoreId((IdentifiedTask)paramObject);
    } 
    return false;
  }
  
  public void execute(DownloadListener paramDownloadListener) {
    this.listener = paramDownloadListener;
    OkDownload.with().downloadDispatcher().execute(this);
  }
  
  public int getConnectionCount() {
    BreakpointInfo breakpointInfo = this.info;
    return (breakpointInfo == null) ? 0 : breakpointInfo.getBlockCount();
  }
  
  public File getFile() {
    String str = this.filenameHolder.get();
    if (str == null)
      return null; 
    if (this.targetFile == null)
      this.targetFile = new File(this.directoryFile, str); 
    return this.targetFile;
  }
  
  public String getFilename() {
    return this.filenameHolder.get();
  }
  
  public DownloadStrategy.FilenameHolder getFilenameHolder() {
    return this.filenameHolder;
  }
  
  public int getFlushBufferSize() {
    return this.flushBufferSize;
  }
  
  public Map<String, List<String>> getHeaderMapFields() {
    return this.headerMapFields;
  }
  
  public int getId() {
    return this.id;
  }
  
  public BreakpointInfo getInfo() {
    if (this.info == null)
      this.info = OkDownload.with().breakpointStore().get(this.id); 
    return this.info;
  }
  
  long getLastCallbackProcessTs() {
    return this.lastCallbackProcessTimestamp.get();
  }
  
  public DownloadListener getListener() {
    return this.listener;
  }
  
  public int getMinIntervalMillisCallbackProcess() {
    return this.minIntervalMillisCallbackProcess;
  }
  
  public File getParentFile() {
    return this.directoryFile;
  }
  
  public int getPriority() {
    return this.priority;
  }
  
  protected File getProvidedPathFile() {
    return this.providedPathFile;
  }
  
  public int getReadBufferSize() {
    return this.readBufferSize;
  }
  
  public String getRedirectLocation() {
    return this.redirectLocation;
  }
  
  public Integer getSetConnectionCount() {
    return this.connectionCount;
  }
  
  public Boolean getSetPreAllocateLength() {
    return this.isPreAllocateLength;
  }
  
  public int getSyncBufferIntervalMills() {
    return this.syncBufferIntervalMills;
  }
  
  public int getSyncBufferSize() {
    return this.syncBufferSize;
  }
  
  public Object getTag() {
    return this.tag;
  }
  
  public Object getTag(int paramInt) {
    Object object;
    if (this.keyTagMap == null) {
      object = null;
    } else {
      object = this.keyTagMap.get(paramInt);
    } 
    return object;
  }
  
  public Uri getUri() {
    return this.uri;
  }
  
  public String getUrl() {
    return this.url;
  }
  
  public int hashCode() {
    return (this.url + this.providedPathFile.toString() + this.filenameHolder.get()).hashCode();
  }
  
  public boolean isAutoCallbackToUIThread() {
    return this.autoCallbackToUIThread;
  }
  
  public boolean isFilenameFromResponse() {
    return this.filenameFromResponse;
  }
  
  public boolean isPassIfAlreadyCompleted() {
    return this.passIfAlreadyCompleted;
  }
  
  public boolean isWifiRequired() {
    return this.wifiRequired;
  }
  
  public MockTaskForCompare mock(int paramInt) {
    return new MockTaskForCompare(paramInt, this);
  }
  
  public void removeTag() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aconst_null
    //   4: putfield tag : Ljava/lang/Object;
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
  
  public void removeTag(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield keyTagMap : Landroid/util/SparseArray;
    //   6: ifnull -> 17
    //   9: aload_0
    //   10: getfield keyTagMap : Landroid/util/SparseArray;
    //   13: iload_1
    //   14: invokevirtual remove : (I)V
    //   17: aload_0
    //   18: monitorexit
    //   19: return
    //   20: astore_2
    //   21: aload_0
    //   22: monitorexit
    //   23: aload_2
    //   24: athrow
    // Exception table:
    //   from	to	target	type
    //   2	17	20	finally
    //   21	23	20	finally
  }
  
  public void replaceListener(DownloadListener paramDownloadListener) {
    this.listener = paramDownloadListener;
  }
  
  void setBreakpointInfo(BreakpointInfo paramBreakpointInfo) {
    this.info = paramBreakpointInfo;
  }
  
  void setLastCallbackProcessTs(long paramLong) {
    this.lastCallbackProcessTimestamp.set(paramLong);
  }
  
  public void setRedirectLocation(String paramString) {
    this.redirectLocation = paramString;
  }
  
  public void setTag(Object paramObject) {
    this.tag = paramObject;
  }
  
  public void setTags(DownloadTask paramDownloadTask) {
    this.tag = paramDownloadTask.tag;
    this.keyTagMap = paramDownloadTask.keyTagMap;
  }
  
  public Builder toBuilder() {
    return toBuilder(this.url, this.uri);
  }
  
  public Builder toBuilder(String paramString, Uri paramUri) {
    Builder builder = (new Builder(paramString, paramUri)).setPriority(this.priority).setReadBufferSize(this.readBufferSize).setFlushBufferSize(this.flushBufferSize).setSyncBufferSize(this.syncBufferSize).setSyncBufferIntervalMillis(this.syncBufferIntervalMills).setAutoCallbackToUIThread(this.autoCallbackToUIThread).setMinIntervalMillisCallbackProcess(this.minIntervalMillisCallbackProcess).setHeaderMapFields(this.headerMapFields).setPassIfAlreadyCompleted(this.passIfAlreadyCompleted);
    if (Util.isUriFileScheme(paramUri) && !(new File(paramUri.getPath())).isFile() && Util.isUriFileScheme(this.uri) && this.filenameHolder.get() != null && !(new File(this.uri.getPath())).getName().equals(this.filenameHolder.get()))
      builder.setFilename(this.filenameHolder.get()); 
    return builder;
  }
  
  public String toString() {
    return super.toString() + "@" + this.id + "@" + this.url + "@" + this.directoryFile.toString() + "/" + this.filenameHolder.get();
  }
  
  public static class Builder {
    public static final boolean DEFAULT_AUTO_CALLBACK_TO_UI_THREAD = true;
    
    public static final int DEFAULT_FLUSH_BUFFER_SIZE = 16384;
    
    public static final boolean DEFAULT_IS_WIFI_REQUIRED = false;
    
    public static final int DEFAULT_MIN_INTERVAL_MILLIS_CALLBACK_PROCESS = 3000;
    
    public static final boolean DEFAULT_PASS_IF_ALREADY_COMPLETED = true;
    
    public static final int DEFAULT_READ_BUFFER_SIZE = 4096;
    
    public static final int DEFAULT_SYNC_BUFFER_INTERVAL_MILLIS = 2000;
    
    public static final int DEFAULT_SYNC_BUFFER_SIZE = 65536;
    
    private boolean autoCallbackToUIThread = true;
    
    private Integer connectionCount;
    
    private String filename;
    
    private int flushBufferSize = 16384;
    
    private volatile Map<String, List<String>> headerMapFields;
    
    private Boolean isFilenameFromResponse;
    
    private Boolean isPreAllocateLength;
    
    private boolean isWifiRequired = false;
    
    private int minIntervalMillisCallbackProcess = 3000;
    
    private boolean passIfAlreadyCompleted = true;
    
    private int priority;
    
    private int readBufferSize = 4096;
    
    private int syncBufferIntervalMillis = 2000;
    
    private int syncBufferSize = 65536;
    
    final Uri uri;
    
    final String url;
    
    public Builder(String param1String, Uri param1Uri) {
      this.url = param1String;
      this.uri = param1Uri;
      if (Util.isUriContentScheme(param1Uri))
        this.filename = Util.getFilenameFromContentUri(param1Uri); 
    }
    
    public Builder(String param1String, File param1File) {
      this.url = param1String;
      this.uri = Uri.fromFile(param1File);
    }
    
    public Builder(String param1String1, String param1String2, String param1String3) {
      this(param1String1, Uri.fromFile(new File(param1String2)));
      if (Util.isEmpty(param1String3)) {
        this.isFilenameFromResponse = Boolean.valueOf(true);
      } else {
        this.filename = param1String3;
      } 
    }
    
    public void addHeader(String param1String1, String param1String2) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield headerMapFields : Ljava/util/Map;
      //   6: ifnonnull -> 22
      //   9: new java/util/HashMap
      //   12: astore_3
      //   13: aload_3
      //   14: invokespecial <init> : ()V
      //   17: aload_0
      //   18: aload_3
      //   19: putfield headerMapFields : Ljava/util/Map;
      //   22: aload_0
      //   23: getfield headerMapFields : Ljava/util/Map;
      //   26: aload_1
      //   27: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
      //   32: checkcast java/util/List
      //   35: astore #4
      //   37: aload #4
      //   39: astore_3
      //   40: aload #4
      //   42: ifnonnull -> 65
      //   45: new java/util/ArrayList
      //   48: astore_3
      //   49: aload_3
      //   50: invokespecial <init> : ()V
      //   53: aload_0
      //   54: getfield headerMapFields : Ljava/util/Map;
      //   57: aload_1
      //   58: aload_3
      //   59: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
      //   64: pop
      //   65: aload_3
      //   66: aload_2
      //   67: invokeinterface add : (Ljava/lang/Object;)Z
      //   72: pop
      //   73: aload_0
      //   74: monitorexit
      //   75: return
      //   76: astore_1
      //   77: aload_0
      //   78: monitorexit
      //   79: aload_1
      //   80: athrow
      // Exception table:
      //   from	to	target	type
      //   2	22	76	finally
      //   22	37	76	finally
      //   45	65	76	finally
      //   65	73	76	finally
      //   77	79	76	finally
    }
    
    public DownloadTask build() {
      return new DownloadTask(this.url, this.uri, this.priority, this.readBufferSize, this.flushBufferSize, this.syncBufferSize, this.syncBufferIntervalMillis, this.autoCallbackToUIThread, this.minIntervalMillisCallbackProcess, this.headerMapFields, this.filename, this.passIfAlreadyCompleted, this.isWifiRequired, this.isFilenameFromResponse, this.connectionCount, this.isPreAllocateLength);
    }
    
    public Builder setAutoCallbackToUIThread(boolean param1Boolean) {
      this.autoCallbackToUIThread = param1Boolean;
      return this;
    }
    
    public Builder setConnectionCount(int param1Int) {
      this.connectionCount = Integer.valueOf(param1Int);
      return this;
    }
    
    public Builder setFilename(String param1String) {
      this.filename = param1String;
      return this;
    }
    
    public Builder setFilenameFromResponse(Boolean param1Boolean) {
      if (Util.isUriFileScheme(this.uri)) {
        this.isFilenameFromResponse = param1Boolean;
        return this;
      } 
      throw new IllegalArgumentException("Uri isn't file scheme we can't let filename from response");
    }
    
    public Builder setFlushBufferSize(int param1Int) {
      if (param1Int >= 0) {
        this.flushBufferSize = param1Int;
        return this;
      } 
      throw new IllegalArgumentException("Value must be positive!");
    }
    
    public Builder setHeaderMapFields(Map<String, List<String>> param1Map) {
      this.headerMapFields = param1Map;
      return this;
    }
    
    public Builder setMinIntervalMillisCallbackProcess(int param1Int) {
      this.minIntervalMillisCallbackProcess = param1Int;
      return this;
    }
    
    public Builder setPassIfAlreadyCompleted(boolean param1Boolean) {
      this.passIfAlreadyCompleted = param1Boolean;
      return this;
    }
    
    public Builder setPreAllocateLength(boolean param1Boolean) {
      this.isPreAllocateLength = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public Builder setPriority(int param1Int) {
      this.priority = param1Int;
      return this;
    }
    
    public Builder setReadBufferSize(int param1Int) {
      if (param1Int >= 0) {
        this.readBufferSize = param1Int;
        return this;
      } 
      throw new IllegalArgumentException("Value must be positive!");
    }
    
    public Builder setSyncBufferIntervalMillis(int param1Int) {
      if (param1Int >= 0) {
        this.syncBufferIntervalMillis = param1Int;
        return this;
      } 
      throw new IllegalArgumentException("Value must be positive!");
    }
    
    public Builder setSyncBufferSize(int param1Int) {
      if (param1Int >= 0) {
        this.syncBufferSize = param1Int;
        return this;
      } 
      throw new IllegalArgumentException("Value must be positive!");
    }
    
    public Builder setWifiRequired(boolean param1Boolean) {
      this.isWifiRequired = param1Boolean;
      return this;
    }
  }
  
  public static class MockTaskForCompare extends IdentifiedTask {
    final String filename;
    
    final int id;
    
    final File parentFile;
    
    final File providedPathFile;
    
    final String url;
    
    public MockTaskForCompare(int param1Int) {
      this.id = param1Int;
      this.url = "";
      this.providedPathFile = EMPTY_FILE;
      this.filename = null;
      this.parentFile = EMPTY_FILE;
    }
    
    public MockTaskForCompare(int param1Int, DownloadTask param1DownloadTask) {
      this.id = param1Int;
      this.url = param1DownloadTask.url;
      this.parentFile = param1DownloadTask.getParentFile();
      this.providedPathFile = param1DownloadTask.providedPathFile;
      this.filename = param1DownloadTask.getFilename();
    }
    
    public String getFilename() {
      return this.filename;
    }
    
    public int getId() {
      return this.id;
    }
    
    public File getParentFile() {
      return this.parentFile;
    }
    
    protected File getProvidedPathFile() {
      return this.providedPathFile;
    }
    
    public String getUrl() {
      return this.url;
    }
  }
  
  public static class TaskHideWrapper {
    public static long getLastCallbackProcessTs(DownloadTask param1DownloadTask) {
      return param1DownloadTask.getLastCallbackProcessTs();
    }
    
    public static void setBreakpointInfo(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo) {
      param1DownloadTask.setBreakpointInfo(param1BreakpointInfo);
    }
    
    public static void setLastCallbackProcessTs(DownloadTask param1DownloadTask, long param1Long) {
      param1DownloadTask.setLastCallbackProcessTs(param1Long);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\DownloadTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */