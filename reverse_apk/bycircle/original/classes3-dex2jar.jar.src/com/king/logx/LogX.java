package com.king.logx;

import com.king.logx.logger.CompositeLogger;
import com.king.logx.logger.DefaultLogger;
import com.king.logx.logger.ILogger;
import com.king.logx.logger.LogFormat;
import com.king.logx.logger.Logger;
import java.util.Arrays;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.SetsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\000\n\002\b\003\030\000 \0032\0020\001:\001\003B\007\b\002¢\006\002\020\002¨\006\004"}, d2 = {"Lcom/king/logx/LogX;", "", "()V", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class LogX {
  public static final int ASSERT = 7;
  
  public static final Companion Companion = new Companion(null);
  
  public static final int DEBUG = 3;
  
  public static final int ERROR = 6;
  
  public static final int INFO = 4;
  
  public static final int VERBOSE = 2;
  
  public static final int WARN = 5;
  
  private static final Set<String> internalIgnore;
  
  private static boolean isDebug = true;
  
  private static Logger logger;
  
  static {
    String str3 = LogX.class.getName();
    Intrinsics.checkNotNullExpressionValue(str3, "LogX::class.java.name");
    String str4 = Companion.class.getName();
    Intrinsics.checkNotNullExpressionValue(str4, "Companion::class.java.name");
    String str1 = DefaultLogger.class.getName();
    Intrinsics.checkNotNullExpressionValue(str1, "DefaultLogger::class.java.name");
    String str2 = CompositeLogger.class.getName();
    Intrinsics.checkNotNullExpressionValue(str2, "CompositeLogger::class.java.name");
    String str6 = Logger.class.getName();
    Intrinsics.checkNotNullExpressionValue(str6, "Logger::class.java.name");
    String str5 = ILogger.class.getName();
    Intrinsics.checkNotNullExpressionValue(str5, "ILogger::class.java.name");
    internalIgnore = SetsKt.setOf((Object[])new String[] { str3, str4, str1, str2, str6, str5 });
    logger = (Logger)new DefaultLogger(null, 1, null);
  }
  
  private LogX() {
    throw new AssertionError();
  }
  
  @JvmStatic
  public static void d(String paramString, Object... paramVarArgs) {
    Companion.d(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void d(Throwable paramThrowable) {
    Companion.d(paramThrowable);
  }
  
  @JvmStatic
  public static void d(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.d(paramThrowable, paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void e(String paramString, Object... paramVarArgs) {
    Companion.e(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void e(Throwable paramThrowable) {
    Companion.e(paramThrowable);
  }
  
  @JvmStatic
  public static void e(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.e(paramThrowable, paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static ILogger format(LogFormat paramLogFormat) {
    return Companion.format(paramLogFormat);
  }
  
  @JvmStatic
  public static void i(String paramString, Object... paramVarArgs) {
    Companion.i(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void i(Throwable paramThrowable) {
    Companion.i(paramThrowable);
  }
  
  @JvmStatic
  public static void i(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.i(paramThrowable, paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void log(int paramInt, String paramString) {
    Companion.log(paramInt, paramString);
  }
  
  @JvmStatic
  public static void log(int paramInt, Throwable paramThrowable) {
    Companion.log(paramInt, paramThrowable);
  }
  
  @JvmStatic
  public static void log(int paramInt, Throwable paramThrowable, String paramString) {
    Companion.log(paramInt, paramThrowable, paramString);
  }
  
  @JvmStatic
  public static ILogger offset(int paramInt) {
    return Companion.offset(paramInt);
  }
  
  @JvmStatic
  public static final void setLogger(Logger paramLogger) {
    Companion.setLogger(paramLogger);
  }
  
  @JvmStatic
  public static ILogger tag(String paramString) {
    return Companion.tag(paramString);
  }
  
  @JvmStatic
  public static void v(String paramString, Object... paramVarArgs) {
    Companion.v(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void v(Throwable paramThrowable) {
    Companion.v(paramThrowable);
  }
  
  @JvmStatic
  public static void v(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.v(paramThrowable, paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void w(String paramString, Object... paramVarArgs) {
    Companion.w(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void w(Throwable paramThrowable) {
    Companion.w(paramThrowable);
  }
  
  @JvmStatic
  public static void w(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.w(paramThrowable, paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void wtf(String paramString, Object... paramVarArgs) {
    Companion.wtf(paramString, paramVarArgs);
  }
  
  @JvmStatic
  public static void wtf(Throwable paramThrowable) {
    Companion.wtf(paramThrowable);
  }
  
  @JvmStatic
  public static void wtf(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Companion.wtf(paramThrowable, paramString, paramVarArgs);
  }
  
  @Metadata(d1 = {"\000T\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\006\n\002\020\"\n\002\020\016\n\002\b\003\n\002\020\013\n\002\b\005\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\002\n\002\020\021\n\002\020\000\n\002\b\002\n\002\020\003\n\002\b\004\n\002\030\002\n\002\b\013\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J/\020\030\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020\030\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020\030\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!J/\020\"\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020\"\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020\"\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!J\020\020#\032\0020\0012\006\020$\032\0020%H\027J/\020&\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020&\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020&\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!J\032\020'\032\0020\0312\006\020(\032\0020\0042\b\020\032\032\004\030\0010\fH\027J\032\020'\032\0020\0312\006\020(\032\0020\0042\b\020\037\032\004\030\0010 H\027J$\020'\032\0020\0312\006\020(\032\0020\0042\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\fH\027J\020\020)\032\0020\0012\006\020*\032\0020\004H\027J\020\020+\032\0020\0312\006\020\025\032\0020\026H\007J\020\020,\032\0020\0012\006\020,\032\0020\fH\027J/\020-\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020-\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020-\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!J/\020.\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020.\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020.\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!J/\020/\032\0020\0312\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020\036J\022\020/\032\0020\0312\b\020\037\032\004\030\0010 H\027J9\020/\032\0020\0312\b\020\037\032\004\030\0010 2\b\020\032\032\004\030\0010\f2\026\020\033\032\f\022\b\b\001\022\004\030\0010\0350\034\"\004\030\0010\035H\027¢\006\002\020!R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000R\016\020\006\032\0020\004XT¢\006\002\n\000R\016\020\007\032\0020\004XT¢\006\002\n\000R\016\020\b\032\0020\004XT¢\006\002\n\000R\016\020\t\032\0020\004XT¢\006\002\n\000R\034\020\n\032\b\022\004\022\0020\f0\0138@X\004¢\006\b\n\000\032\004\b\r\020\016R\034\020\017\032\0020\0208@X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024R\030\020\025\032\0020\0268\002@\002X\016¢\006\b\n\000\022\004\b\027\020\002¨\0060"}, d2 = {"Lcom/king/logx/LogX$Companion;", "Lcom/king/logx/logger/ILogger;", "()V", "ASSERT", "", "DEBUG", "ERROR", "INFO", "VERBOSE", "WARN", "internalIgnore", "", "", "getInternalIgnore$logx_release", "()Ljava/util/Set;", "isDebug", "", "isDebug$logx_release", "()Z", "setDebug$logx_release", "(Z)V", "logger", "Lcom/king/logx/logger/Logger;", "getLogger$annotations", "d", "", "message", "args", "", "", "(Ljava/lang/String;[Ljava/lang/Object;)V", "t", "", "(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V", "e", "format", "logFormat", "Lcom/king/logx/logger/LogFormat;", "i", "log", "priority", "offset", "methodOffset", "setLogger", "tag", "v", "w", "wtf", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion implements ILogger {
    private Companion() {}
    
    @JvmStatic
    public void d(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.d(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void d(Throwable param1Throwable) {
      LogX.logger.d(param1Throwable);
    }
    
    @JvmStatic
    public void d(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.d(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void e(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.e(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void e(Throwable param1Throwable) {
      LogX.logger.e(param1Throwable);
    }
    
    @JvmStatic
    public void e(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.e(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public ILogger format(LogFormat param1LogFormat) {
      Intrinsics.checkNotNullParameter(param1LogFormat, "logFormat");
      LogX.logger.format(param1LogFormat);
      return this;
    }
    
    @JvmStatic
    public void i(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.i(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void i(Throwable param1Throwable) {
      LogX.logger.i(param1Throwable);
    }
    
    @JvmStatic
    public void i(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.i(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void log(int param1Int, String param1String) {
      LogX.logger.log(param1Int, param1String);
    }
    
    @JvmStatic
    public void log(int param1Int, Throwable param1Throwable) {
      LogX.logger.log(param1Int, param1Throwable);
    }
    
    @JvmStatic
    public void log(int param1Int, Throwable param1Throwable, String param1String) {
      LogX.logger.log(param1Int, param1Throwable, param1String);
    }
    
    @JvmStatic
    public ILogger offset(int param1Int) {
      LogX.logger.offset(param1Int);
      return this;
    }
    
    public final void setDebug$logx_release(boolean param1Boolean) {
      LogX.isDebug = param1Boolean;
    }
    
    @JvmStatic
    public final void setLogger(Logger param1Logger) {
      Intrinsics.checkNotNullParameter(param1Logger, "logger");
      LogX.logger = param1Logger;
    }
    
    @JvmStatic
    public ILogger tag(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "tag");
      LogX.logger.tag(param1String);
      return this;
    }
    
    @JvmStatic
    public void v(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.v(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void v(Throwable param1Throwable) {
      LogX.logger.v(param1Throwable);
    }
    
    @JvmStatic
    public void v(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.v(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void w(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.w(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void w(Throwable param1Throwable) {
      LogX.logger.w(param1Throwable);
    }
    
    @JvmStatic
    public void w(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.w(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void wtf(String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.wtf(param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
    
    @JvmStatic
    public void wtf(Throwable param1Throwable) {
      LogX.logger.wtf(param1Throwable);
    }
    
    @JvmStatic
    public void wtf(Throwable param1Throwable, String param1String, Object... param1VarArgs) {
      Intrinsics.checkNotNullParameter(param1VarArgs, "args");
      LogX.logger.wtf(param1Throwable, param1String, Arrays.copyOf(param1VarArgs, param1VarArgs.length));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\LogX.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */