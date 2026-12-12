package com.king.logx.logger.config;

import com.king.logx.logger.LogFormat;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\b\b\026\030\000 \f2\0020\001:\002\013\fB\027\b\004\022\006\020\002\032\0020\003\022\006\020\004\032\0020\005¢\006\002\020\006R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\007\020\bR\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\t\020\n¨\006\r"}, d2 = {"Lcom/king/logx/logger/config/LoggerConfig;", "", "logFormat", "Lcom/king/logx/logger/LogFormat;", "methodOffset", "", "(Lcom/king/logx/logger/LogFormat;I)V", "getLogFormat", "()Lcom/king/logx/logger/LogFormat;", "getMethodOffset", "()I", "Builder", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class LoggerConfig {
  public static final Companion Companion = new Companion(null);
  
  private final LogFormat logFormat;
  
  private final int methodOffset;
  
  protected LoggerConfig(LogFormat paramLogFormat, int paramInt) {
    this.logFormat = paramLogFormat;
    this.methodOffset = paramInt;
  }
  
  public final LogFormat getLogFormat() {
    return this.logFormat;
  }
  
  public final int getMethodOffset() {
    return this.methodOffset;
  }
  
  @Metadata(d1 = {"\000\"\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\b\n\002\b\006\n\002\030\002\n\000\b\026\030\0002\0020\001B\005¢\006\002\020\002J\b\020\020\032\0020\021H\026J\020\020\b\032\0020\0002\006\020\005\032\0020\004H\026J\020\020\016\032\0020\0002\006\020\013\032\0020\nH\026R$\020\005\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR$\020\013\032\0020\n2\006\020\003\032\0020\n@FX\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017¨\006\022"}, d2 = {"Lcom/king/logx/logger/config/LoggerConfig$Builder;", "", "()V", "<set-?>", "Lcom/king/logx/logger/LogFormat;", "logFormat", "getLogFormat", "()Lcom/king/logx/logger/LogFormat;", "setLogFormat", "(Lcom/king/logx/logger/LogFormat;)V", "", "methodOffset", "getMethodOffset", "()I", "setMethodOffset", "(I)V", "build", "Lcom/king/logx/logger/config/LoggerConfig;", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static class Builder {
    private LogFormat logFormat = LogFormat.PRETTY;
    
    private int methodOffset;
    
    public LoggerConfig build() {
      return new LoggerConfig(this.logFormat, this.methodOffset);
    }
    
    public final LogFormat getLogFormat() {
      return this.logFormat;
    }
    
    public final int getMethodOffset() {
      return this.methodOffset;
    }
    
    public Builder setLogFormat(LogFormat param1LogFormat) {
      Intrinsics.checkNotNullParameter(param1LogFormat, "logFormat");
      this.logFormat = param1LogFormat;
      return this;
    }
    
    public Builder setMethodOffset(int param1Int) {
      this.methodOffset = param1Int;
      return this;
    }
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\020\002\n\002\030\002\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J'\020\003\032\0020\0042\031\b\002\020\005\032\023\022\004\022\0020\007\022\004\022\0020\b0\006¢\006\002\b\tH\bø\001\000\002\007\n\005\b20\001¨\006\n"}, d2 = {"Lcom/king/logx/logger/config/LoggerConfig$Companion;", "", "()V", "build", "Lcom/king/logx/logger/config/LoggerConfig;", "block", "Lkotlin/Function1;", "Lcom/king/logx/logger/config/LoggerConfig$Builder;", "", "Lkotlin/ExtensionFunctionType;", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/LoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
    public static final class LoggerConfig$Companion$build$1 extends Lambda implements Function1<LoggerConfig.Builder, Unit> {
      public static final LoggerConfig$Companion$build$1 INSTANCE = new LoggerConfig$Companion$build$1();
      
      public LoggerConfig$Companion$build$1() {
        super(1);
      }
      
      public final void invoke(LoggerConfig.Builder param2Builder) {
        Intrinsics.checkNotNullParameter(param2Builder, "$this$null");
      }
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/LoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
  public static final class LoggerConfig$Companion$build$1 extends Lambda implements Function1<Builder, Unit> {
    public static final LoggerConfig$Companion$build$1 INSTANCE = new LoggerConfig$Companion$build$1();
    
    public LoggerConfig$Companion$build$1() {
      super(1);
    }
    
    public final void invoke(LoggerConfig.Builder param1Builder) {
      Intrinsics.checkNotNullParameter(param1Builder, "$this$null");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\config\LoggerConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */