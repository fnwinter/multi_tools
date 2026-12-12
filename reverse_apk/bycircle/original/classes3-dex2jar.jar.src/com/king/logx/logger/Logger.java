package com.king.logx.logger;

import com.king.logx.LogX;
import com.king.logx.logger.config.LoggerConfig;
import com.king.logx.util.Utils;
import java.util.Arrays;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\\\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\016\n\002\b\023\n\002\020\002\n\002\b\002\n\002\020\021\n\002\020\000\n\002\b\002\n\002\020\003\n\002\b\006\n\002\030\002\n\002\b\005\n\002\020\013\n\002\b\t\b&\030\000 >2\0020\001:\001>B\033\b\027\022\b\b\002\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\002\020\006B\r\022\006\020\007\032\0020\b¢\006\002\020\tJ/\020!\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\020!\032\0020\"2\b\020(\032\004\030\0010)H\026J9\020!\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*J/\020+\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\020+\032\0020\"2\b\020(\032\004\030\0010)H\026J9\020+\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*J\020\020\017\032\0020\0012\006\020\002\032\0020\003H\026J+\020,\032\004\030\0010\0162\b\020#\032\004\030\0010\0162\020\020$\032\f\022\b\b\001\022\004\030\0010&0%H\024¢\006\002\020-J\033\020.\032\0020\0052\f\020/\032\b\022\004\022\002000%H\004¢\006\002\0201J\023\0202\032\b\022\004\022\002000%H\024¢\006\002\0203J/\0204\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\0204\032\0020\"2\b\020(\032\004\030\0010)H\026J9\0204\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*J\032\0205\032\002062\006\0207\032\0020\0052\b\020\036\032\004\030\0010\016H\024J\032\0208\032\0020\"2\006\0207\032\0020\0052\b\020#\032\004\030\0010\016H\026J.\0208\032\0020\"2\006\0207\032\0020\0052\b\020\036\032\004\030\0010\0162\b\020#\032\004\030\0010\0162\b\020(\032\004\030\0010)H$J\032\0208\032\0020\"2\006\0207\032\0020\0052\b\020(\032\004\030\0010)H\026J$\0208\032\0020\"2\006\0207\032\0020\0052\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\016H\026J\020\020\034\032\0020\0012\006\020\004\032\0020\005H\026JA\0209\032\0020\"2\006\0207\032\0020\0052\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\002¢\006\002\020:J\020\020\036\032\0020\0012\006\020\036\032\0020\016H\026J/\020;\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\020;\032\0020\"2\b\020(\032\004\030\0010)H\026J9\020;\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*J/\020<\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\020<\032\0020\"2\b\020(\032\004\030\0010)H\026J9\020<\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*J/\020=\032\0020\"2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020'J\022\020=\032\0020\"2\b\020(\032\004\030\0010)H\026J9\020=\032\0020\"2\b\020(\032\004\030\0010)2\b\020#\032\004\030\0010\0162\026\020$\032\f\022\b\b\001\022\004\030\0010&0%\"\004\030\0010&H\026¢\006\002\020*R\026\020\n\032\b\022\004\022\0020\0030\0138BX\004¢\006\002\n\000R\026\020\f\032\b\022\004\022\0020\0050\0138BX\004¢\006\002\n\000R\026\020\r\032\b\022\004\022\0020\0160\0138BX\004¢\006\002\n\000R\024\020\017\032\0020\0038BX\004¢\006\006\032\004\b\020\020\021R$\020\023\032\0020\0032\006\020\022\032\0020\003@@X\016¢\006\016\n\000\032\004\b\024\020\021\"\004\b\025\020\026R$\020\027\032\0020\0052\006\020\022\032\0020\005@@X\016¢\006\016\n\000\032\004\b\030\020\031\"\004\b\032\020\033R\016\020\002\032\0020\003X\004¢\006\002\n\000R\016\020\004\032\0020\005X\004¢\006\002\n\000R\024\020\034\032\0020\0058BX\004¢\006\006\032\004\b\035\020\031R\026\020\036\032\004\030\0010\0168BX\004¢\006\006\032\004\b\037\020 ¨\006?"}, d2 = {"Lcom/king/logx/logger/Logger;", "Lcom/king/logx/logger/ILogger;", "logFormat", "Lcom/king/logx/logger/LogFormat;", "methodOffset", "", "(Lcom/king/logx/logger/LogFormat;I)V", "config", "Lcom/king/logx/logger/config/LoggerConfig;", "(Lcom/king/logx/logger/config/LoggerConfig;)V", "explicitLogFormat", "Ljava/lang/ThreadLocal;", "explicitOffset", "explicitTag", "", "format", "getFormat", "()Lcom/king/logx/logger/LogFormat;", "<set-?>", "lastLogFormat", "getLastLogFormat", "setLastLogFormat$logx_release", "(Lcom/king/logx/logger/LogFormat;)V", "lastOffset", "getLastOffset", "()I", "setLastOffset$logx_release", "(I)V", "offset", "getOffset", "tag", "getTag", "()Ljava/lang/String;", "d", "", "message", "args", "", "", "(Ljava/lang/String;[Ljava/lang/Object;)V", "t", "", "(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V", "e", "formatMessage", "(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;", "getStackOffset", "trace", "Ljava/lang/StackTraceElement;", "([Ljava/lang/StackTraceElement;)I", "getStackTrace", "()[Ljava/lang/StackTraceElement;", "i", "isLoggable", "", "priority", "log", "prepareLog", "(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V", "v", "w", "wtf", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public abstract class Logger implements ILogger {
  public static final String BOTTOM_BORDER = "└────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final char BOTTOM_LEFT_CORNER = '└';
  
  public static final Companion Companion = new Companion(null);
  
  private static final String DOUBLE_DIVIDER = "──────────────────────────────────────────────────";
  
  public static final char HORIZONTAL_LINE = '│';
  
  public static final String INDENT = "    ";
  
  public static final int MAX_LOG_BYTES = 4000;
  
  public static final String MIDDLE_BORDER = "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final char MIDDLE_CORNER = '├';
  
  public static final int MIN_STACK_OFFSET = 5;
  
  public static final int SIMPLE_LOG_MAX_CHARS = 1333;
  
  private static final String SINGLE_DIVIDER = "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  public static final String TOP_BORDER = "┌────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final char TOP_LEFT_CORNER = '┌';
  
  public static final int TRACE_LINE_CAPACITY = 128;
  
  private final ThreadLocal<LogFormat> explicitLogFormat;
  
  private final ThreadLocal<Integer> explicitOffset;
  
  private final ThreadLocal<String> explicitTag;
  
  private volatile LogFormat lastLogFormat;
  
  private volatile int lastOffset;
  
  private final LogFormat logFormat;
  
  private final int methodOffset;
  
  public Logger() {
    this(null, 0, 3, null);
  }
  
  public Logger(LogFormat paramLogFormat) {
    this(paramLogFormat, 0, 2, null);
  }
  
  public Logger(LogFormat paramLogFormat, int paramInt) {
    this(builder.build());
  }
  
  public Logger(LoggerConfig paramLoggerConfig) {
    LogFormat logFormat = paramLoggerConfig.getLogFormat();
    this.logFormat = logFormat;
    int i = paramLoggerConfig.getMethodOffset();
    this.methodOffset = i;
    this.explicitLogFormat = new ThreadLocal<>();
    this.lastLogFormat = logFormat;
    this.explicitOffset = new ThreadLocal<>();
    this.lastOffset = i;
    this.explicitTag = new ThreadLocal<>();
  }
  
  private final void prepareLog(int paramInt, Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_0
    //   4: invokespecial getOffset : ()I
    //   7: putfield lastOffset : I
    //   10: aload_0
    //   11: aload_0
    //   12: invokespecial getFormat : ()Lcom/king/logx/logger/LogFormat;
    //   15: putfield lastLogFormat : Lcom/king/logx/logger/LogFormat;
    //   18: aload_0
    //   19: invokespecial getTag : ()Ljava/lang/String;
    //   22: astore #8
    //   24: aload_0
    //   25: iload_1
    //   26: aload #8
    //   28: invokevirtual isLoggable : (ILjava/lang/String;)Z
    //   31: istore #6
    //   33: iload #6
    //   35: ifne -> 41
    //   38: aload_0
    //   39: monitorexit
    //   40: return
    //   41: aload #4
    //   43: arraylength
    //   44: ifne -> 53
    //   47: iconst_1
    //   48: istore #5
    //   50: goto -> 56
    //   53: iconst_0
    //   54: istore #5
    //   56: aload_3
    //   57: astore #7
    //   59: iload #5
    //   61: ifne -> 73
    //   64: aload_0
    //   65: aload_3
    //   66: aload #4
    //   68: invokevirtual formatMessage : (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   71: astore #7
    //   73: aload_0
    //   74: iload_1
    //   75: aload #8
    //   77: aload #7
    //   79: aload_2
    //   80: invokevirtual log : (ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    //   83: aload_0
    //   84: monitorexit
    //   85: return
    //   86: astore_2
    //   87: aload_0
    //   88: monitorexit
    //   89: aload_2
    //   90: athrow
    // Exception table:
    //   from	to	target	type
    //   2	33	86	finally
    //   41	47	86	finally
    //   64	73	86	finally
    //   73	83	86	finally
    //   87	89	86	finally
  }
  
  public void d(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(3, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void d(Throwable paramThrowable) {
    prepareLog(3, paramThrowable, null, new Object[0]);
  }
  
  public void d(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(3, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void e(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(6, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void e(Throwable paramThrowable) {
    prepareLog(6, paramThrowable, null, new Object[0]);
  }
  
  public void e(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(6, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public ILogger format(LogFormat paramLogFormat) {
    Intrinsics.checkNotNullParameter(paramLogFormat, "logFormat");
    this.explicitLogFormat.set(paramLogFormat);
    return this;
  }
  
  protected String formatMessage(String paramString, Object[] paramArrayOfObject) {
    Intrinsics.checkNotNullParameter(paramArrayOfObject, "args");
    if (paramString != null) {
      paramArrayOfObject = Arrays.copyOf(paramArrayOfObject, paramArrayOfObject.length);
      paramString = String.format(paramString, Arrays.copyOf(paramArrayOfObject, paramArrayOfObject.length));
      Intrinsics.checkNotNullExpressionValue(paramString, "format(this, *args)");
    } else {
      paramString = null;
    } 
    return paramString;
  }
  
  public final LogFormat getLastLogFormat() {
    return this.lastLogFormat;
  }
  
  public final int getLastOffset() {
    return this.lastOffset;
  }
  
  protected final int getStackOffset(StackTraceElement[] paramArrayOfStackTraceElement) {
    Intrinsics.checkNotNullParameter(paramArrayOfStackTraceElement, "trace");
    int i = paramArrayOfStackTraceElement.length;
    for (byte b = 5; b < i; b++) {
      if (!LogX.Companion.getInternalIgnore$logx_release().contains(paramArrayOfStackTraceElement[b].getClassName()))
        return b; 
    } 
    return 0;
  }
  
  protected StackTraceElement[] getStackTrace() {
    StackTraceElement[] arrayOfStackTraceElement = (new Throwable()).getStackTrace();
    Intrinsics.checkNotNullExpressionValue(arrayOfStackTraceElement, "Throwable().stackTrace");
    return arrayOfStackTraceElement;
  }
  
  public void i(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(4, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void i(Throwable paramThrowable) {
    prepareLog(4, paramThrowable, null, new Object[0]);
  }
  
  public void i(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(4, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  protected boolean isLoggable(int paramInt, String paramString) {
    return LogX.Companion.isDebug$logx_release();
  }
  
  public void log(int paramInt, String paramString) {
    prepareLog(paramInt, null, paramString, new Object[0]);
  }
  
  protected abstract void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable);
  
  public void log(int paramInt, Throwable paramThrowable) {
    prepareLog(paramInt, paramThrowable, null, new Object[0]);
  }
  
  public void log(int paramInt, Throwable paramThrowable, String paramString) {
    prepareLog(paramInt, paramThrowable, paramString, new Object[0]);
  }
  
  public ILogger offset(int paramInt) {
    this.explicitOffset.set(Integer.valueOf(paramInt));
    return this;
  }
  
  public final void setLastLogFormat$logx_release(LogFormat paramLogFormat) {
    Intrinsics.checkNotNullParameter(paramLogFormat, "<set-?>");
    this.lastLogFormat = paramLogFormat;
  }
  
  public final void setLastOffset$logx_release(int paramInt) {
    this.lastOffset = paramInt;
  }
  
  public ILogger tag(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "tag");
    this.explicitTag.set(paramString);
    return this;
  }
  
  public void v(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(2, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void v(Throwable paramThrowable) {
    prepareLog(2, paramThrowable, null, new Object[0]);
  }
  
  public void v(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(2, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void w(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(5, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void w(Throwable paramThrowable) {
    prepareLog(5, paramThrowable, null, new Object[0]);
  }
  
  public void w(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(5, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void wtf(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(7, null, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  public void wtf(Throwable paramThrowable) {
    prepareLog(7, paramThrowable, null, new Object[0]);
  }
  
  public void wtf(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    prepareLog(7, paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
  }
  
  @Metadata(d1 = {"\000\"\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\016\n\000\n\002\020\f\n\002\b\004\n\002\020\b\n\002\b\t\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\006XT¢\006\002\n\000R\016\020\007\032\0020\004XT¢\006\002\n\000R\016\020\b\032\0020\006XT¢\006\002\n\000R\016\020\t\032\0020\004XT¢\006\002\n\000R\016\020\n\032\0020\013XT¢\006\002\n\000R\016\020\f\032\0020\004XT¢\006\002\n\000R\016\020\r\032\0020\006XT¢\006\002\n\000R\016\020\016\032\0020\013XT¢\006\002\n\000R\016\020\017\032\0020\013XT¢\006\002\n\000R\016\020\020\032\0020\004XT¢\006\002\n\000R\016\020\021\032\0020\004XT¢\006\002\n\000R\016\020\022\032\0020\006XT¢\006\002\n\000R\016\020\023\032\0020\013XT¢\006\002\n\000¨\006\024"}, d2 = {"Lcom/king/logx/logger/Logger$Companion;", "", "()V", "BOTTOM_BORDER", "", "BOTTOM_LEFT_CORNER", "", "DOUBLE_DIVIDER", "HORIZONTAL_LINE", "INDENT", "MAX_LOG_BYTES", "", "MIDDLE_BORDER", "MIDDLE_CORNER", "MIN_STACK_OFFSET", "SIMPLE_LOG_MAX_CHARS", "SINGLE_DIVIDER", "TOP_BORDER", "TOP_LEFT_CORNER", "TRACE_LINE_CAPACITY", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\Logger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */