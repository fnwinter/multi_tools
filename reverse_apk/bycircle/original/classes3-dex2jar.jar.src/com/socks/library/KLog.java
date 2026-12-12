package com.socks.library;

import android.text.TextUtils;
import com.socks.library.klog.BaseLog;
import com.socks.library.klog.FileLog;
import com.socks.library.klog.JsonLog;
import com.socks.library.klog.XmlLog;
import java.io.File;
import java.io.PrintWriter;
import java.io.StringWriter;

public final class KLog {
  public static final int A = 6;
  
  public static final int D = 2;
  
  private static final String DEFAULT_MESSAGE = "execute";
  
  public static final int E = 5;
  
  public static final int I = 3;
  
  private static boolean IS_SHOW_LOG = false;
  
  private static final int JSON = 7;
  
  public static final int JSON_INDENT = 4;
  
  public static final String LINE_SEPARATOR = System.getProperty("line.separator");
  
  private static final String NULL = "null";
  
  public static final String NULL_TIPS = "Log with null object";
  
  private static final String PARAM = "Param";
  
  private static final int STACK_TRACE_INDEX_4 = 4;
  
  private static final int STACK_TRACE_INDEX_5 = 5;
  
  private static final String SUFFIX = ".java";
  
  private static final String TAG_DEFAULT = "KLog";
  
  public static final int V = 1;
  
  public static final int W = 4;
  
  private static final int XML = 8;
  
  private static String mGlobalTag;
  
  private static boolean mIsGlobalTagEmpty = true;
  
  static {
    IS_SHOW_LOG = true;
  }
  
  public static void a() {
    printLog(6, null, new Object[] { "execute" });
  }
  
  public static void a(Object paramObject) {
    printLog(6, null, new Object[] { paramObject });
  }
  
  public static void a(String paramString, Object... paramVarArgs) {
    printLog(6, paramString, paramVarArgs);
  }
  
  public static void d() {
    printLog(2, null, new Object[] { "execute" });
  }
  
  public static void d(Object paramObject) {
    printLog(2, null, new Object[] { paramObject });
  }
  
  public static void d(String paramString, Object... paramVarArgs) {
    printLog(2, paramString, paramVarArgs);
  }
  
  public static void debug() {
    printDebug(null, new Object[] { "execute" });
  }
  
  public static void debug(Object paramObject) {
    printDebug(null, new Object[] { paramObject });
  }
  
  public static void debug(String paramString, Object... paramVarArgs) {
    printDebug(paramString, paramVarArgs);
  }
  
  public static void e() {
    printLog(5, null, new Object[] { "execute" });
  }
  
  public static void e(Object paramObject) {
    printLog(5, null, new Object[] { paramObject });
  }
  
  public static void e(String paramString, Object... paramVarArgs) {
    printLog(5, paramString, paramVarArgs);
  }
  
  public static void file(File paramFile, Object paramObject) {
    printFile(null, paramFile, null, paramObject);
  }
  
  public static void file(String paramString, File paramFile, Object paramObject) {
    printFile(paramString, paramFile, null, paramObject);
  }
  
  public static void file(String paramString1, File paramFile, String paramString2, Object paramObject) {
    printFile(paramString1, paramFile, paramString2, paramObject);
  }
  
  private static String getObjectsString(Object... paramVarArgs) {
    int i = paramVarArgs.length;
    byte b = 0;
    if (i > 1) {
      StringBuilder stringBuilder = new StringBuilder("\n");
      while (b < paramVarArgs.length) {
        Object object1 = paramVarArgs[b];
        if (object1 == null) {
          stringBuilder.append("Param[").append(b).append("] = null\n");
        } else {
          stringBuilder.append("Param[").append(b).append("] = ").append(object1.toString()).append("\n");
        } 
        b++;
      } 
      return stringBuilder.toString();
    } 
    Object object = paramVarArgs[0];
    if (object == null) {
      object = "null";
    } else {
      object = object.toString();
    } 
    return (String)object;
  }
  
  public static void i() {
    printLog(3, null, new Object[] { "execute" });
  }
  
  public static void i(Object paramObject) {
    printLog(3, null, new Object[] { paramObject });
  }
  
  public static void i(String paramString, Object... paramVarArgs) {
    printLog(3, paramString, paramVarArgs);
  }
  
  public static void init(boolean paramBoolean) {
    IS_SHOW_LOG = paramBoolean;
  }
  
  public static void init(boolean paramBoolean, String paramString) {
    IS_SHOW_LOG = paramBoolean;
    mGlobalTag = paramString;
    mIsGlobalTagEmpty = TextUtils.isEmpty(paramString);
  }
  
  public static void json(String paramString) {
    printLog(7, null, new Object[] { paramString });
  }
  
  public static void json(String paramString1, String paramString2) {
    printLog(7, paramString1, new Object[] { paramString2 });
  }
  
  private static void printDebug(String paramString, Object... paramVarArgs) {
    String[] arrayOfString = wrapperContent(5, paramString, paramVarArgs);
    String str1 = arrayOfString[0];
    paramString = arrayOfString[1];
    String str2 = arrayOfString[2];
    BaseLog.printDefault(2, str1, str2 + paramString);
  }
  
  private static void printFile(String paramString1, File paramFile, String paramString2, Object paramObject) {
    if (!IS_SHOW_LOG)
      return; 
    paramObject = wrapperContent(5, paramString1, new Object[] { paramObject });
    Object object2 = paramObject[0];
    Object object1 = paramObject[1];
    FileLog.printFile((String)object2, paramFile, paramString2, (String)paramObject[2], (String)object1);
  }
  
  private static void printLog(int paramInt, String paramString, Object... paramVarArgs) {
    if (!IS_SHOW_LOG)
      return; 
    String[] arrayOfString = wrapperContent(5, paramString, paramVarArgs);
    paramString = arrayOfString[0];
    String str1 = arrayOfString[1];
    String str2 = arrayOfString[2];
    switch (paramInt) {
      default:
        return;
      case 8:
        XmlLog.printXml(paramString, str1, str2);
      case 7:
        JsonLog.printJson(paramString, str1, str2);
      case 1:
      case 2:
      case 3:
      case 4:
      case 5:
      case 6:
        break;
    } 
    BaseLog.printDefault(paramInt, paramString, str2 + str1);
  }
  
  private static void printStackTrace() {
    if (!IS_SHOW_LOG)
      return; 
    Throwable throwable = new Throwable();
    StringWriter stringWriter = new StringWriter();
    PrintWriter printWriter = new PrintWriter(stringWriter);
    throwable.printStackTrace(printWriter);
    printWriter.flush();
    String[] arrayOfString1 = stringWriter.toString().split("\\n\\t");
    StringBuilder stringBuilder = new StringBuilder("\n");
    int i = arrayOfString1.length;
    for (byte b = 0; b < i; b++) {
      String str = arrayOfString1[b];
      if (!str.contains("at com.socks.library.KLog"))
        stringBuilder.append(str).append("\n"); 
    } 
    String[] arrayOfString2 = wrapperContent(4, null, new Object[] { stringBuilder.toString() });
    String str1 = arrayOfString2[0];
    String str2 = arrayOfString2[1];
    String str3 = arrayOfString2[2];
    BaseLog.printDefault(2, str1, str3 + str2);
  }
  
  public static void trace() {
    printStackTrace();
  }
  
  public static void v() {
    printLog(1, null, new Object[] { "execute" });
  }
  
  public static void v(Object paramObject) {
    printLog(1, null, new Object[] { paramObject });
  }
  
  public static void v(String paramString, Object... paramVarArgs) {
    printLog(1, paramString, paramVarArgs);
  }
  
  public static void w() {
    printLog(4, null, new Object[] { "execute" });
  }
  
  public static void w(Object paramObject) {
    printLog(4, null, new Object[] { paramObject });
  }
  
  public static void w(String paramString, Object... paramVarArgs) {
    printLog(4, paramString, paramVarArgs);
  }
  
  private static String[] wrapperContent(int paramInt, String paramString, Object... paramVarArgs) {
    String str1;
    StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[paramInt];
    String str3 = stackTraceElement.getClassName();
    String[] arrayOfString = str3.split("\\.");
    if (arrayOfString.length > 0)
      str3 = arrayOfString[arrayOfString.length - 1] + ".java"; 
    String str2 = str3;
    if (str3.contains("$"))
      str2 = str3.split("\\$")[0] + ".java"; 
    String str4 = stackTraceElement.getMethodName();
    int i = stackTraceElement.getLineNumber();
    paramInt = i;
    if (i < 0)
      paramInt = 0; 
    str3 = paramString;
    if (paramString == null)
      str3 = str2; 
    if (mIsGlobalTagEmpty && TextUtils.isEmpty(str3)) {
      paramString = "KLog";
    } else {
      paramString = str3;
      if (!mIsGlobalTagEmpty)
        paramString = mGlobalTag; 
    } 
    if (paramVarArgs == null) {
      str1 = "Log with null object";
    } else {
      str1 = getObjectsString((Object[])str1);
    } 
    return new String[] { paramString, str1, "[ (" + str2 + ":" + paramInt + ")#" + str4 + " ] " };
  }
  
  public static void xml(String paramString) {
    printLog(8, null, new Object[] { paramString });
  }
  
  public static void xml(String paramString1, String paramString2) {
    printLog(8, paramString1, new Object[] { paramString2 });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\KLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */