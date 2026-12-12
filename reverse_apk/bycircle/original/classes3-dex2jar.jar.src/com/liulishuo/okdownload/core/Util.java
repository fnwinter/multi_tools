package com.liulishuo.okdownload.core;

import android.content.Context;
import android.database.Cursor;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.StatFs;
import android.util.Log;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.OkDownload;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointStoreOnCache;
import com.liulishuo.okdownload.core.breakpoint.DownloadStore;
import com.liulishuo.okdownload.core.connection.DownloadConnection;
import com.liulishuo.okdownload.core.connection.DownloadUrlConnection;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ThreadFactory;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class Util {
  public static final String ACCEPT_RANGES = "Accept-Ranges";
  
  public static final int CHUNKED_CONTENT_LENGTH = -1;
  
  public static final String CONTENT_DISPOSITION = "Content-Disposition";
  
  public static final String CONTENT_LENGTH = "Content-Length";
  
  public static final String CONTENT_RANGE = "Content-Range";
  
  public static final String ETAG = "Etag";
  
  public static final String IF_MATCH = "If-Match";
  
  public static final String METHOD_HEAD = "HEAD";
  
  public static final String RANGE = "Range";
  
  public static final int RANGE_NOT_SATISFIABLE = 416;
  
  public static final String TRANSFER_ENCODING = "Transfer-Encoding";
  
  public static final String USER_AGENT = "User-Agent";
  
  public static final String VALUE_CHUNKED = "chunked";
  
  private static Logger logger = new EmptyLogger();
  
  public static void addDefaultUserAgent(DownloadConnection paramDownloadConnection) {
    paramDownloadConnection.addHeader("User-Agent", "OkDownload/1.0.7");
  }
  
  public static void addRequestHeaderFields(Map<String, List<String>> paramMap, DownloadConnection paramDownloadConnection) {
    for (Map.Entry<String, List<String>> entry : paramMap.entrySet()) {
      String str = (String)entry.getKey();
      Iterator<String> iterator = ((List)entry.getValue()).iterator();
      while (iterator.hasNext())
        paramDownloadConnection.addHeader(str, iterator.next()); 
    } 
  }
  
  public static void addUserRequestHeaderField(Map<String, List<String>> paramMap, DownloadConnection paramDownloadConnection) throws IOException {
    inspectUserHeader(paramMap);
    addRequestHeaderFields(paramMap, paramDownloadConnection);
  }
  
  public static void assembleBlock(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo, long paramLong, boolean paramBoolean) {
    byte b1;
    if (OkDownload.with().downloadStrategy().isUseMultiBlock(paramBoolean)) {
      b1 = OkDownload.with().downloadStrategy().determineBlockCount(paramDownloadTask, paramLong);
    } else {
      b1 = 1;
    } 
    paramBreakpointInfo.resetBlockInfos();
    long l4 = b1;
    long l3 = paramLong / l4;
    long l2 = 0L;
    byte b2 = 0;
    long l1 = 0L;
    while (b2 < b1) {
      l2 += l1;
      if (b2 == 0) {
        l1 = paramLong % l4 + l3;
      } else {
        l1 = l3;
      } 
      paramBreakpointInfo.addBlock(new BlockInfo(l2, l1));
      b2++;
    } 
  }
  
  public static boolean checkPermission(String paramString) {
    boolean bool;
    if (OkDownload.with().context().checkCallingOrSelfPermission(paramString) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static DownloadConnection.Factory createDefaultConnectionFactory() {
    try {
      return Class.forName("com.liulishuo.okdownload.core.connection.DownloadOkHttp3Connection$Factory").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
    } catch (ClassNotFoundException|InstantiationException|IllegalAccessException|NoSuchMethodException|java.lang.reflect.InvocationTargetException classNotFoundException) {
      return (DownloadConnection.Factory)new DownloadUrlConnection.Factory();
    } 
  }
  
  public static DownloadStore createDefaultDatabase(Context paramContext) {
    try {
      return Class.forName("com.liulishuo.okdownload.core.breakpoint.BreakpointStoreOnSQLite").getDeclaredConstructor(new Class[] { Context.class }).newInstance(new Object[] { paramContext });
    } catch (ClassNotFoundException|InstantiationException|IllegalAccessException|NoSuchMethodException|java.lang.reflect.InvocationTargetException classNotFoundException) {
      return (DownloadStore)new BreakpointStoreOnCache();
    } 
  }
  
  public static DownloadStore createRemitDatabase(DownloadStore paramDownloadStore) {
    try {
      DownloadStore downloadStore = (DownloadStore)paramDownloadStore.getClass().getMethod("createRemitSelf", new Class[0]).invoke(paramDownloadStore, new Object[0]);
      paramDownloadStore = downloadStore;
    } catch (IllegalAccessException|NoSuchMethodException|java.lang.reflect.InvocationTargetException illegalAccessException) {}
    d("Util", "Get final download store is " + paramDownloadStore);
    return paramDownloadStore;
  }
  
  public static void d(String paramString1, String paramString2) {
    Logger logger = logger;
    if (logger != null) {
      logger.d(paramString1, paramString2);
      return;
    } 
    Log.d(paramString1, paramString2);
  }
  
  public static void e(String paramString1, String paramString2, Exception paramException) {
    Logger logger = logger;
    if (logger != null) {
      logger.e(paramString1, paramString2, paramException);
      return;
    } 
    Log.e(paramString1, paramString2, paramException);
  }
  
  public static void enableConsoleLog() {
    logger = null;
  }
  
  public static String getFilenameFromContentUri(Uri paramUri) {
    Cursor cursor = OkDownload.with().context().getContentResolver().query(paramUri, null, null, null, null);
    if (cursor != null)
      try {
        cursor.moveToFirst();
        return cursor.getString(cursor.getColumnIndex("_display_name"));
      } finally {
        cursor.close();
      }  
    return null;
  }
  
  public static long getFreeSpaceBytes(StatFs paramStatFs) {
    return paramStatFs.getAvailableBytes();
  }
  
  public static Logger getLogger() {
    return logger;
  }
  
  public static File getParentFile(File paramFile) {
    File file = paramFile.getParentFile();
    paramFile = file;
    if (file == null)
      paramFile = new File("/"); 
    return paramFile;
  }
  
  public static long getSizeFromContentUri(Uri paramUri) {
    Cursor cursor = OkDownload.with().context().getContentResolver().query(paramUri, null, null, null, null);
    if (cursor != null)
      try {
        cursor.moveToFirst();
        return cursor.getLong(cursor.getColumnIndex("_size"));
      } finally {
        cursor.close();
      }  
    return 0L;
  }
  
  public static String humanReadableBytes(long paramLong, boolean paramBoolean) {
    if (paramBoolean) {
      i = 1000;
    } else {
      i = 1024;
    } 
    if (paramLong < i)
      return paramLong + " B"; 
    double d1 = paramLong;
    double d3 = Math.log(d1);
    double d2 = i;
    int i = (int)(d3 / Math.log(d2));
    StringBuilder stringBuilder = new StringBuilder();
    if (paramBoolean) {
      str = "kMGTPE";
    } else {
      str = "KMGTPE";
    } 
    stringBuilder = stringBuilder.append(str.charAt(i - 1));
    if (paramBoolean) {
      str = "";
    } else {
      str = "i";
    } 
    String str = stringBuilder.append(str).toString();
    return String.format(Locale.ENGLISH, "%.1f %sB", new Object[] { Double.valueOf(d1 / Math.pow(d2, i)), str });
  }
  
  public static void i(String paramString1, String paramString2) {
    Logger logger = logger;
    if (logger != null) {
      logger.i(paramString1, paramString2);
      return;
    } 
    Log.i(paramString1, paramString2);
  }
  
  public static void inspectUserHeader(Map<String, List<String>> paramMap) throws IOException {
    if (!paramMap.containsKey("If-Match") && !paramMap.containsKey("Range"))
      return; 
    throw new IOException("If-Match and Range only can be handle by internal!");
  }
  
  public static boolean isCorrectFull(long paramLong1, long paramLong2) {
    boolean bool;
    if (paramLong1 == paramLong2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isEmpty(CharSequence paramCharSequence) {
    return (paramCharSequence == null || paramCharSequence.length() == 0);
  }
  
  public static boolean isNetworkAvailable(ConnectivityManager paramConnectivityManager) {
    boolean bool = true;
    if (paramConnectivityManager == null) {
      w("Util", "failed to get connectivity manager!");
      return true;
    } 
    NetworkInfo networkInfo = paramConnectivityManager.getActiveNetworkInfo();
    if (networkInfo == null || !networkInfo.isConnected())
      bool = false; 
    return bool;
  }
  
  public static boolean isNetworkNotOnWifiType(ConnectivityManager paramConnectivityManager) {
    boolean bool2 = true;
    if (paramConnectivityManager == null) {
      w("Util", "failed to get connectivity manager!");
      return true;
    } 
    NetworkInfo networkInfo = paramConnectivityManager.getActiveNetworkInfo();
    boolean bool1 = bool2;
    if (networkInfo != null)
      if (networkInfo.getType() != 1) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  public static boolean isUriContentScheme(Uri paramUri) {
    return paramUri.getScheme().equals("content");
  }
  
  public static boolean isUriFileScheme(Uri paramUri) {
    return paramUri.getScheme().equals("file");
  }
  
  public static String md5(String paramString) {
    // Byte code:
    //   0: ldc_w 'MD5'
    //   3: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/MessageDigest;
    //   6: aload_0
    //   7: ldc_w 'UTF-8'
    //   10: invokevirtual getBytes : (Ljava/lang/String;)[B
    //   13: invokevirtual digest : ([B)[B
    //   16: astore_0
    //   17: goto -> 23
    //   20: astore_0
    //   21: aconst_null
    //   22: astore_0
    //   23: aload_0
    //   24: ifnull -> 94
    //   27: new java/lang/StringBuilder
    //   30: dup
    //   31: aload_0
    //   32: arraylength
    //   33: iconst_2
    //   34: imul
    //   35: invokespecial <init> : (I)V
    //   38: astore #4
    //   40: aload_0
    //   41: arraylength
    //   42: istore_2
    //   43: iconst_0
    //   44: istore_1
    //   45: iload_1
    //   46: iload_2
    //   47: if_icmpge -> 88
    //   50: aload_0
    //   51: iload_1
    //   52: baload
    //   53: sipush #255
    //   56: iand
    //   57: istore_3
    //   58: iload_3
    //   59: bipush #16
    //   61: if_icmpge -> 72
    //   64: aload #4
    //   66: bipush #48
    //   68: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   71: pop
    //   72: aload #4
    //   74: iload_3
    //   75: invokestatic toHexString : (I)Ljava/lang/String;
    //   78: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   81: pop
    //   82: iinc #1, 1
    //   85: goto -> 45
    //   88: aload #4
    //   90: invokevirtual toString : ()Ljava/lang/String;
    //   93: areturn
    //   94: aconst_null
    //   95: areturn
    // Exception table:
    //   from	to	target	type
    //   0	17	20	java/security/NoSuchAlgorithmException
    //   0	17	20	java/io/UnsupportedEncodingException
  }
  
  public static long parseContentLength(String paramString) {
    if (paramString == null)
      return -1L; 
    try {
      return Long.parseLong(paramString);
    } catch (NumberFormatException numberFormatException) {
      d("Util", "parseContentLength failed parse for '" + paramString + "'");
      return -1L;
    } 
  }
  
  public static long parseContentLengthFromContentRange(String paramString) {
    if (paramString != null && paramString.length() != 0)
      try {
        Matcher matcher = Pattern.compile("bytes (\\d+)-(\\d+)/\\d+").matcher(paramString);
        if (matcher.find()) {
          long l2 = Long.parseLong(matcher.group(1));
          long l1 = Long.parseLong(matcher.group(2));
          return l1 - l2 + 1L;
        } 
      } catch (Exception exception) {
        w("Util", "parse content-length from content-range failed " + exception);
      }  
    return -1L;
  }
  
  public static void resetBlockIfDirty(BlockInfo paramBlockInfo) {
    if (paramBlockInfo.getCurrentOffset() < 0L || paramBlockInfo.getCurrentOffset() > paramBlockInfo.getContentLength()) {
      w("resetBlockIfDirty", "block is dirty so have to reset: " + paramBlockInfo);
      paramBlockInfo.resetBlock();
    } 
  }
  
  public static void setLogger(Logger paramLogger) {
    logger = paramLogger;
  }
  
  public static ThreadFactory threadFactory(final String name, final boolean daemon) {
    return new ThreadFactory() {
        final boolean val$daemon;
        
        final String val$name;
        
        public Thread newThread(Runnable param1Runnable) {
          param1Runnable = new Thread(param1Runnable, name);
          param1Runnable.setDaemon(daemon);
          return (Thread)param1Runnable;
        }
      };
  }
  
  public static void w(String paramString1, String paramString2) {
    Logger logger = logger;
    if (logger != null) {
      logger.w(paramString1, paramString2);
      return;
    } 
    Log.w(paramString1, paramString2);
  }
  
  public static class EmptyLogger implements Logger {
    public void d(String param1String1, String param1String2) {}
    
    public void e(String param1String1, String param1String2, Exception param1Exception) {}
    
    public void i(String param1String1, String param1String2) {}
    
    public void w(String param1String1, String param1String2) {}
  }
  
  public static interface Logger {
    void d(String param1String1, String param1String2);
    
    void e(String param1String1, String param1String2, Exception param1Exception);
    
    void i(String param1String1, String param1String2);
    
    void w(String param1String1, String param1String2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\Util.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */