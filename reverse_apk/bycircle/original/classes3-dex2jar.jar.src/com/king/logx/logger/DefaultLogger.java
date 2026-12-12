package com.king.logx.logger;

import android.util.Log;
import com.king.logx.logger.config.DefaultLoggerConfig;
import com.king.logx.logger.config.LoggerConfig;
import com.king.logx.util.Utils;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000>\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020\013\n\000\n\002\020\002\n\002\b\002\n\002\020\016\n\002\b\002\n\002\020\003\n\002\b\003\n\002\030\002\n\002\b\b\b\026\030\0002\0020\001B\021\b\007\022\b\b\002\020\002\032\0020\003¢\006\002\020\004J.\020\t\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\r2\b\020\016\032\004\030\0010\r2\b\020\017\032\004\030\0010\020H\024J\032\020\021\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\rH\002J9\020\022\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\r2\006\020\016\032\0020\r2\024\b\006\020\023\032\016\022\004\022\0020\r\022\004\022\0020\r0\024H\bJ\032\020\025\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\rH\002J\032\020\026\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\rH\002J\032\020\027\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\rH\002J\"\020\030\032\0020\n2\006\020\013\032\0020\0062\b\020\f\032\004\030\0010\r2\006\020\016\032\0020\rH\024J\020\020\031\032\0020\b2\006\020\016\032\0020\rH\002J'\020\032\032\0020\n2\006\020\016\032\0020\r2\024\b\004\020\033\032\016\022\004\022\0020\r\022\004\022\0020\n0\024H\bR\016\020\005\032\0020\006X\004¢\006\002\n\000R\016\020\007\032\0020\bX\004¢\006\002\n\000¨\006\034"}, d2 = {"Lcom/king/logx/logger/DefaultLogger;", "Lcom/king/logx/logger/Logger;", "config", "Lcom/king/logx/logger/config/DefaultLoggerConfig;", "(Lcom/king/logx/logger/config/DefaultLoggerConfig;)V", "methodCount", "", "showThreadInfo", "", "log", "", "priority", "tag", "", "message", "t", "", "logBottomBorder", "logContent", "transform", "Lkotlin/Function1;", "logDivider", "logStackTrace", "logTopBorder", "println", "shouldSplitChunks", "splitLogChunks", "onChunk", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class DefaultLogger extends Logger {
  private final int methodCount;
  
  private final boolean showThreadInfo;
  
  public DefaultLogger() {
    this((DefaultLoggerConfig)null, 1, (DefaultConstructorMarker)null);
  }
  
  public DefaultLogger(DefaultLoggerConfig paramDefaultLoggerConfig) {
    super((LoggerConfig)paramDefaultLoggerConfig);
    this.showThreadInfo = paramDefaultLoggerConfig.getShowThreadInfo();
    this.methodCount = paramDefaultLoggerConfig.getMethodCount();
  }
  
  private final void logBottomBorder(int paramInt, String paramString) {
    println(paramInt, paramString, "└────────────────────────────────────────────────────────────────────────────────────────────────────");
  }
  
  private final void logContent(int paramInt, String paramString1, String paramString2, Function1<? super String, String> paramFunction1) {
    for (String str : StringsKt.lineSequence(paramString2)) {
      if (shouldSplitChunks(str)) {
        int j = str.length();
        byte b1 = 0;
        byte b2 = 0;
        int i = 0;
        while (b1 < j) {
          char c = str.charAt(b1);
          int k = Utils.Companion.utf8ByteSize(c);
          int m = i + k;
          byte b = b2;
          i = m;
          if (m > 4000) {
            String str1 = str.substring(b2, b1);
            Intrinsics.checkNotNullExpressionValue(str1, "this as java.lang.String…ing(startIndex, endIndex)");
            println(paramInt, paramString1, (String)paramFunction1.invoke(str1));
            b = b1;
            i = k;
          } 
          b1++;
          b2 = b;
        } 
        if (b2 < j) {
          String str1 = str.substring(b2);
          Intrinsics.checkNotNullExpressionValue(str1, "this as java.lang.String).substring(startIndex)");
          println(paramInt, paramString1, (String)paramFunction1.invoke(str1));
        } 
        continue;
      } 
      println(paramInt, paramString1, (String)paramFunction1.invoke(str));
    } 
  }
  
  private final void logDivider(int paramInt, String paramString) {
    println(paramInt, paramString, "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄");
  }
  
  private final void logStackTrace(int paramInt, String paramString) {
    if (this.showThreadInfo) {
      println(paramInt, paramString, "│ Thread: " + Thread.currentThread().getName());
      logDivider(paramInt, paramString);
    } 
    if (this.methodCount <= 0)
      return; 
    StackTraceElement[] arrayOfStackTraceElement = getStackTrace();
    int j = getStackOffset(arrayOfStackTraceElement) + getLastOffset();
    int k = Math.min(this.methodCount, arrayOfStackTraceElement.length - j);
    if (k <= 0)
      return; 
    int i = j + k - 1;
    StringBuilder stringBuilder = new StringBuilder(k * 128);
    if (j <= i) {
      String str = "";
      while (true) {
        StackTraceElement stackTraceElement = arrayOfStackTraceElement[i];
        stringBuilder.append('│');
        stringBuilder.append(' ');
        stringBuilder.append(str);
        String str1 = stackTraceElement.getClassName();
        Intrinsics.checkNotNullExpressionValue(str1, "stackElement.className");
        stringBuilder.append(StringsKt.substringAfterLast$default(str1, '.', null, 2, null));
        stringBuilder.append('.');
        stringBuilder.append(stackTraceElement.getMethodName());
        stringBuilder.append('(');
        stringBuilder.append(stackTraceElement.getFileName());
        stringBuilder.append(':');
        stringBuilder.append(stackTraceElement.getLineNumber());
        stringBuilder.append(')');
        str1 = stringBuilder.toString();
        Intrinsics.checkNotNullExpressionValue(str1, "it");
        println(paramInt, paramString, str1);
        str = str + "    ";
        StringsKt.clear(stringBuilder);
        if (i != j) {
          i--;
          continue;
        } 
        break;
      } 
    } 
    logDivider(paramInt, paramString);
  }
  
  private final void logTopBorder(int paramInt, String paramString) {
    println(paramInt, paramString, "┌────────────────────────────────────────────────────────────────────────────────────────────────────");
  }
  
  private final boolean shouldSplitChunks(String paramString) {
    if (paramString.length() <= 1333)
      return false; 
    if (paramString.length() > 4000)
      return true; 
    int j = paramString.length();
    byte b = 0;
    int i = 0;
    while (b < j) {
      char c = paramString.charAt(b);
      i += Utils.Companion.utf8ByteSize(c);
      if (i > 4000)
        return true; 
      b++;
    } 
    return false;
  }
  
  private final void splitLogChunks(String paramString, Function1<? super String, Unit> paramFunction1) {
    int j = paramString.length();
    byte b1 = 0;
    byte b2 = 0;
    int i = 0;
    while (b1 < j) {
      char c = paramString.charAt(b1);
      int k = Utils.Companion.utf8ByteSize(c);
      int m = i + k;
      byte b = b2;
      i = m;
      if (m > 4000) {
        String str = paramString.substring(b2, b1);
        Intrinsics.checkNotNullExpressionValue(str, "this as java.lang.String…ing(startIndex, endIndex)");
        paramFunction1.invoke(str);
        b = b1;
        i = k;
      } 
      b1++;
      b2 = b;
    } 
    if (b2 < j) {
      paramString = paramString.substring(b2);
      Intrinsics.checkNotNullExpressionValue(paramString, "this as java.lang.String).substring(startIndex)");
      paramFunction1.invoke(paramString);
    } 
  }
  
  protected void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable) {
    CharSequence charSequence = paramString2;
    if ((charSequence == null || charSequence.length() == 0) && paramThrowable != null) {
      paramString2 = Utils.Companion.getStackTraceString(paramThrowable);
    } else if (paramThrowable != null) {
      paramString2 = paramString2 + '\n' + Utils.Companion.getStackTraceString(paramThrowable);
    } else {
      paramString2 = String.valueOf(paramString2);
    } 
    LogFormat logFormat = getLastLogFormat();
    int i = WhenMappings.$EnumSwitchMapping$0[logFormat.ordinal()];
    if (i != 1) {
      if (i == 2)
        for (String str : StringsKt.lineSequence(paramString2)) {
          if (shouldSplitChunks(str)) {
            int m = str.length();
            i = 0;
            int k = 0;
            int j = k;
            while (i < m) {
              char c = str.charAt(i);
              int i1 = Utils.Companion.utf8ByteSize(c);
              int i2 = j + i1;
              int n = k;
              j = i2;
              if (i2 > 4000) {
                charSequence = str.substring(k, i);
                Intrinsics.checkNotNullExpressionValue(charSequence, "this as java.lang.String…ing(startIndex, endIndex)");
                println(paramInt, paramString1, (String)charSequence);
                n = i;
                j = i1;
              } 
              i++;
              k = n;
            } 
            if (k < m) {
              str = str.substring(k);
              Intrinsics.checkNotNullExpressionValue(str, "this as java.lang.String).substring(startIndex)");
              println(paramInt, paramString1, str);
            } 
            continue;
          } 
          println(paramInt, paramString1, str);
        }  
    } else {
      logTopBorder(paramInt, paramString1);
      logStackTrace(paramInt, paramString1);
      for (String str : StringsKt.lineSequence(paramString2)) {
        if (shouldSplitChunks(str)) {
          int m = str.length();
          i = 0;
          int k = 0;
          int j = k;
          while (i < m) {
            char c = str.charAt(i);
            int i1 = Utils.Companion.utf8ByteSize(c);
            int i2 = j + i1;
            int n = k;
            j = i2;
            if (i2 > 4000) {
              charSequence = str.substring(k, i);
              Intrinsics.checkNotNullExpressionValue(charSequence, "this as java.lang.String…ing(startIndex, endIndex)");
              println(paramInt, paramString1, "│ " + charSequence);
              n = i;
              j = i1;
            } 
            i++;
            k = n;
          } 
          if (k < m) {
            str = str.substring(k);
            Intrinsics.checkNotNullExpressionValue(str, "this as java.lang.String).substring(startIndex)");
            println(paramInt, paramString1, "│ " + str);
          } 
          continue;
        } 
        println(paramInt, paramString1, "│ " + str);
      } 
      logBottomBorder(paramInt, paramString1);
    } 
  }
  
  protected void println(int paramInt, String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString2, "message");
    Log.println(paramInt, paramString1, paramString2);
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\016\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\001H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "it", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 48)
  public static final class DefaultLogger$logContent$1 extends Lambda implements Function1<String, String> {
    public static final DefaultLogger$logContent$1 INSTANCE = new DefaultLogger$logContent$1();
    
    public DefaultLogger$logContent$1() {
      super(1);
    }
    
    public final String invoke(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "it");
      return param1String;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\logger\DefaultLogger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */