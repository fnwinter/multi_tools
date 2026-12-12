package com.king.logx.logger;

import kotlin.Metadata;

@Metadata(d1 = {"\0006\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\020\016\n\000\n\002\020\021\n\002\b\002\n\002\020\003\n\002\b\004\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\007\bf\030\0002\0020\001J/\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\002\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\002\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013J/\020\f\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\f\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\f\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013J\020\020\r\032\0020\0002\006\020\016\032\0020\017H&J/\020\020\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\020\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\020\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013J\032\020\021\032\0020\0032\006\020\022\032\0020\0232\b\020\004\032\004\030\0010\005H&J\032\020\021\032\0020\0032\006\020\022\032\0020\0232\b\020\t\032\004\030\0010\nH&J$\020\021\032\0020\0032\006\020\022\032\0020\0232\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\005H&J\020\020\024\032\0020\0002\006\020\025\032\0020\023H&J\020\020\026\032\0020\0002\006\020\026\032\0020\005H&J/\020\027\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\027\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\027\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013J/\020\030\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\030\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\030\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013J/\020\031\032\0020\0032\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\bJ\022\020\031\032\0020\0032\b\020\t\032\004\030\0010\nH&J9\020\031\032\0020\0032\b\020\t\032\004\030\0010\n2\b\020\004\032\004\030\0010\0052\026\020\006\032\f\022\b\b\001\022\004\030\0010\0010\007\"\004\030\0010\001H&¢\006\002\020\013¨\006\032"}, d2 = {"Lcom/king/logx/logger/ILogger;", "", "d", "", "message", "", "args", "", "(Ljava/lang/String;[Ljava/lang/Object;)V", "t", "", "(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V", "e", "format", "logFormat", "Lcom/king/logx/logger/LogFormat;", "i", "log", "priority", "", "offset", "methodOffset", "tag", "v", "w", "wtf", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public interface ILogger {
  void d(String paramString, Object... paramVarArgs);
  
  void d(Throwable paramThrowable);
  
  void d(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  void e(String paramString, Object... paramVarArgs);
  
  void e(Throwable paramThrowable);
  
  void e(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  ILogger format(LogFormat paramLogFormat);
  
  void i(String paramString, Object... paramVarArgs);
  
  void i(Throwable paramThrowable);
  
  void i(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  void log(int paramInt, String paramString);
  
  void log(int paramInt, Throwable paramThrowable);
  
  void log(int paramInt, Throwable paramThrowable, String paramString);
  
  ILogger offset(int paramInt);
  
  ILogger tag(String paramString);
  
  void v(String paramString, Object... paramVarArgs);
  
  void v(Throwable paramThrowable);
  
  void v(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  void w(String paramString, Object... paramVarArgs);
  
  void w(Throwable paramThrowable);
  
  void w(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  void wtf(String paramString, Object... paramVarArgs);
  
  void wtf(Throwable paramThrowable);
  
  void wtf(Throwable paramThrowable, String paramString, Object... paramVarArgs);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\ILogger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */