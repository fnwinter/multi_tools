package com.king.camera.scan.util;

import android.util.Log;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.Locale;

@Deprecated
public class LogUtils {
  private static final String ARROW = " ➔ ";
  
  public static final int ASSERT = 7;
  
  private static final String BOTTOM_BORDER = "└──────────────────────────────────────────────────────────────────────────────";
  
  private static final char BOTTOM_LEFT_CORNER = '└';
  
  public static final int DEBUG = 3;
  
  private static final String DOUBLE_DIVIDER = "───────────────────────────────────────";
  
  public static final int ERROR = 6;
  
  private static final char HORIZONTAL_LINE = '│';
  
  public static final int INFO = 4;
  
  private static final String LINE_FEED = "\n";
  
  private static final int LOG_STACK_OFFSET = 6;
  
  private static final String MIDDLE_BORDER = "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final char MIDDLE_CORNER = '├';
  
  private static final int MIN_STACK_OFFSET = 5;
  
  public static final int PRINTLN = 1;
  
  private static final String SINGLE_DIVIDER = "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final String SPACE = " ";
  
  public static final String STACK_TRACE_FORMAT = "%s.%s(%s:%d)";
  
  public static final String TAG = "CameraScan";
  
  private static final String TOP_BORDER = "┌──────────────────────────────────────────────────────────────────────────────";
  
  private static final char TOP_LEFT_CORNER = '┌';
  
  public static final int VERBOSE = 2;
  
  public static final int WARN = 5;
  
  private static boolean isShowLog = true;
  
  private static int priority = 1;
  
  private LogUtils() {
    throw new AssertionError();
  }
  
  public static void d(String paramString) {
    if (isShowLog && priority <= 3)
      log(3, paramString); 
  }
  
  public static void d(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 3)
      log(3, paramString, paramThrowable); 
  }
  
  public static void d(Throwable paramThrowable) {
    if (isShowLog && priority <= 3)
      log(3, paramThrowable); 
  }
  
  public static void e(String paramString) {
    if (isShowLog && priority <= 6)
      log(6, paramString); 
  }
  
  public static void e(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 6)
      log(6, paramString, paramThrowable); 
  }
  
  public static void e(Throwable paramThrowable) {
    if (isShowLog && priority <= 6)
      log(6, paramThrowable); 
  }
  
  public static int getPriority() {
    return priority;
  }
  
  private static StackTraceElement getStackTraceElement(int paramInt) {
    return Thread.currentThread().getStackTrace()[paramInt];
  }
  
  private static String getStackTraceMessage(Object paramObject, int paramInt) {
    StackTraceElement stackTraceElement = getStackTraceElement(paramInt);
    String str2 = stackTraceElement.getClassName();
    str2 = str2.substring(str2.lastIndexOf(".") + 1);
    String str1 = String.format(Locale.getDefault(), "%s.%s(%s:%d)", new Object[] { str2, stackTraceElement.getMethodName(), stackTraceElement.getFileName(), Integer.valueOf(stackTraceElement.getLineNumber()) });
    return "┌──────────────────────────────────────────────────────────────────────────────\n Thread: " + Thread.currentThread().getName() + " ➔ " + str1 + "\n├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄\n " + paramObject + "\n└──────────────────────────────────────────────────────────────────────────────";
  }
  
  private static String getStackTraceString(Throwable paramThrowable) {
    if (paramThrowable != null) {
      StringWriter stringWriter = new StringWriter(256);
      PrintWriter printWriter = new PrintWriter(stringWriter, false);
      paramThrowable.printStackTrace(printWriter);
      printWriter.flush();
      return stringWriter.toString();
    } 
    return "";
  }
  
  public static void i(String paramString) {
    if (isShowLog && priority <= 4)
      log(4, paramString); 
  }
  
  public static void i(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 4)
      log(4, paramString, paramThrowable); 
  }
  
  public static void i(Throwable paramThrowable) {
    if (isShowLog && priority <= 4)
      log(4, paramThrowable); 
  }
  
  public static boolean isShowLog() {
    return isShowLog;
  }
  
  private static void log(int paramInt, String paramString) {
    Log.println(paramInt, "CameraScan", getStackTraceMessage(paramString, 6));
  }
  
  private static void log(int paramInt, String paramString, Throwable paramThrowable) {
    Log.println(paramInt, "CameraScan", getStackTraceMessage(paramString + '\n' + getStackTraceString(paramThrowable), 6));
  }
  
  private static void log(int paramInt, Throwable paramThrowable) {
    Log.println(paramInt, "CameraScan", getStackTraceMessage(getStackTraceString(paramThrowable), 6));
  }
  
  public static void println(Object paramObject) {
    if (isShowLog && priority <= 1)
      System.out.println(getStackTraceMessage(paramObject, 5)); 
  }
  
  public static void println(String paramString) {
    if (isShowLog && priority <= 1)
      System.out.println(getStackTraceMessage(paramString, 5)); 
  }
  
  public static void setPriority(int paramInt) {
    priority = paramInt;
  }
  
  public static void setShowLog(boolean paramBoolean) {
    isShowLog = paramBoolean;
  }
  
  public static void v(String paramString) {
    if (isShowLog && priority <= 2)
      log(2, paramString); 
  }
  
  public static void v(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 2)
      log(2, paramString, paramThrowable); 
  }
  
  public static void v(Throwable paramThrowable) {
    if (isShowLog && priority <= 2)
      log(2, paramThrowable); 
  }
  
  public static void w(String paramString) {
    if (isShowLog && priority <= 5)
      log(5, paramString); 
  }
  
  public static void w(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 5)
      log(5, paramString, paramThrowable); 
  }
  
  public static void w(Throwable paramThrowable) {
    if (isShowLog && priority <= 5)
      log(5, paramThrowable); 
  }
  
  public static void wtf(String paramString) {
    if (isShowLog && priority <= 7)
      log(7, paramString); 
  }
  
  public static void wtf(String paramString, Throwable paramThrowable) {
    if (isShowLog && priority <= 7)
      log(7, paramString, paramThrowable); 
  }
  
  public static void wtf(Throwable paramThrowable) {
    if (isShowLog && priority <= 7)
      log(7, paramThrowable); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\sca\\util\LogUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */