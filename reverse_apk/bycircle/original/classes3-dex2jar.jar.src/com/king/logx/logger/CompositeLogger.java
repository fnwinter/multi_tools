package com.king.logx.logger;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000R\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\021\n\002\b\002\n\002\020\b\n\002\b\002\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\004\n\002\020\016\n\000\n\002\020\000\n\002\b\002\n\002\020\003\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\f\030\0002\0020\001B\005¢\006\002\020\002J\016\020\f\032\0020\r2\006\020\016\032\0020\001J\037\020\f\032\0020\r2\022\020\t\032\n\022\006\b\001\022\0020\0010\004\"\0020\001¢\006\002\020\017J/\020\020\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020\020\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020\020\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030J/\020\031\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020\031\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020\031\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030J\020\020\032\032\0020\0332\006\020\034\032\0020\035H\026J/\020\036\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020\036\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020\036\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030J\032\020\037\032\0020\r2\006\020 \032\0020\0072\b\020\021\032\004\030\0010\022H\026J.\020\037\032\0020\r2\006\020 \032\0020\0072\b\020!\032\004\030\0010\0222\b\020\021\032\004\030\0010\0222\b\020\026\032\004\030\0010\027H\024J\032\020\037\032\0020\r2\006\020 \032\0020\0072\b\020\026\032\004\030\0010\027H\026J$\020\037\032\0020\r2\006\020 \032\0020\0072\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\022H\026J\020\020\"\032\0020\0332\006\020#\032\0020\007H\026J\006\020$\032\0020\rJ\016\020%\032\0020\r2\006\020\016\032\0020\001J\020\020!\032\0020\0332\006\020!\032\0020\022H\026J/\020&\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020&\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020&\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030J/\020'\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020'\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020'\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030J/\020(\032\0020\r2\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\025J\022\020(\032\0020\r2\b\020\026\032\004\030\0010\027H\026J9\020(\032\0020\r2\b\020\026\032\004\030\0010\0272\b\020\021\032\004\030\0010\0222\026\020\023\032\f\022\b\b\001\022\004\030\0010\0240\004\"\004\030\0010\024H\026¢\006\002\020\030R\026\020\003\032\b\022\004\022\0020\0010\004X\016¢\006\004\n\002\020\005R\021\020\006\032\0020\0078G¢\006\006\032\004\b\006\020\bR\036\020\t\032\022\022\004\022\0020\0010\nj\b\022\004\022\0020\001`\013X\004¢\006\002\n\000¨\006)"}, d2 = {"Lcom/king/logx/logger/CompositeLogger;", "Lcom/king/logx/logger/Logger;", "()V", "loggerArray", "", "[Lcom/king/logx/logger/Logger;", "loggerCount", "", "()I", "loggers", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "addLogger", "", "logger", "([Lcom/king/logx/logger/Logger;)V", "d", "message", "", "args", "", "(Ljava/lang/String;[Ljava/lang/Object;)V", "t", "", "(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V", "e", "format", "Lcom/king/logx/logger/ILogger;", "logFormat", "Lcom/king/logx/logger/LogFormat;", "i", "log", "priority", "tag", "offset", "methodOffset", "removeAllLoggers", "removeLogger", "v", "w", "wtf", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class CompositeLogger extends Logger {
  private volatile Logger[] loggerArray = new Logger[0];
  
  private final ArrayList<Logger> loggers = new ArrayList<>();
  
  public CompositeLogger() {
    super(null, 0, 3, null);
  }
  
  public final void addLogger(Logger paramLogger) {
    Intrinsics.checkNotNullParameter(paramLogger, "logger");
    if (paramLogger != this)
      synchronized (this.loggers) {
        this.loggers.add(paramLogger);
        this.loggerArray = this.loggers.<Logger>toArray(new Logger[0]);
        Unit unit = Unit.INSTANCE;
        return;
      }  
    throw new IllegalArgumentException(("Cannot add " + paramLogger.getClass().getSimpleName() + " into itself.").toString());
  }
  
  public final void addLogger(Logger... paramVarArgs) {
    byte b;
    Intrinsics.checkNotNullParameter(paramVarArgs, "loggers");
    if (paramVarArgs.length == 0) {
      b = 1;
    } else {
      b = 0;
    } 
    if (!b) {
      int i = paramVarArgs.length;
      b = 0;
      while (b < i) {
        Logger logger = paramVarArgs[b];
        if (logger != this) {
          b++;
          continue;
        } 
        throw new IllegalArgumentException(("Cannot add " + logger.getClass().getSimpleName() + " into itself.").toString());
      } 
      synchronized (this.loggers) {
        Collections.addAll(this.loggers, Arrays.copyOf(paramVarArgs, paramVarArgs.length));
        this.loggerArray = this.loggers.<Logger>toArray(new Logger[0]);
        Unit unit = Unit.INSTANCE;
      } 
    } 
  }
  
  public void d(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].d(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void d(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].d(paramThrowable); 
  }
  
  public void d(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].d(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void e(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].e(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void e(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].e(paramThrowable); 
  }
  
  public void e(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].e(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public ILogger format(LogFormat paramLogFormat) {
    Intrinsics.checkNotNullParameter(paramLogFormat, "logFormat");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].format(paramLogFormat); 
    return this;
  }
  
  public void i(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].i(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void i(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].i(paramThrowable); 
  }
  
  public void i(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].i(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void log(int paramInt, String paramString) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].log(paramInt, paramString); 
  }
  
  protected void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable) {
    throw new AssertionError();
  }
  
  public void log(int paramInt, Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].log(paramInt, paramThrowable); 
  }
  
  public void log(int paramInt, Throwable paramThrowable, String paramString) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].log(paramInt, paramThrowable, paramString); 
  }
  
  public final int loggerCount() {
    return this.loggerArray.length;
  }
  
  public ILogger offset(int paramInt) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].offset(paramInt); 
    return this;
  }
  
  public final void removeAllLoggers() {
    synchronized (this.loggers) {
      this.loggers.clear();
      this.loggerArray = new Logger[0];
      Unit unit = Unit.INSTANCE;
      return;
    } 
  }
  
  public final void removeLogger(Logger paramLogger) {
    Intrinsics.checkNotNullParameter(paramLogger, "logger");
    synchronized (this.loggers) {
      Unit unit;
      if (this.loggers.remove(paramLogger)) {
        this.loggerArray = this.loggers.<Logger>toArray(new Logger[0]);
        unit = Unit.INSTANCE;
        return;
      } 
      StringBuilder stringBuilder = new StringBuilder();
      this("Cannot remove logger which is not added: ");
      String str = stringBuilder.append(unit).toString();
      IllegalArgumentException illegalArgumentException = new IllegalArgumentException();
      this(str.toString());
      throw illegalArgumentException;
    } 
  }
  
  public ILogger tag(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "tag");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].tag(paramString); 
    return this;
  }
  
  public void v(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].v(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void v(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].v(paramThrowable); 
  }
  
  public void v(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].v(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void w(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].w(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void w(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].w(paramThrowable); 
  }
  
  public void w(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].w(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void wtf(String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].wtf(paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
  
  public void wtf(Throwable paramThrowable) {
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].wtf(paramThrowable); 
  }
  
  public void wtf(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    Intrinsics.checkNotNullParameter(paramVarArgs, "args");
    Logger[] arrayOfLogger = this.loggerArray;
    int i = arrayOfLogger.length;
    for (byte b = 0; b < i; b++)
      arrayOfLogger[b].wtf(paramThrowable, paramString, Arrays.copyOf(paramVarArgs, paramVarArgs.length)); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\CompositeLogger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */