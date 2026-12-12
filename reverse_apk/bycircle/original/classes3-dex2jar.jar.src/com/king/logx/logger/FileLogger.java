package com.king.logx.logger;

import android.content.Context;
import android.util.Log;
import com.king.logx.LogX;
import com.king.logx.logger.config.DefaultLoggerConfig;
import com.king.logx.logger.config.FileLoggerConfig;
import com.king.logx.util.Utils;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.AbstractCoroutineContextElement;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineExceptionHandler;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;

@Metadata(d1 = {"\000n\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\020\016\n\000\n\002\b\004\n\002\020\b\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\013\n\000\n\002\030\002\n\002\b\004\n\002\020\003\n\002\b\005\n\002\030\002\n\002\b\003*\002\016\026\b\026\030\000 /2\0020\001:\002/0B\031\b\007\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006J\"\020\030\032\0020\0242\006\020\031\032\0020\0322\b\020\033\032\004\030\0010\0242\006\020\034\032\0020\024H\024J\b\020\035\032\0020\036H\002J\020\020\037\032\0020\f2\006\020 \032\0020!H\002J\020\020\"\032\0020#2\006\020$\032\0020#H\002J\022\020%\032\004\030\0010#2\006\020$\032\0020#H\002J.\020&\032\0020\0362\006\020\031\032\0020\0322\b\020\033\032\004\030\0010\0242\b\020\034\032\004\030\0010\0242\b\020'\032\004\030\0010(H\024J\"\020)\032\0020\0362\006\020\031\032\0020\0322\b\020\033\032\004\030\0010\0242\006\020\034\032\0020\024H\024J\020\020*\032\0020\0362\006\020\034\032\0020\024H\002J\b\020+\032\0020\036H\002J\006\020,\032\0020\036J\b\020-\032\0020.H\002R\026\020\007\032\n \b*\004\030\0010\0030\003X\004¢\006\002\n\000R\016\020\004\032\0020\005X\004¢\006\002\n\000R\016\020\t\032\0020\nX\004¢\006\002\n\000R\020\020\013\032\004\030\0010\fX\016¢\006\002\n\000R\020\020\r\032\0020\016X\004¢\006\004\n\002\020\017R\016\020\020\032\0020\021X\016¢\006\002\n\000R\024\020\022\032\b\022\004\022\0020\0240\023X\004¢\006\002\n\000R\020\020\025\032\0020\026X\004¢\006\004\n\002\020\027¨\0061"}, d2 = {"Lcom/king/logx/logger/FileLogger;", "Lcom/king/logx/logger/DefaultLogger;", "context", "Landroid/content/Context;", "config", "Lcom/king/logx/logger/config/FileLoggerConfig;", "(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V", "appContext", "kotlin.jvm.PlatformType", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "currentWriter", "Lcom/king/logx/logger/FileLogger$LogWriter;", "fileNameFormat", "com/king/logx/logger/FileLogger$fileNameFormat$1", "Lcom/king/logx/logger/FileLogger$fileNameFormat$1;", "isLogInProgress", "Ljava/util/concurrent/atomic/AtomicBoolean;", "logChannel", "Lkotlinx/coroutines/channels/Channel;", "", "logDateFormat", "com/king/logx/logger/FileLogger$logDateFormat$1", "Lcom/king/logx/logger/FileLogger$logDateFormat$1;", "buildMessage", "priority", "", "tag", "message", "cleanupOldLogs", "", "createLogWriter", "reuseRecentFile", "", "createNewLogFile", "Ljava/io/File;", "logDir", "findLatestUsableLogFile", "log", "t", "", "println", "processLogMessage", "rotateLogFile", "shutdown", "startLogProcessor", "Lkotlinx/coroutines/Job;", "Companion", "LogWriter", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class FileLogger extends DefaultLogger {
  public static final Companion Companion = new Companion(null);
  
  private static final String TAG = "FileLogger";
  
  private final Context appContext;
  
  private final FileLoggerConfig config;
  
  private final CoroutineScope coroutineScope;
  
  private volatile LogWriter currentWriter;
  
  private final FileLogger$fileNameFormat$1 fileNameFormat;
  
  private AtomicBoolean isLogInProgress;
  
  private final Channel<String> logChannel;
  
  private final FileLogger$logDateFormat$1 logDateFormat;
  
  public FileLogger(Context paramContext) {
    this(paramContext, null, 2, null);
  }
  
  public FileLogger(Context paramContext, FileLoggerConfig paramFileLoggerConfig) {
    super((DefaultLoggerConfig)paramFileLoggerConfig);
    this.config = paramFileLoggerConfig;
    this.appContext = paramContext.getApplicationContext();
    this.fileNameFormat = new FileLogger$fileNameFormat$1();
    this.logDateFormat = new FileLogger$logDateFormat$1();
    this.coroutineScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus((CoroutineContext)SupervisorKt.SupervisorJob$default(null, 1, null)).plus((CoroutineContext)new FileLogger$special$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.Key)));
    this.logChannel = ChannelKt.Channel$default(2147483647, null, null, 6, null);
    this.isLogInProgress = new AtomicBoolean(false);
    startLogProcessor();
  }
  
  private final void cleanupOldLogs() {
    try {
      Utils.Companion companion = Utils.Companion;
      Context context = this.appContext;
      Intrinsics.checkNotNullExpressionValue(context, "appContext");
      File file = companion.getCacheFileDir(context, this.config.getLogDir());
      FileLogger$$ExternalSyntheticLambda0 fileLogger$$ExternalSyntheticLambda0 = new FileLogger$$ExternalSyntheticLambda0();
      this(this);
      File[] arrayOfFile = file.listFiles(fileLogger$$ExternalSyntheticLambda0);
      if (arrayOfFile != null) {
        FileLogger$cleanupOldLogs$$inlined$sortedBy$1 fileLogger$cleanupOldLogs$$inlined$sortedBy$1 = new FileLogger$cleanupOldLogs$$inlined$sortedBy$1();
        this();
        List list = ArraysKt.sortedWith((Object[])arrayOfFile, fileLogger$cleanupOldLogs$$inlined$sortedBy$1);
        if (list != null && list.size() > this.config.getMaxFileCount()) {
          Iterator<File> iterator = CollectionsKt.take(list, list.size() - this.config.getMaxFileCount()).iterator();
          while (iterator.hasNext())
            ((File)iterator.next()).delete(); 
        } 
      } 
    } catch (Exception exception) {
      Log.w("FileLogger", Utils.Companion.getStackTraceString(exception));
    } 
  }
  
  private static final boolean cleanupOldLogs$lambda$8(FileLogger paramFileLogger, File paramFile) {
    Intrinsics.checkNotNullParameter(paramFileLogger, "this$0");
    String str2 = paramFile.getName();
    Intrinsics.checkNotNullExpressionValue(str2, "file.name");
    String str1 = paramFileLogger.config.getFilePrefix();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (StringsKt.startsWith$default(str2, str1, false, 2, null)) {
      String str = paramFile.getName();
      Intrinsics.checkNotNullExpressionValue(str, "file.name");
      bool1 = bool2;
      if (StringsKt.endsWith$default(str, paramFileLogger.config.getFileExtension(), false, 2, null))
        bool1 = true; 
    } 
    return bool1;
  }
  
  private final LogWriter createLogWriter(boolean paramBoolean) {
    File file1;
    Utils.Companion companion = Utils.Companion;
    Context context = this.appContext;
    Intrinsics.checkNotNullExpressionValue(context, "appContext");
    File file2 = companion.getCacheFileDir(context, this.config.getLogDir());
    if (!file2.exists())
      file2.mkdirs(); 
    if (paramBoolean && this.config.getReuseThresholdMillis() > 0L) {
      File file = findLatestUsableLogFile(file2);
      file1 = file;
      if (file == null)
        file1 = createNewLogFile(file2); 
    } else {
      file1 = createNewLogFile(file2);
    } 
    if (LogX.Companion.isDebug$logx_release())
      Log.d("FileLogger", "Log file: " + file1); 
    return new LogWriter(file1, new AtomicLong(file1.length()));
  }
  
  private final File createNewLogFile(File paramFile) {
    FileLoggerConfig fileLoggerConfig = this.config;
    StringBuilder stringBuilder = (new StringBuilder()).append(fileLoggerConfig.getFilePrefix());
    SimpleDateFormat simpleDateFormat = this.fileNameFormat.get();
    Intrinsics.checkNotNull(simpleDateFormat);
    return new File(paramFile, stringBuilder.append(simpleDateFormat.format(new Date())).append(fileLoggerConfig.getFileExtension()).toString());
  }
  
  private final File findLatestUsableLogFile(File paramFile) {
    File file1;
    long l1 = System.currentTimeMillis();
    long l2 = this.config.getReuseThresholdMillis();
    String[] arrayOfString = paramFile.list();
    File file2 = null;
    if (arrayOfString != null) {
      int i = arrayOfString.length;
      long l = 0L;
      File file = null;
      byte b = 0;
      while (true) {
        file1 = file;
        if (b < i) {
          String str = arrayOfString[b];
          Intrinsics.checkNotNullExpressionValue(str, "filename");
          long l3 = l;
          file1 = file;
          if (StringsKt.startsWith$default(str, this.config.getFilePrefix(), false, 2, null))
            if (!StringsKt.endsWith$default(str, this.config.getFileExtension(), false, 2, null)) {
              l3 = l;
              file1 = file;
            } else {
              try {
                File file3 = new File();
                this(paramFile, str);
                long l4 = file3.lastModified();
                l3 = l;
                file1 = file;
                if (l4 >= l1 - l2) {
                  l3 = l;
                  file1 = file;
                  if (l4 > l) {
                    file1 = file3;
                    l3 = l4;
                  } 
                } 
              } catch (Exception exception) {
                l3 = l;
                file1 = file;
                if (LogX.Companion.isDebug$logx_release()) {
                  Log.w("FileLogger", Utils.Companion.getStackTraceString(exception));
                  file1 = file;
                  l3 = l;
                } 
              } 
            }  
          b++;
          l = l3;
          file = file1;
          continue;
        } 
        break;
      } 
    } else {
      file1 = null;
    } 
    paramFile = file2;
    if (file1 != null) {
      paramFile = file2;
      if (file1.length() < this.config.getMaxFileSize()) {
        paramFile = file2;
        if (file1.canWrite())
          paramFile = file1; 
      } 
    } 
    return paramFile;
  }
  
  private final void processLogMessage(String paramString) {
    /* monitor enter ThisExpression{ObjectType{com/king/logx/logger/FileLogger}} */
    try {
      long l = Utils.Companion.utf8ByteSize(paramString);
      LogWriter logWriter = this.currentWriter;
      if (logWriter != null) {
        if (logWriter.getSize().get() + l > this.config.getMaxFileSize())
          rotateLogFile(); 
      } else {
        FileLogger fileLogger = this;
        this.currentWriter = createLogWriter(true);
        cleanupOldLogs();
      } 
      logWriter = this.currentWriter;
      if (logWriter != null) {
        logWriter.write(paramString);
        logWriter.getSize().addAndGet(l);
        if (!this.isLogInProgress.get())
          logWriter.close(); 
      } 
    } catch (Exception null) {
      if (LogX.Companion.isDebug$logx_release())
        Log.w("FileLogger", Utils.Companion.getStackTraceString(null)); 
      try {
        LogWriter logWriter = this.currentWriter;
        if (logWriter != null)
          logWriter.close(); 
        this.currentWriter = null;
        return;
      } finally {
        this.currentWriter = null;
      } 
    } finally {}
    /* monitor exit ThisExpression{ObjectType{com/king/logx/logger/FileLogger}} */
  }
  
  private final void rotateLogFile() {
    LogWriter logWriter = this.currentWriter;
    if (logWriter != null)
      logWriter.close(); 
    this.currentWriter = createLogWriter(false);
    cleanupOldLogs();
  }
  
  private final Job startLogProcessor() {
    return BuildersKt.launch$default(this.coroutineScope, null, null, new FileLogger$startLogProcessor$1(null), 3, null);
  }
  
  protected String buildMessage(int paramInt, String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString2, "message");
    SimpleDateFormat simpleDateFormat = this.logDateFormat.get();
    Intrinsics.checkNotNull(simpleDateFormat);
    String str2 = simpleDateFormat.format(new Date());
    String str1 = Utils.Companion.getLogLevel(paramInt);
    return str2 + ' ' + str1 + '/' + paramString1 + ": " + paramString2 + '\n';
  }
  
  protected void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable) {
    this.isLogInProgress.set(true);
    super.log(paramInt, paramString1, paramString2, paramThrowable);
    this.isLogInProgress.set(false);
  }
  
  protected void println(int paramInt, String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString2, "message");
    if (this.config.getLogToLogcat())
      super.println(paramInt, paramString1, paramString2); 
    if (!this.logChannel.isClosedForSend()) {
      this.logChannel.trySend-JP2dKIU(buildMessage(paramInt, paramString1, paramString2));
    } else if (LogX.Companion.isDebug$logx_release()) {
      Log.w("FileLogger", "Log channel is closed.");
    } 
  }
  
  public final void shutdown() {
    if (CoroutineScopeKt.isActive(this.coroutineScope)) {
      CoroutineScopeKt.cancel$default(this.coroutineScope, null, 1, null);
      Log.d("FileLogger", "CoroutineScope was cancelled.");
    } else {
      Log.d("FileLogger", "CoroutineScope was already inactive.");
    } 
  }
  
  @Metadata(d1 = {"\000\022\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\016\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000¨\006\005"}, d2 = {"Lcom/king/logx/logger/FileLogger$Companion;", "", "()V", "TAG", "", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
  
  @Metadata(d1 = {"\000,\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\006\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\016\n\000\b\002\030\0002\0020\001B\025\022\006\020\002\032\0020\003\022\006\020\004\032\0020\005¢\006\002\020\006J\006\020\r\032\0020\016J\016\020\017\032\0020\0162\006\020\020\032\0020\021R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\007\020\bR\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\t\020\nR\020\020\013\032\004\030\0010\fX\016¢\006\002\n\000¨\006\022"}, d2 = {"Lcom/king/logx/logger/FileLogger$LogWriter;", "", "file", "Ljava/io/File;", "size", "Ljava/util/concurrent/atomic/AtomicLong;", "(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicLong;)V", "getFile", "()Ljava/io/File;", "getSize", "()Ljava/util/concurrent/atomic/AtomicLong;", "writer", "Ljava/io/BufferedWriter;", "close", "", "write", "message", "", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  private static final class LogWriter {
    private final File file;
    
    private final AtomicLong size;
    
    private volatile BufferedWriter writer;
    
    public LogWriter(File param1File, AtomicLong param1AtomicLong) {
      this.file = param1File;
      this.size = param1AtomicLong;
    }
    
    public final void close() {
      /* monitor enter ThisExpression{InnerObjectType{ObjectType{com/king/logx/logger/FileLogger}.Lcom/king/logx/logger/FileLogger$LogWriter;}} */
      try {
        BufferedWriter bufferedWriter;
      } finally {
        BufferedWriter bufferedWriter = this.writer;
        if (bufferedWriter != null)
          bufferedWriter.close(); 
        this.writer = null;
      } 
      /* monitor exit ThisExpression{InnerObjectType{ObjectType{com/king/logx/logger/FileLogger}.Lcom/king/logx/logger/FileLogger$LogWriter;}} */
      throw SYNTHETIC_LOCAL_VARIABLE_1;
    }
    
    public final File getFile() {
      return this.file;
    }
    
    public final AtomicLong getSize() {
      return this.size;
    }
    
    public final void write(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "message");
      if (this.writer == null)
        this.writer = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.file, true), StandardCharsets.UTF_8)); 
      BufferedWriter bufferedWriter = this.writer;
      if (bufferedWriter != null)
        bufferedWriter.write(param1String); 
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\b\n\002\b\007\020\000\032\0020\001\"\004\b\000\020\0022\016\020\003\032\n \004*\004\030\001H\002H\0022\016\020\005\032\n \004*\004\030\001H\002H\002H\n¢\006\004\b\006\020\007¨\006\b"}, d2 = {"<anonymous>", "", "T", "a", "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I", "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2"}, k = 3, mv = {1, 8, 0}, xi = 48)
  public static final class FileLogger$cleanupOldLogs$$inlined$sortedBy$1<T> implements Comparator {
    public final int compare(T param1T1, T param1T2) {
      return ComparisonsKt.compareValues(Long.valueOf(((File)param1T1).lastModified()), Long.valueOf(((File)param1T2).lastModified()));
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\b\020\003\032\0020\002H\024¨\006\004"}, d2 = {"com/king/logx/logger/FileLogger$fileNameFormat$1", "Ljava/lang/ThreadLocal;", "Ljava/text/SimpleDateFormat;", "initialValue", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class FileLogger$fileNameFormat$1 extends ThreadLocal<SimpleDateFormat> {
    final FileLogger this$0;
    
    protected SimpleDateFormat initialValue() {
      return new SimpleDateFormat(FileLogger.this.config.getFileNameFormatPattern(), Locale.getDefault());
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\b\020\003\032\0020\002H\024¨\006\004"}, d2 = {"com/king/logx/logger/FileLogger$logDateFormat$1", "Ljava/lang/ThreadLocal;", "Ljava/text/SimpleDateFormat;", "initialValue", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class FileLogger$logDateFormat$1 extends ThreadLocal<SimpleDateFormat> {
    final FileLogger this$0;
    
    protected SimpleDateFormat initialValue() {
      return new SimpleDateFormat(FileLogger.this.config.getLogDateFormatPattern(), Locale.getDefault());
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\003\n\000*\001\000\b\n\030\0002\0020\0012\0020\002J\030\020\003\032\0020\0042\006\020\005\032\0020\0062\006\020\007\032\0020\bH\026¨\006\t¸\006\000"}, d2 = {"kotlinx/coroutines/CoroutineExceptionHandlerKt$CoroutineExceptionHandler$1", "Lkotlin/coroutines/AbstractCoroutineContextElement;", "Lkotlinx/coroutines/CoroutineExceptionHandler;", "handleException", "", "context", "Lkotlin/coroutines/CoroutineContext;", "exception", "", "kotlinx-coroutines-core"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class FileLogger$special$$inlined$CoroutineExceptionHandler$1 extends AbstractCoroutineContextElement implements CoroutineExceptionHandler {
    public FileLogger$special$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.Key param1Key) {
      super((CoroutineContext.Key)param1Key);
    }
    
    public void handleException(CoroutineContext param1CoroutineContext, Throwable param1Throwable) {
      Log.w("FileLogger", Utils.Companion.getStackTraceString(param1Throwable));
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 8, 0}, xi = 48)
  @DebugMetadata(c = "com.king.logx.logger.FileLogger$startLogProcessor$1", f = "FileLogger.kt", i = {0}, l = {289}, m = "invokeSuspend", n = {"$this$consume$iv$iv"}, s = {"L$1"})
  static final class FileLogger$startLogProcessor$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    Object L$0;
    
    Object L$1;
    
    Object L$2;
    
    int label;
    
    final FileLogger this$0;
    
    FileLogger$startLogProcessor$1(Continuation<? super FileLogger$startLogProcessor$1> param1Continuation) {
      super(2, param1Continuation);
    }
    
    public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
      return (Continuation<Unit>)new FileLogger$startLogProcessor$1((Continuation)param1Continuation);
    }
    
    public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
      return ((FileLogger$startLogProcessor$1)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
    }
    
    public final Object invokeSuspend(Object param1Object) {
      // Byte code:
      //   0: invokestatic getCOROUTINE_SUSPENDED : ()Ljava/lang/Object;
      //   3: astore #8
      //   5: aload_0
      //   6: getfield label : I
      //   9: istore_2
      //   10: iload_2
      //   11: ifeq -> 66
      //   14: iload_2
      //   15: iconst_1
      //   16: if_icmpne -> 56
      //   19: aload_0
      //   20: getfield L$2 : Ljava/lang/Object;
      //   23: checkcast kotlinx/coroutines/channels/ChannelIterator
      //   26: astore #5
      //   28: aload_0
      //   29: getfield L$1 : Ljava/lang/Object;
      //   32: checkcast kotlinx/coroutines/channels/ReceiveChannel
      //   35: astore #4
      //   37: aload_0
      //   38: getfield L$0 : Ljava/lang/Object;
      //   41: checkcast com/king/logx/logger/FileLogger
      //   44: astore #6
      //   46: aload #4
      //   48: astore_3
      //   49: aload_1
      //   50: invokestatic throwOnFailure : (Ljava/lang/Object;)V
      //   53: goto -> 161
      //   56: new java/lang/IllegalStateException
      //   59: dup
      //   60: ldc 'call to 'resume' before 'invoke' with coroutine'
      //   62: invokespecial <init> : (Ljava/lang/String;)V
      //   65: athrow
      //   66: aload_1
      //   67: invokestatic throwOnFailure : (Ljava/lang/Object;)V
      //   70: aload_0
      //   71: getfield this$0 : Lcom/king/logx/logger/FileLogger;
      //   74: invokestatic access$getLogChannel$p : (Lcom/king/logx/logger/FileLogger;)Lkotlinx/coroutines/channels/Channel;
      //   77: checkcast kotlinx/coroutines/channels/ReceiveChannel
      //   80: astore #4
      //   82: aload_0
      //   83: getfield this$0 : Lcom/king/logx/logger/FileLogger;
      //   86: astore #6
      //   88: aload #4
      //   90: astore_3
      //   91: aload #4
      //   93: invokeinterface iterator : ()Lkotlinx/coroutines/channels/ChannelIterator;
      //   98: astore #5
      //   100: aload #4
      //   102: astore_3
      //   103: aload_0
      //   104: aload #6
      //   106: putfield L$0 : Ljava/lang/Object;
      //   109: aload #4
      //   111: astore_3
      //   112: aload_0
      //   113: aload #4
      //   115: putfield L$1 : Ljava/lang/Object;
      //   118: aload #4
      //   120: astore_3
      //   121: aload_0
      //   122: aload #5
      //   124: putfield L$2 : Ljava/lang/Object;
      //   127: aload #4
      //   129: astore_3
      //   130: aload_0
      //   131: iconst_1
      //   132: putfield label : I
      //   135: aload #4
      //   137: astore_3
      //   138: aload #5
      //   140: aload_0
      //   141: invokeinterface hasNext : (Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
      //   146: astore #7
      //   148: aload #7
      //   150: astore_1
      //   151: aload #7
      //   153: aload #8
      //   155: if_acmpne -> 161
      //   158: aload #8
      //   160: areturn
      //   161: aload #4
      //   163: astore_3
      //   164: aload_1
      //   165: checkcast java/lang/Boolean
      //   168: invokevirtual booleanValue : ()Z
      //   171: ifeq -> 195
      //   174: aload #4
      //   176: astore_3
      //   177: aload #6
      //   179: aload #5
      //   181: invokeinterface next : ()Ljava/lang/Object;
      //   186: checkcast java/lang/String
      //   189: invokestatic access$processLogMessage : (Lcom/king/logx/logger/FileLogger;Ljava/lang/String;)V
      //   192: goto -> 100
      //   195: aload #4
      //   197: astore_3
      //   198: getstatic kotlin/Unit.INSTANCE : Lkotlin/Unit;
      //   201: astore_1
      //   202: aload #4
      //   204: aconst_null
      //   205: invokestatic cancelConsumed : (Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/lang/Throwable;)V
      //   208: getstatic kotlin/Unit.INSTANCE : Lkotlin/Unit;
      //   211: areturn
      //   212: astore #4
      //   214: aload #4
      //   216: athrow
      //   217: astore_1
      //   218: aload_3
      //   219: aload #4
      //   221: invokestatic cancelConsumed : (Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/lang/Throwable;)V
      //   224: aload_1
      //   225: athrow
      // Exception table:
      //   from	to	target	type
      //   49	53	212	finally
      //   91	100	212	finally
      //   103	109	212	finally
      //   112	118	212	finally
      //   121	127	212	finally
      //   130	135	212	finally
      //   138	148	212	finally
      //   164	174	212	finally
      //   177	192	212	finally
      //   198	202	212	finally
      //   214	217	217	finally
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\FileLogger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */