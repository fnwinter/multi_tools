package com.king.logx.logger.config;

import com.king.logx.logger.LogFormat;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\020\t\n\000\n\002\020\b\n\000\n\002\020\016\n\002\b\006\n\002\030\002\n\002\b\024\b\026\030\000 #2\0020\001:\002\"#Bo\b\004\022\006\020\002\032\0020\003\022\006\020\004\032\0020\005\022\006\020\006\032\0020\007\022\006\020\b\032\0020\t\022\006\020\n\032\0020\t\022\006\020\013\032\0020\t\022\006\020\f\032\0020\t\022\006\020\r\032\0020\t\022\006\020\016\032\0020\005\022\006\020\017\032\0020\020\022\006\020\021\032\0020\003\022\006\020\022\032\0020\007\022\006\020\023\032\0020\007¢\006\002\020\024R\021\020\n\032\0020\t¢\006\b\n\000\032\004\b\025\020\026R\021\020\013\032\0020\t¢\006\b\n\000\032\004\b\027\020\026R\021\020\b\032\0020\t¢\006\b\n\000\032\004\b\030\020\026R\021\020\f\032\0020\t¢\006\b\n\000\032\004\b\031\020\026R\021\020\r\032\0020\t¢\006\b\n\000\032\004\b\032\020\026R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\033\020\034R\021\020\006\032\0020\007¢\006\b\n\000\032\004\b\035\020\036R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\037\020 R\021\020\016\032\0020\005¢\006\b\n\000\032\004\b!\020 ¨\006$"}, d2 = {"Lcom/king/logx/logger/config/FileLoggerConfig;", "Lcom/king/logx/logger/config/DefaultLoggerConfig;", "logToLogcat", "", "maxFileSize", "", "maxFileCount", "", "filePrefix", "", "fileExtension", "fileNameFormatPattern", "logDateFormatPattern", "logDir", "reuseThresholdMillis", "logFormat", "Lcom/king/logx/logger/LogFormat;", "showThreadInfo", "methodCount", "methodOffset", "(ZJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/king/logx/logger/LogFormat;ZII)V", "getFileExtension", "()Ljava/lang/String;", "getFileNameFormatPattern", "getFilePrefix", "getLogDateFormatPattern", "getLogDir", "getLogToLogcat", "()Z", "getMaxFileCount", "()I", "getMaxFileSize", "()J", "getReuseThresholdMillis", "Builder", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class FileLoggerConfig extends DefaultLoggerConfig {
  public static final Companion Companion = new Companion(null);
  
  private static final String LOG_DATE_FORMAT_PATTERN = "yyyy-MM-dd HH:mm:ss.SSS";
  
  private static final String LOG_FILENAME_FORMAT_PATTERN = "yyyyMMdd_HHmmss";
  
  private final String fileExtension;
  
  private final String fileNameFormatPattern;
  
  private final String filePrefix;
  
  private final String logDateFormatPattern;
  
  private final String logDir;
  
  private final boolean logToLogcat;
  
  private final int maxFileCount;
  
  private final long maxFileSize;
  
  private final long reuseThresholdMillis;
  
  protected FileLoggerConfig(boolean paramBoolean1, long paramLong1, int paramInt1, String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, long paramLong2, LogFormat paramLogFormat, boolean paramBoolean2, int paramInt2, int paramInt3) {
    super(paramLogFormat, paramBoolean2, paramInt2, paramInt3);
    this.logToLogcat = paramBoolean1;
    this.maxFileSize = paramLong1;
    this.maxFileCount = paramInt1;
    this.filePrefix = paramString1;
    this.fileExtension = paramString2;
    this.fileNameFormatPattern = paramString3;
    this.logDateFormatPattern = paramString4;
    this.logDir = paramString5;
    this.reuseThresholdMillis = paramLong2;
  }
  
  public final String getFileExtension() {
    return this.fileExtension;
  }
  
  public final String getFileNameFormatPattern() {
    return this.fileNameFormatPattern;
  }
  
  public final String getFilePrefix() {
    return this.filePrefix;
  }
  
  public final String getLogDateFormatPattern() {
    return this.logDateFormatPattern;
  }
  
  public final String getLogDir() {
    return this.logDir;
  }
  
  public final boolean getLogToLogcat() {
    return this.logToLogcat;
  }
  
  public final int getMaxFileCount() {
    return this.maxFileCount;
  }
  
  public final long getMaxFileSize() {
    return this.maxFileSize;
  }
  
  public final long getReuseThresholdMillis() {
    return this.reuseThresholdMillis;
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\016\n\002\b\021\n\002\020\013\n\002\b\005\n\002\020\b\n\002\b\005\n\002\020\t\n\002\b\t\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\007\b\026\030\0002\0020\001B\005¢\006\002\020\002J\b\020+\032\0020,H\026J\020\020\b\032\0020\0002\006\020\005\032\0020\004H\026J\020\020\f\032\0020\0002\006\020-\032\0020\004H\026J\020\020\017\032\0020\0002\006\020\r\032\0020\004H\026J\020\020\022\032\0020\0002\006\020-\032\0020\004H\026J\020\020\025\032\0020\0002\006\020\023\032\0020\004H\026J\020\020.\032\0020\0002\006\020/\032\00200H\026J\020\020\032\032\0020\0002\006\020\027\032\0020\026H\026J\020\020 \032\0020\0002\006\020\035\032\0020\034H\026J\020\020&\032\0020\0002\006\020#\032\0020\"H\026J\020\0201\032\0020\0002\006\0202\032\0020\034H\026J\020\0203\032\0020\0002\006\0204\032\0020\034H\026J\020\020*\032\0020\0002\006\020(\032\0020\"H\026J\020\0205\032\0020\0002\006\0206\032\0020\026H\026R$\020\005\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR$\020\n\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\013\020\007\"\004\b\f\020\tR$\020\r\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\016\020\007\"\004\b\017\020\tR$\020\020\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\021\020\007\"\004\b\022\020\tR$\020\023\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\024\020\007\"\004\b\025\020\tR$\020\027\032\0020\0262\006\020\003\032\0020\026@FX\016¢\006\016\n\000\032\004\b\030\020\031\"\004\b\032\020\033R$\020\035\032\0020\0342\006\020\003\032\0020\034@FX\016¢\006\016\n\000\032\004\b\036\020\037\"\004\b \020!R$\020#\032\0020\"2\006\020\003\032\0020\"@FX\016¢\006\016\n\000\032\004\b$\020%\"\004\b&\020'R$\020(\032\0020\"2\006\020\003\032\0020\"@FX\016¢\006\016\n\000\032\004\b)\020%\"\004\b*\020'¨\0067"}, d2 = {"Lcom/king/logx/logger/config/FileLoggerConfig$Builder;", "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;", "()V", "<set-?>", "", "fileExtension", "getFileExtension", "()Ljava/lang/String;", "setFileExtension", "(Ljava/lang/String;)V", "fileNameFormatPattern", "getFileNameFormatPattern", "setFileNameFormatPattern", "filePrefix", "getFilePrefix", "setFilePrefix", "logDateFormatPattern", "getLogDateFormatPattern", "setLogDateFormatPattern", "logDir", "getLogDir", "setLogDir", "", "logToLogcat", "getLogToLogcat", "()Z", "setLogToLogcat", "(Z)V", "", "maxFileCount", "getMaxFileCount", "()I", "setMaxFileCount", "(I)V", "", "maxFileSize", "getMaxFileSize", "()J", "setMaxFileSize", "(J)V", "reuseThresholdMillis", "getReuseThresholdMillis", "setReuseThresholdMillis", "build", "Lcom/king/logx/logger/config/FileLoggerConfig;", "formatPattern", "setLogFormat", "logFormat", "Lcom/king/logx/logger/LogFormat;", "setMethodCount", "methodCount", "setMethodOffset", "methodOffset", "setShowThreadInfo", "showThreadInfo", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static class Builder extends DefaultLoggerConfig.Builder {
    private String fileExtension = ".log";
    
    private String fileNameFormatPattern = "yyyyMMdd_HHmmss";
    
    private String filePrefix = "logx_";
    
    private String logDateFormatPattern = "yyyy-MM-dd HH:mm:ss.SSS";
    
    private String logDir = "logs";
    
    private boolean logToLogcat;
    
    private int maxFileCount = 10;
    
    private long maxFileSize = 2097152L;
    
    private long reuseThresholdMillis = TimeUnit.HOURS.toMillis(1L);
    
    public FileLoggerConfig build() {
      return new FileLoggerConfig(this.logToLogcat, this.maxFileSize, this.maxFileCount, this.filePrefix, this.fileExtension, this.fileNameFormatPattern, this.logDateFormatPattern, this.logDir, this.reuseThresholdMillis, getLogFormat(), getShowThreadInfo(), getMethodCount(), getMethodOffset());
    }
    
    public final String getFileExtension() {
      return this.fileExtension;
    }
    
    public final String getFileNameFormatPattern() {
      return this.fileNameFormatPattern;
    }
    
    public final String getFilePrefix() {
      return this.filePrefix;
    }
    
    public final String getLogDateFormatPattern() {
      return this.logDateFormatPattern;
    }
    
    public final String getLogDir() {
      return this.logDir;
    }
    
    public final boolean getLogToLogcat() {
      return this.logToLogcat;
    }
    
    public final int getMaxFileCount() {
      return this.maxFileCount;
    }
    
    public final long getMaxFileSize() {
      return this.maxFileSize;
    }
    
    public final long getReuseThresholdMillis() {
      return this.reuseThresholdMillis;
    }
    
    public Builder setFileExtension(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "fileExtension");
      this.fileExtension = param1String;
      return this;
    }
    
    public Builder setFileNameFormatPattern(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "formatPattern");
      this.fileNameFormatPattern = param1String;
      return this;
    }
    
    public Builder setFilePrefix(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "filePrefix");
      this.filePrefix = param1String;
      return this;
    }
    
    public Builder setLogDateFormatPattern(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "formatPattern");
      this.logDateFormatPattern = param1String;
      return this;
    }
    
    public Builder setLogDir(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "logDir");
      this.logDir = param1String;
      return this;
    }
    
    public Builder setLogFormat(LogFormat param1LogFormat) {
      Intrinsics.checkNotNullParameter(param1LogFormat, "logFormat");
      super.setLogFormat(param1LogFormat);
      return this;
    }
    
    public Builder setLogToLogcat(boolean param1Boolean) {
      this.logToLogcat = param1Boolean;
      return this;
    }
    
    public Builder setMaxFileCount(int param1Int) {
      this.maxFileCount = param1Int;
      return this;
    }
    
    public Builder setMaxFileSize(long param1Long) {
      this.maxFileSize = param1Long;
      return this;
    }
    
    public Builder setMethodCount(int param1Int) {
      super.setMethodCount(param1Int);
      return this;
    }
    
    public Builder setMethodOffset(int param1Int) {
      super.setMethodOffset(param1Int);
      return this;
    }
    
    public Builder setReuseThresholdMillis(long param1Long) {
      this.reuseThresholdMillis = param1Long;
      return this;
    }
    
    public Builder setShowThreadInfo(boolean param1Boolean) {
      super.setShowThreadInfo(param1Boolean);
      return this;
    }
  }
  
  @Metadata(d1 = {"\000,\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\016\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\020\002\n\002\030\002\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J'\020\006\032\0020\0072\031\b\002\020\b\032\023\022\004\022\0020\n\022\004\022\0020\0130\t¢\006\002\b\fH\bø\001\000R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000\002\007\n\005\b20\001¨\006\r"}, d2 = {"Lcom/king/logx/logger/config/FileLoggerConfig$Companion;", "", "()V", "LOG_DATE_FORMAT_PATTERN", "", "LOG_FILENAME_FORMAT_PATTERN", "build", "Lcom/king/logx/logger/config/FileLoggerConfig;", "block", "Lkotlin/Function1;", "Lcom/king/logx/logger/config/FileLoggerConfig$Builder;", "", "Lkotlin/ExtensionFunctionType;", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/FileLoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
    public static final class FileLoggerConfig$Companion$build$1 extends Lambda implements Function1<FileLoggerConfig.Builder, Unit> {
      public static final FileLoggerConfig$Companion$build$1 INSTANCE = new FileLoggerConfig$Companion$build$1();
      
      public FileLoggerConfig$Companion$build$1() {
        super(1);
      }
      
      public final void invoke(FileLoggerConfig.Builder param2Builder) {
        Intrinsics.checkNotNullParameter(param2Builder, "$this$null");
      }
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/FileLoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
  public static final class FileLoggerConfig$Companion$build$1 extends Lambda implements Function1<Builder, Unit> {
    public static final FileLoggerConfig$Companion$build$1 INSTANCE = new FileLoggerConfig$Companion$build$1();
    
    public FileLoggerConfig$Companion$build$1() {
      super(1);
    }
    
    public final void invoke(FileLoggerConfig.Builder param1Builder) {
      Intrinsics.checkNotNullParameter(param1Builder, "$this$null");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\config\FileLoggerConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */