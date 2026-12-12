package com.orhanobut.logger;

public final class Logger {
  public static final int ASSERT = 7;
  
  public static final int DEBUG = 3;
  
  public static final int ERROR = 6;
  
  public static final int INFO = 4;
  
  public static final int VERBOSE = 2;
  
  public static final int WARN = 5;
  
  private static Printer printer = new LoggerPrinter();
  
  public static void addLogAdapter(LogAdapter paramLogAdapter) {
    printer.addAdapter(paramLogAdapter);
  }
  
  public static void clearLogAdapters() {
    printer.clearLogAdapters();
  }
  
  public static void d(Object paramObject) {
    printer.d(paramObject);
  }
  
  public static void d(String paramString, Object... paramVarArgs) {
    printer.d(paramString, paramVarArgs);
  }
  
  public static void e(String paramString, Object... paramVarArgs) {
    printer.e(null, paramString, paramVarArgs);
  }
  
  public static void e(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    printer.e(paramThrowable, paramString, paramVarArgs);
  }
  
  public static void i(String paramString, Object... paramVarArgs) {
    printer.i(paramString, paramVarArgs);
  }
  
  public static void json(String paramString) {
    printer.json(paramString);
  }
  
  public static void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable) {
    printer.log(paramInt, paramString1, paramString2, paramThrowable);
  }
  
  public static void printer(Printer paramPrinter) {
    printer = paramPrinter;
  }
  
  public static Printer t(String paramString) {
    return printer.t(paramString);
  }
  
  public static void v(String paramString, Object... paramVarArgs) {
    printer.v(paramString, paramVarArgs);
  }
  
  public static void w(String paramString, Object... paramVarArgs) {
    printer.w(paramString, paramVarArgs);
  }
  
  public static void wtf(String paramString, Object... paramVarArgs) {
    printer.wtf(paramString, paramVarArgs);
  }
  
  public static void xml(String paramString) {
    printer.xml(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\Logger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */