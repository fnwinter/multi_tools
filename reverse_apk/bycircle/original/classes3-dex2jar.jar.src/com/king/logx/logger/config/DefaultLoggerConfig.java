package com.king.logx.logger.config;

import com.king.logx.logger.LogFormat;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000\036\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\013\n\000\n\002\020\b\n\002\b\t\b\026\030\000 \0172\0020\001:\002\016\017B'\b\004\022\006\020\002\032\0020\003\022\006\020\004\032\0020\005\022\006\020\006\032\0020\007\022\006\020\b\032\0020\007¢\006\002\020\tR\021\020\006\032\0020\007¢\006\b\n\000\032\004\b\n\020\013R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\f\020\r¨\006\020"}, d2 = {"Lcom/king/logx/logger/config/DefaultLoggerConfig;", "Lcom/king/logx/logger/config/LoggerConfig;", "logFormat", "Lcom/king/logx/logger/LogFormat;", "showThreadInfo", "", "methodCount", "", "methodOffset", "(Lcom/king/logx/logger/LogFormat;ZII)V", "getMethodCount", "()I", "getShowThreadInfo", "()Z", "Builder", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class DefaultLoggerConfig extends LoggerConfig {
  public static final Companion Companion = new Companion(null);
  
  private final int methodCount;
  
  private final boolean showThreadInfo;
  
  protected DefaultLoggerConfig(LogFormat paramLogFormat, boolean paramBoolean, int paramInt1, int paramInt2) {
    super(paramLogFormat, paramInt2);
    this.showThreadInfo = paramBoolean;
    this.methodCount = paramInt1;
  }
  
  public final int getMethodCount() {
    return this.methodCount;
  }
  
  public final boolean getShowThreadInfo() {
    return this.showThreadInfo;
  }
  
  @Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\005\n\002\020\013\n\002\b\006\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\b\026\030\0002\0020\001B\005¢\006\002\020\002J\b\020\020\032\0020\021H\026J\020\020\022\032\0020\0002\006\020\023\032\0020\024H\026J\020\020\b\032\0020\0002\006\020\005\032\0020\004H\026J\020\020\025\032\0020\0002\006\020\026\032\0020\004H\026J\020\020\016\032\0020\0002\006\020\013\032\0020\nH\026R$\020\005\032\0020\0042\006\020\003\032\0020\004@FX\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR$\020\013\032\0020\n2\006\020\003\032\0020\n@FX\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017¨\006\027"}, d2 = {"Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;", "Lcom/king/logx/logger/config/LoggerConfig$Builder;", "()V", "<set-?>", "", "methodCount", "getMethodCount", "()I", "setMethodCount", "(I)V", "", "showThreadInfo", "getShowThreadInfo", "()Z", "setShowThreadInfo", "(Z)V", "build", "Lcom/king/logx/logger/config/DefaultLoggerConfig;", "setLogFormat", "logFormat", "Lcom/king/logx/logger/LogFormat;", "setMethodOffset", "methodOffset", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static class Builder extends LoggerConfig.Builder {
    private int methodCount = 2;
    
    private boolean showThreadInfo = true;
    
    public DefaultLoggerConfig build() {
      return new DefaultLoggerConfig(getLogFormat(), this.showThreadInfo, this.methodCount, getMethodOffset());
    }
    
    public final int getMethodCount() {
      return this.methodCount;
    }
    
    public final boolean getShowThreadInfo() {
      return this.showThreadInfo;
    }
    
    public Builder setLogFormat(LogFormat param1LogFormat) {
      Intrinsics.checkNotNullParameter(param1LogFormat, "logFormat");
      super.setLogFormat(param1LogFormat);
      return this;
    }
    
    public Builder setMethodCount(int param1Int) {
      this.methodCount = param1Int;
      return this;
    }
    
    public Builder setMethodOffset(int param1Int) {
      super.setMethodOffset(param1Int);
      return this;
    }
    
    public Builder setShowThreadInfo(boolean param1Boolean) {
      this.showThreadInfo = param1Boolean;
      return this;
    }
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\020\002\n\002\030\002\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J'\020\003\032\0020\0042\031\b\002\020\005\032\023\022\004\022\0020\007\022\004\022\0020\b0\006¢\006\002\b\tH\bø\001\000\002\007\n\005\b20\001¨\006\n"}, d2 = {"Lcom/king/logx/logger/config/DefaultLoggerConfig$Companion;", "", "()V", "build", "Lcom/king/logx/logger/config/DefaultLoggerConfig;", "block", "Lkotlin/Function1;", "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;", "", "Lkotlin/ExtensionFunctionType;", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
    public static final class DefaultLoggerConfig$Companion$build$1 extends Lambda implements Function1<DefaultLoggerConfig.Builder, Unit> {
      public static final DefaultLoggerConfig$Companion$build$1 INSTANCE = new DefaultLoggerConfig$Companion$build$1();
      
      public DefaultLoggerConfig$Companion$build$1() {
        super(1);
      }
      
      public final void invoke(DefaultLoggerConfig.Builder param2Builder) {
        Intrinsics.checkNotNullParameter(param2Builder, "$this$null");
      }
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/king/logx/logger/config/DefaultLoggerConfig$Builder;", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 176)
  public static final class DefaultLoggerConfig$Companion$build$1 extends Lambda implements Function1<Builder, Unit> {
    public static final DefaultLoggerConfig$Companion$build$1 INSTANCE = new DefaultLoggerConfig$Companion$build$1();
    
    public DefaultLoggerConfig$Companion$build$1() {
      super(1);
    }
    
    public final void invoke(DefaultLoggerConfig.Builder param1Builder) {
      Intrinsics.checkNotNullParameter(param1Builder, "$this$null");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\config\DefaultLoggerConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */