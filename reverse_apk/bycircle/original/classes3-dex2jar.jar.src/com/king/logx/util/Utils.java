package com.king.logx.util;

import android.content.Context;
import java.io.File;
import java.io.PrintWriter;
import java.io.StringWriter;
import kotlin.Metadata;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\000\n\002\b\003\b\000\030\000 \0032\0020\001:\001\003B\007\b\002¢\006\002\020\002¨\006\004"}, d2 = {"Lcom/king/logx/util/Utils;", "", "()V", "Companion", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class Utils {
  public static final Companion Companion = new Companion(null);
  
  private static final int MAX_TAG_LENGTH = 23;
  
  private Utils() {
    throw new AssertionError("No instances");
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\000\n\002\020\016\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\n\002\020\003\n\000\n\002\020\f\n\002\020\t\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J\016\020\005\032\0020\0062\006\020\007\032\0020\bJ\026\020\t\032\0020\n2\006\020\013\032\0020\f2\006\020\r\032\0020\006J\016\020\016\032\0020\0062\006\020\017\032\0020\004J\016\020\020\032\0020\0062\006\020\021\032\0020\022J\n\020\023\032\0020\004*\0020\024J\n\020\023\032\0020\025*\0020\006R\016\020\003\032\0020\004XT¢\006\002\n\000¨\006\026"}, d2 = {"Lcom/king/logx/util/Utils$Companion;", "", "()V", "MAX_TAG_LENGTH", "", "createStackElementTag", "", "element", "Ljava/lang/StackTraceElement;", "getCacheFileDir", "Ljava/io/File;", "context", "Landroid/content/Context;", "childDir", "getLogLevel", "priority", "getStackTraceString", "t", "", "utf8ByteSize", "", "", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final String createStackElementTag(StackTraceElement param1StackTraceElement) {
      Intrinsics.checkNotNullParameter(param1StackTraceElement, "element");
      String str = param1StackTraceElement.getClassName();
      Intrinsics.checkNotNullExpressionValue(str, "element.className");
      str = StringsKt.substringBefore$default(StringsKt.substringAfterLast$default(str, '.', null, 2, null), '$', null, 2, null);
      str.length();
      return str;
    }
    
    public final File getCacheFileDir(Context param1Context, String param1String) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1String, "childDir");
      File file2 = param1Context.getExternalFilesDir(param1String);
      File file1 = file2;
      if (file2 == null) {
        File file = param1Context.getFilesDir();
        Intrinsics.checkNotNullExpressionValue(file, "context.filesDir");
        file1 = FilesKt.resolve(file, param1String);
      } 
      return file1;
    }
    
    public final String getLogLevel(int param1Int) {
      switch (param1Int) {
        default:
          return String.valueOf(param1Int);
        case 7:
          return "A";
        case 6:
          return "E";
        case 5:
          return "W";
        case 4:
          return "I";
        case 3:
          return "D";
        case 2:
          break;
      } 
      return "V";
    }
    
    public final String getStackTraceString(Throwable param1Throwable) {
      Intrinsics.checkNotNullParameter(param1Throwable, "t");
      StringWriter stringWriter = new StringWriter(256);
      PrintWriter printWriter = new PrintWriter(stringWriter, false);
      param1Throwable.printStackTrace(printWriter);
      printWriter.flush();
      String str = stringWriter.toString();
      Intrinsics.checkNotNullExpressionValue(str, "sw.toString()");
      return str;
    }
    
    public final int utf8ByteSize(char param1Char) {
      if (param1Char >= '\000' && param1Char < '') {
        param1Char = '\001';
      } else if ('' <= param1Char && param1Char < 'ࠀ') {
        param1Char = '\002';
      } else {
        param1Char = '\003';
      } 
      return param1Char;
    }
    
    public final long utf8ByteSize(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "<this>");
      int i = param1String.length();
      long l = 0L;
      for (byte b = 0; b < i; b++)
        l += utf8ByteSize(param1String.charAt(b)); 
      return l;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\log\\util\Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */