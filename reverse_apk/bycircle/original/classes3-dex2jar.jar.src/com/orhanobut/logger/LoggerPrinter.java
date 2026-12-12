package com.orhanobut.logger;

import java.io.StringReader;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.List;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

class LoggerPrinter implements Printer {
  private static final int JSON_INDENT = 2;
  
  private final ThreadLocal<String> localTag = new ThreadLocal<>();
  
  private final List<LogAdapter> logAdapters = new ArrayList<>();
  
  private String createMessage(String paramString, Object... paramVarArgs) {
    String str = paramString;
    if (paramVarArgs != null)
      if (paramVarArgs.length == 0) {
        str = paramString;
      } else {
        str = String.format(paramString, paramVarArgs);
      }  
    return str;
  }
  
  private String getTag() {
    String str = this.localTag.get();
    if (str != null) {
      this.localTag.remove();
      return str;
    } 
    return null;
  }
  
  private void log(int paramInt, Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: iload_1
    //   4: aload_0
    //   5: invokespecial getTag : ()Ljava/lang/String;
    //   8: aload_0
    //   9: aload_3
    //   10: aload #4
    //   12: invokespecial createMessage : (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   15: aload_2
    //   16: invokevirtual log : (ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    //   19: aload_0
    //   20: monitorexit
    //   21: return
    //   22: astore_2
    //   23: aload_0
    //   24: monitorexit
    //   25: aload_2
    //   26: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	22	finally
    //   23	25	22	finally
  }
  
  public void addAdapter(LogAdapter paramLogAdapter) {
    this.logAdapters.add(paramLogAdapter);
  }
  
  public void clearLogAdapters() {
    this.logAdapters.clear();
  }
  
  public void d(Object paramObject) {
    log(3, (Throwable)null, Utils.toString(paramObject), new Object[0]);
  }
  
  public void d(String paramString, Object... paramVarArgs) {
    log(3, (Throwable)null, paramString, paramVarArgs);
  }
  
  public void e(String paramString, Object... paramVarArgs) {
    e(null, paramString, paramVarArgs);
  }
  
  public void e(Throwable paramThrowable, String paramString, Object... paramVarArgs) {
    log(6, paramThrowable, paramString, paramVarArgs);
  }
  
  public void i(String paramString, Object... paramVarArgs) {
    log(4, (Throwable)null, paramString, paramVarArgs);
  }
  
  public void json(String paramString) {
    if (Utils.isEmpty(paramString)) {
      d("Empty/Null json content");
      return;
    } 
    try {
      paramString = paramString.trim();
      if (paramString.startsWith("{")) {
        JSONObject jSONObject = new JSONObject();
        this(paramString);
        d(jSONObject.toString(2));
        return;
      } 
      if (paramString.startsWith("[")) {
        JSONArray jSONArray = new JSONArray();
        this(paramString);
        d(jSONArray.toString(2));
        return;
      } 
      e("Invalid Json", new Object[0]);
    } catch (JSONException jSONException) {
      e("Invalid Json", new Object[0]);
    } 
  }
  
  public void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_3
    //   3: astore #5
    //   5: aload #4
    //   7: ifnull -> 51
    //   10: aload_3
    //   11: astore #5
    //   13: aload_3
    //   14: ifnull -> 51
    //   17: new java/lang/StringBuilder
    //   20: astore #5
    //   22: aload #5
    //   24: invokespecial <init> : ()V
    //   27: aload #5
    //   29: aload_3
    //   30: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   33: ldc ' : '
    //   35: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   38: aload #4
    //   40: invokestatic getStackTraceString : (Ljava/lang/Throwable;)Ljava/lang/String;
    //   43: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   46: invokevirtual toString : ()Ljava/lang/String;
    //   49: astore #5
    //   51: aload #5
    //   53: astore_3
    //   54: aload #4
    //   56: ifnull -> 73
    //   59: aload #5
    //   61: astore_3
    //   62: aload #5
    //   64: ifnonnull -> 73
    //   67: aload #4
    //   69: invokestatic getStackTraceString : (Ljava/lang/Throwable;)Ljava/lang/String;
    //   72: astore_3
    //   73: aload_3
    //   74: astore #4
    //   76: aload_3
    //   77: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   80: ifeq -> 87
    //   83: ldc 'Empty/NULL log message'
    //   85: astore #4
    //   87: aload_0
    //   88: getfield logAdapters : Ljava/util/List;
    //   91: invokeinterface iterator : ()Ljava/util/Iterator;
    //   96: astore_3
    //   97: aload_3
    //   98: invokeinterface hasNext : ()Z
    //   103: ifeq -> 143
    //   106: aload_3
    //   107: invokeinterface next : ()Ljava/lang/Object;
    //   112: checkcast com/orhanobut/logger/LogAdapter
    //   115: astore #5
    //   117: aload #5
    //   119: iload_1
    //   120: aload_2
    //   121: invokeinterface isLoggable : (ILjava/lang/String;)Z
    //   126: ifeq -> 97
    //   129: aload #5
    //   131: iload_1
    //   132: aload_2
    //   133: aload #4
    //   135: invokeinterface log : (ILjava/lang/String;Ljava/lang/String;)V
    //   140: goto -> 97
    //   143: aload_0
    //   144: monitorexit
    //   145: return
    //   146: astore_2
    //   147: aload_0
    //   148: monitorexit
    //   149: aload_2
    //   150: athrow
    // Exception table:
    //   from	to	target	type
    //   17	51	146	finally
    //   67	73	146	finally
    //   76	83	146	finally
    //   87	97	146	finally
    //   97	140	146	finally
    //   147	149	146	finally
  }
  
  public Printer t(String paramString) {
    if (paramString != null)
      this.localTag.set(paramString); 
    return this;
  }
  
  public void v(String paramString, Object... paramVarArgs) {
    log(2, (Throwable)null, paramString, paramVarArgs);
  }
  
  public void w(String paramString, Object... paramVarArgs) {
    log(5, (Throwable)null, paramString, paramVarArgs);
  }
  
  public void wtf(String paramString, Object... paramVarArgs) {
    log(7, (Throwable)null, paramString, paramVarArgs);
  }
  
  public void xml(String paramString) {
    if (Utils.isEmpty(paramString)) {
      d("Empty/Null xml content");
      return;
    } 
    try {
      StreamSource streamSource = new StreamSource();
      StringReader stringReader = new StringReader();
      this(paramString);
      this(stringReader);
      StreamResult streamResult = new StreamResult();
      StringWriter stringWriter = new StringWriter();
      this();
      this(stringWriter);
      Transformer transformer = TransformerFactory.newInstance().newTransformer();
      transformer.setOutputProperty("indent", "yes");
      transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "2");
      transformer.transform(streamSource, streamResult);
      d(streamResult.getWriter().toString().replaceFirst(">", ">\n"));
    } catch (TransformerException transformerException) {
      e("Invalid xml", new Object[0]);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\LoggerPrinter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */