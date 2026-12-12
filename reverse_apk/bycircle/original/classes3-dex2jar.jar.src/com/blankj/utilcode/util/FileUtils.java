package com.blankj.utilcode.util;

import android.content.Intent;
import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import android.os.Build;
import android.os.StatFs;
import android.text.TextUtils;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileFilter;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import javax.net.ssl.HttpsURLConnection;

public final class FileUtils {
  private static final String LINE_SEP = System.getProperty("line.separator");
  
  private FileUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static boolean copy(File paramFile1, File paramFile2) {
    return copy(paramFile1, paramFile2, (OnReplaceListener)null);
  }
  
  public static boolean copy(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return (paramFile1 == null) ? false : (paramFile1.isDirectory() ? copyDir(paramFile1, paramFile2, paramOnReplaceListener) : copyFile(paramFile1, paramFile2, paramOnReplaceListener));
  }
  
  public static boolean copy(String paramString1, String paramString2) {
    return copy(getFileByPath(paramString1), getFileByPath(paramString2), (OnReplaceListener)null);
  }
  
  public static boolean copy(String paramString1, String paramString2, OnReplaceListener paramOnReplaceListener) {
    return copy(getFileByPath(paramString1), getFileByPath(paramString2), paramOnReplaceListener);
  }
  
  private static boolean copyDir(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return copyOrMoveDir(paramFile1, paramFile2, paramOnReplaceListener, false);
  }
  
  private static boolean copyFile(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return copyOrMoveFile(paramFile1, paramFile2, paramOnReplaceListener, false);
  }
  
  private static boolean copyOrMoveDir(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener, boolean paramBoolean) {
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (paramFile1 != null)
      if (paramFile2 == null) {
        bool1 = bool2;
      } else {
        String str2 = paramFile1.getPath() + File.separator;
        String str1 = paramFile2.getPath() + File.separator;
        if (str1.contains(str2))
          return false; 
        bool1 = bool2;
        if (paramFile1.exists())
          if (!paramFile1.isDirectory()) {
            bool1 = bool2;
          } else {
            if (!createOrExistsDir(paramFile2))
              return false; 
            File[] arrayOfFile = paramFile1.listFiles();
            if (arrayOfFile != null && arrayOfFile.length > 0) {
              int i = arrayOfFile.length;
              for (byte b = 0; b < i; b++) {
                File file = arrayOfFile[b];
                paramFile2 = new File(str1 + file.getName());
                if (file.isFile()) {
                  if (!copyOrMoveFile(file, paramFile2, paramOnReplaceListener, paramBoolean))
                    return false; 
                } else if (file.isDirectory() && !copyOrMoveDir(file, paramFile2, paramOnReplaceListener, paramBoolean)) {
                  return false;
                } 
              } 
            } 
            if (paramBoolean) {
              bool1 = bool2;
              if (deleteDir(paramFile1))
                bool1 = true; 
              return bool1;
            } 
            bool1 = true;
          }  
      }  
    return bool1;
  }
  
  private static boolean copyOrMoveFile(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener, boolean paramBoolean) {
    boolean bool = false;
    if (paramFile1 != null && paramFile2 != null) {
      if (paramFile1.equals(paramFile2))
        return false; 
      if (paramFile1.exists() && paramFile1.isFile()) {
        if (paramFile2.exists())
          if (paramOnReplaceListener == null || paramOnReplaceListener.onReplace(paramFile1, paramFile2)) {
            if (!paramFile2.delete())
              return false; 
          } else {
            return true;
          }  
        if (!createOrExistsDir(paramFile2.getParentFile()))
          return false; 
        try {
          String str = paramFile2.getAbsolutePath();
          FileInputStream fileInputStream = new FileInputStream();
          this(paramFile1);
          null = bool;
          if (UtilsBridge.writeFileFromIS(str, fileInputStream)) {
            if (paramBoolean) {
              paramBoolean = deleteFile(paramFile1);
              null = bool;
              return paramBoolean ? true : null;
            } 
          } else {
            return null;
          } 
          return true;
        } catch (FileNotFoundException fileNotFoundException) {
          fileNotFoundException.printStackTrace();
        } 
      } 
    } 
    return false;
  }
  
  public static boolean createFileByDeleteOldFile(File paramFile) {
    if (paramFile == null)
      return false; 
    if (paramFile.exists() && !paramFile.delete())
      return false; 
    if (!createOrExistsDir(paramFile.getParentFile()))
      return false; 
    try {
      return paramFile.createNewFile();
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return false;
    } 
  }
  
  public static boolean createFileByDeleteOldFile(String paramString) {
    return createFileByDeleteOldFile(getFileByPath(paramString));
  }
  
  public static boolean createOrExistsDir(File paramFile) {
    boolean bool;
    if (paramFile != null && (paramFile.exists() ? paramFile.isDirectory() : paramFile.mkdirs())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean createOrExistsDir(String paramString) {
    return createOrExistsDir(getFileByPath(paramString));
  }
  
  public static boolean createOrExistsFile(File paramFile) {
    if (paramFile == null)
      return false; 
    if (paramFile.exists())
      return paramFile.isFile(); 
    if (!createOrExistsDir(paramFile.getParentFile()))
      return false; 
    try {
      return paramFile.createNewFile();
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return false;
    } 
  }
  
  public static boolean createOrExistsFile(String paramString) {
    return createOrExistsFile(getFileByPath(paramString));
  }
  
  public static boolean delete(File paramFile) {
    return (paramFile == null) ? false : (paramFile.isDirectory() ? deleteDir(paramFile) : deleteFile(paramFile));
  }
  
  public static boolean delete(String paramString) {
    return delete(getFileByPath(paramString));
  }
  
  public static boolean deleteAllInDir(File paramFile) {
    return deleteFilesInDirWithFilter(paramFile, new FileFilter() {
          public boolean accept(File param1File) {
            return true;
          }
        });
  }
  
  public static boolean deleteAllInDir(String paramString) {
    return deleteAllInDir(getFileByPath(paramString));
  }
  
  private static boolean deleteDir(File paramFile) {
    if (paramFile == null)
      return false; 
    if (!paramFile.exists())
      return true; 
    if (!paramFile.isDirectory())
      return false; 
    File[] arrayOfFile = paramFile.listFiles();
    if (arrayOfFile != null && arrayOfFile.length > 0) {
      int i = arrayOfFile.length;
      for (byte b = 0; b < i; b++) {
        File file = arrayOfFile[b];
        if (file.isFile()) {
          if (!file.delete())
            return false; 
        } else if (file.isDirectory() && !deleteDir(file)) {
          return false;
        } 
      } 
    } 
    return paramFile.delete();
  }
  
  private static boolean deleteFile(File paramFile) {
    boolean bool;
    if (paramFile != null && (!paramFile.exists() || (paramFile.isFile() && paramFile.delete()))) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean deleteFilesInDir(File paramFile) {
    return deleteFilesInDirWithFilter(paramFile, new FileFilter() {
          public boolean accept(File param1File) {
            return param1File.isFile();
          }
        });
  }
  
  public static boolean deleteFilesInDir(String paramString) {
    return deleteFilesInDir(getFileByPath(paramString));
  }
  
  public static boolean deleteFilesInDirWithFilter(File paramFile, FileFilter paramFileFilter) {
    if (paramFile == null || paramFileFilter == null)
      return false; 
    if (!paramFile.exists())
      return true; 
    if (!paramFile.isDirectory())
      return false; 
    File[] arrayOfFile = paramFile.listFiles();
    if (arrayOfFile != null && arrayOfFile.length != 0) {
      int i = arrayOfFile.length;
      for (byte b = 0; b < i; b++) {
        File file = arrayOfFile[b];
        if (paramFileFilter.accept(file))
          if (file.isFile()) {
            if (!file.delete())
              return false; 
          } else if (file.isDirectory() && !deleteDir(file)) {
            return false;
          }  
      } 
    } 
    return true;
  }
  
  public static boolean deleteFilesInDirWithFilter(String paramString, FileFilter paramFileFilter) {
    return deleteFilesInDirWithFilter(getFileByPath(paramString), paramFileFilter);
  }
  
  private static long getDirLength(File paramFile) {
    boolean bool = isDir(paramFile);
    long l1 = 0L;
    if (!bool)
      return 0L; 
    File[] arrayOfFile = paramFile.listFiles();
    long l2 = l1;
    if (arrayOfFile != null) {
      l2 = l1;
      if (arrayOfFile.length > 0) {
        int i = arrayOfFile.length;
        byte b = 0;
        while (true) {
          l2 = l1;
          if (b < i) {
            paramFile = arrayOfFile[b];
            if (paramFile.isDirectory()) {
              l2 = getDirLength(paramFile);
            } else {
              l2 = paramFile.length();
            } 
            l1 += l2;
            b++;
            continue;
          } 
          break;
        } 
      } 
    } 
    return l2;
  }
  
  public static String getDirName(File paramFile) {
    return (paramFile == null) ? "" : getDirName(paramFile.getAbsolutePath());
  }
  
  public static String getDirName(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    String str = "";
    if (bool)
      return ""; 
    int i = paramString.lastIndexOf(File.separator);
    if (i == -1) {
      paramString = str;
    } else {
      paramString = paramString.substring(0, i + 1);
    } 
    return paramString;
  }
  
  private static String getDirSize(File paramFile) {
    String str;
    long l = getDirLength(paramFile);
    if (l == -1L) {
      str = "";
    } else {
      str = UtilsBridge.byte2FitMemorySize(l);
    } 
    return str;
  }
  
  public static File getFileByPath(String paramString) {
    File file;
    if (UtilsBridge.isSpace(paramString)) {
      paramString = null;
    } else {
      file = new File(paramString);
    } 
    return file;
  }
  
  public static String getFileCharsetSimple(File paramFile) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 7
    //   4: ldc ''
    //   6: areturn
    //   7: aload_0
    //   8: invokestatic isUtf8 : (Ljava/io/File;)Z
    //   11: ifeq -> 17
    //   14: ldc 'UTF-8'
    //   16: areturn
    //   17: aconst_null
    //   18: astore #5
    //   20: aconst_null
    //   21: astore #6
    //   23: aload #6
    //   25: astore_3
    //   26: new java/io/BufferedInputStream
    //   29: astore #4
    //   31: aload #6
    //   33: astore_3
    //   34: new java/io/FileInputStream
    //   37: astore #7
    //   39: aload #6
    //   41: astore_3
    //   42: aload #7
    //   44: aload_0
    //   45: invokespecial <init> : (Ljava/io/File;)V
    //   48: aload #6
    //   50: astore_3
    //   51: aload #4
    //   53: aload #7
    //   55: invokespecial <init> : (Ljava/io/InputStream;)V
    //   58: aload #4
    //   60: invokevirtual read : ()I
    //   63: istore_1
    //   64: aload #4
    //   66: invokevirtual read : ()I
    //   69: istore_2
    //   70: iload_1
    //   71: bipush #8
    //   73: ishl
    //   74: iload_2
    //   75: iadd
    //   76: istore_1
    //   77: aload #4
    //   79: invokevirtual close : ()V
    //   82: goto -> 144
    //   85: astore_0
    //   86: aload_0
    //   87: invokevirtual printStackTrace : ()V
    //   90: goto -> 144
    //   93: astore_0
    //   94: aload #4
    //   96: astore_3
    //   97: goto -> 165
    //   100: astore_3
    //   101: aload #4
    //   103: astore_0
    //   104: aload_3
    //   105: astore #4
    //   107: goto -> 119
    //   110: astore_0
    //   111: goto -> 165
    //   114: astore #4
    //   116: aload #5
    //   118: astore_0
    //   119: aload_0
    //   120: astore_3
    //   121: aload #4
    //   123: invokevirtual printStackTrace : ()V
    //   126: aload_0
    //   127: ifnull -> 142
    //   130: aload_0
    //   131: invokevirtual close : ()V
    //   134: goto -> 142
    //   137: astore_0
    //   138: aload_0
    //   139: invokevirtual printStackTrace : ()V
    //   142: iconst_0
    //   143: istore_1
    //   144: iload_1
    //   145: ldc 65279
    //   147: if_icmpeq -> 162
    //   150: iload_1
    //   151: ldc 65534
    //   153: if_icmpeq -> 159
    //   156: ldc 'GBK'
    //   158: areturn
    //   159: ldc 'Unicode'
    //   161: areturn
    //   162: ldc 'UTF-16BE'
    //   164: areturn
    //   165: aload_3
    //   166: ifnull -> 181
    //   169: aload_3
    //   170: invokevirtual close : ()V
    //   173: goto -> 181
    //   176: astore_3
    //   177: aload_3
    //   178: invokevirtual printStackTrace : ()V
    //   181: aload_0
    //   182: athrow
    // Exception table:
    //   from	to	target	type
    //   26	31	114	java/io/IOException
    //   26	31	110	finally
    //   34	39	114	java/io/IOException
    //   34	39	110	finally
    //   42	48	114	java/io/IOException
    //   42	48	110	finally
    //   51	58	114	java/io/IOException
    //   51	58	110	finally
    //   58	70	100	java/io/IOException
    //   58	70	93	finally
    //   77	82	85	java/io/IOException
    //   121	126	110	finally
    //   130	134	137	java/io/IOException
    //   169	173	176	java/io/IOException
  }
  
  public static String getFileCharsetSimple(String paramString) {
    return getFileCharsetSimple(getFileByPath(paramString));
  }
  
  public static String getFileExtension(File paramFile) {
    return (paramFile == null) ? "" : getFileExtension(paramFile.getPath());
  }
  
  public static String getFileExtension(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return ""; 
    int i = paramString.lastIndexOf('.');
    int j = paramString.lastIndexOf(File.separator);
    return (i == -1 || j >= i) ? "" : paramString.substring(i + 1);
  }
  
  public static long getFileLastModified(File paramFile) {
    return (paramFile == null) ? -1L : paramFile.lastModified();
  }
  
  public static long getFileLastModified(String paramString) {
    return getFileLastModified(getFileByPath(paramString));
  }
  
  private static long getFileLength(File paramFile) {
    return !isFile(paramFile) ? -1L : paramFile.length();
  }
  
  public static long getFileLength(String paramString) {
    if (paramString.matches("[a-zA-z]+://[^\\s]*"))
      try {
        URL uRL = new URL();
        this(paramString);
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection)uRL.openConnection();
        httpsURLConnection.setRequestProperty("Accept-Encoding", "identity");
        httpsURLConnection.connect();
        if (httpsURLConnection.getResponseCode() == 200) {
          int i = httpsURLConnection.getContentLength();
          return i;
        } 
        return -1L;
      } catch (IOException iOException) {
        iOException.printStackTrace();
      }  
    return getFileLength(getFileByPath(paramString));
  }
  
  public static int getFileLines(File paramFile) {
    // Byte code:
    //   0: iconst_1
    //   1: istore_1
    //   2: iconst_1
    //   3: istore #4
    //   5: iconst_1
    //   6: istore_2
    //   7: iconst_1
    //   8: istore_3
    //   9: aconst_null
    //   10: astore #8
    //   12: aconst_null
    //   13: astore #9
    //   15: aload #9
    //   17: astore #6
    //   19: new java/io/BufferedInputStream
    //   22: astore #7
    //   24: aload #9
    //   26: astore #6
    //   28: new java/io/FileInputStream
    //   31: astore #10
    //   33: aload #9
    //   35: astore #6
    //   37: aload #10
    //   39: aload_0
    //   40: invokespecial <init> : (Ljava/io/File;)V
    //   43: aload #9
    //   45: astore #6
    //   47: aload #7
    //   49: aload #10
    //   51: invokespecial <init> : (Ljava/io/InputStream;)V
    //   54: iload #4
    //   56: istore_2
    //   57: sipush #1024
    //   60: newarray byte
    //   62: astore_0
    //   63: iload #4
    //   65: istore_2
    //   66: getstatic com/blankj/utilcode/util/FileUtils.LINE_SEP : Ljava/lang/String;
    //   69: ldc_w '\\n'
    //   72: invokevirtual endsWith : (Ljava/lang/String;)Z
    //   75: ifeq -> 136
    //   78: iload_3
    //   79: istore_1
    //   80: iload_1
    //   81: istore_2
    //   82: aload #7
    //   84: aload_0
    //   85: iconst_0
    //   86: sipush #1024
    //   89: invokevirtual read : ([BII)I
    //   92: istore #4
    //   94: iload_1
    //   95: istore_2
    //   96: iload #4
    //   98: iconst_m1
    //   99: if_icmpeq -> 196
    //   102: iconst_0
    //   103: istore_3
    //   104: iload_1
    //   105: istore_2
    //   106: iload_2
    //   107: istore_1
    //   108: iload_3
    //   109: iload #4
    //   111: if_icmpge -> 80
    //   114: iload_2
    //   115: istore_1
    //   116: aload_0
    //   117: iload_3
    //   118: baload
    //   119: bipush #10
    //   121: if_icmpne -> 128
    //   124: iload_2
    //   125: iconst_1
    //   126: iadd
    //   127: istore_1
    //   128: iinc #3, 1
    //   131: iload_1
    //   132: istore_2
    //   133: goto -> 106
    //   136: iload_1
    //   137: istore_2
    //   138: aload #7
    //   140: aload_0
    //   141: iconst_0
    //   142: sipush #1024
    //   145: invokevirtual read : ([BII)I
    //   148: istore #4
    //   150: iload_1
    //   151: istore_2
    //   152: iload #4
    //   154: iconst_m1
    //   155: if_icmpeq -> 196
    //   158: iconst_0
    //   159: istore_3
    //   160: iload_1
    //   161: istore_2
    //   162: iload_2
    //   163: istore_1
    //   164: iload_3
    //   165: iload #4
    //   167: if_icmpge -> 136
    //   170: aload_0
    //   171: iload_3
    //   172: baload
    //   173: istore #5
    //   175: iload_2
    //   176: istore_1
    //   177: iload #5
    //   179: bipush #13
    //   181: if_icmpne -> 188
    //   184: iload_2
    //   185: iconst_1
    //   186: iadd
    //   187: istore_1
    //   188: iinc #3, 1
    //   191: iload_1
    //   192: istore_2
    //   193: goto -> 162
    //   196: iload_2
    //   197: istore_1
    //   198: aload #7
    //   200: invokevirtual close : ()V
    //   203: iload_2
    //   204: istore_1
    //   205: goto -> 267
    //   208: astore_0
    //   209: aload_0
    //   210: invokevirtual printStackTrace : ()V
    //   213: goto -> 267
    //   216: astore_0
    //   217: aload #7
    //   219: astore #6
    //   221: goto -> 269
    //   224: astore #6
    //   226: aload #7
    //   228: astore_0
    //   229: aload #6
    //   231: astore #7
    //   233: goto -> 245
    //   236: astore_0
    //   237: goto -> 269
    //   240: astore #7
    //   242: aload #8
    //   244: astore_0
    //   245: aload_0
    //   246: astore #6
    //   248: aload #7
    //   250: invokevirtual printStackTrace : ()V
    //   253: iload_2
    //   254: istore_1
    //   255: aload_0
    //   256: ifnull -> 267
    //   259: iload_2
    //   260: istore_1
    //   261: aload_0
    //   262: invokevirtual close : ()V
    //   265: iload_2
    //   266: istore_1
    //   267: iload_1
    //   268: ireturn
    //   269: aload #6
    //   271: ifnull -> 289
    //   274: aload #6
    //   276: invokevirtual close : ()V
    //   279: goto -> 289
    //   282: astore #6
    //   284: aload #6
    //   286: invokevirtual printStackTrace : ()V
    //   289: aload_0
    //   290: athrow
    // Exception table:
    //   from	to	target	type
    //   19	24	240	java/io/IOException
    //   19	24	236	finally
    //   28	33	240	java/io/IOException
    //   28	33	236	finally
    //   37	43	240	java/io/IOException
    //   37	43	236	finally
    //   47	54	240	java/io/IOException
    //   47	54	236	finally
    //   57	63	224	java/io/IOException
    //   57	63	216	finally
    //   66	78	224	java/io/IOException
    //   66	78	216	finally
    //   82	94	224	java/io/IOException
    //   82	94	216	finally
    //   138	150	224	java/io/IOException
    //   138	150	216	finally
    //   198	203	208	java/io/IOException
    //   248	253	236	finally
    //   261	265	208	java/io/IOException
    //   274	279	282	java/io/IOException
  }
  
  public static int getFileLines(String paramString) {
    return getFileLines(getFileByPath(paramString));
  }
  
  public static byte[] getFileMD5(File paramFile) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_2
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: aconst_null
    //   7: areturn
    //   8: new java/io/FileInputStream
    //   11: astore_3
    //   12: aload_3
    //   13: aload_0
    //   14: invokespecial <init> : (Ljava/io/File;)V
    //   17: ldc_w 'MD5'
    //   20: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/MessageDigest;
    //   23: astore_0
    //   24: new java/security/DigestInputStream
    //   27: astore_1
    //   28: aload_1
    //   29: aload_3
    //   30: aload_0
    //   31: invokespecial <init> : (Ljava/io/InputStream;Ljava/security/MessageDigest;)V
    //   34: aload_1
    //   35: astore_0
    //   36: ldc_w 262144
    //   39: newarray byte
    //   41: astore_2
    //   42: aload_1
    //   43: astore_0
    //   44: aload_1
    //   45: aload_2
    //   46: invokevirtual read : ([B)I
    //   49: ifgt -> 42
    //   52: aload_1
    //   53: astore_0
    //   54: aload_1
    //   55: invokevirtual getMessageDigest : ()Ljava/security/MessageDigest;
    //   58: invokevirtual digest : ()[B
    //   61: astore_2
    //   62: aload_1
    //   63: invokevirtual close : ()V
    //   66: goto -> 74
    //   69: astore_0
    //   70: aload_0
    //   71: invokevirtual printStackTrace : ()V
    //   74: aload_2
    //   75: areturn
    //   76: astore_2
    //   77: goto -> 97
    //   80: astore_2
    //   81: goto -> 97
    //   84: astore_0
    //   85: aload_2
    //   86: astore_1
    //   87: goto -> 128
    //   90: astore_2
    //   91: goto -> 95
    //   94: astore_2
    //   95: aconst_null
    //   96: astore_1
    //   97: aload_1
    //   98: astore_0
    //   99: aload_2
    //   100: invokevirtual printStackTrace : ()V
    //   103: aload_1
    //   104: ifnull -> 119
    //   107: aload_1
    //   108: invokevirtual close : ()V
    //   111: goto -> 119
    //   114: astore_0
    //   115: aload_0
    //   116: invokevirtual printStackTrace : ()V
    //   119: aconst_null
    //   120: areturn
    //   121: astore_1
    //   122: aload_0
    //   123: astore_2
    //   124: aload_1
    //   125: astore_0
    //   126: aload_2
    //   127: astore_1
    //   128: aload_1
    //   129: ifnull -> 144
    //   132: aload_1
    //   133: invokevirtual close : ()V
    //   136: goto -> 144
    //   139: astore_1
    //   140: aload_1
    //   141: invokevirtual printStackTrace : ()V
    //   144: aload_0
    //   145: athrow
    // Exception table:
    //   from	to	target	type
    //   8	34	94	java/security/NoSuchAlgorithmException
    //   8	34	90	java/io/IOException
    //   8	34	84	finally
    //   36	42	80	java/security/NoSuchAlgorithmException
    //   36	42	76	java/io/IOException
    //   36	42	121	finally
    //   44	52	80	java/security/NoSuchAlgorithmException
    //   44	52	76	java/io/IOException
    //   44	52	121	finally
    //   54	62	80	java/security/NoSuchAlgorithmException
    //   54	62	76	java/io/IOException
    //   54	62	121	finally
    //   62	66	69	java/io/IOException
    //   99	103	121	finally
    //   107	111	114	java/io/IOException
    //   132	136	139	java/io/IOException
  }
  
  public static byte[] getFileMD5(String paramString) {
    return getFileMD5(getFileByPath(paramString));
  }
  
  public static String getFileMD5ToString(File paramFile) {
    return UtilsBridge.bytes2HexString(getFileMD5(paramFile));
  }
  
  public static String getFileMD5ToString(String paramString) {
    File file;
    if (UtilsBridge.isSpace(paramString)) {
      paramString = null;
    } else {
      file = new File(paramString);
    } 
    return getFileMD5ToString(file);
  }
  
  public static String getFileName(File paramFile) {
    return (paramFile == null) ? "" : getFileName(paramFile.getAbsolutePath());
  }
  
  public static String getFileName(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return ""; 
    int i = paramString.lastIndexOf(File.separator);
    if (i != -1)
      paramString = paramString.substring(i + 1); 
    return paramString;
  }
  
  public static String getFileNameNoExtension(File paramFile) {
    return (paramFile == null) ? "" : getFileNameNoExtension(paramFile.getPath());
  }
  
  public static String getFileNameNoExtension(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return ""; 
    int i = paramString.lastIndexOf('.');
    int j = paramString.lastIndexOf(File.separator);
    if (j == -1) {
      if (i != -1)
        paramString = paramString.substring(0, i); 
      return paramString;
    } 
    return (i == -1 || j > i) ? paramString.substring(j + 1) : paramString.substring(j + 1, i);
  }
  
  private static String getFileSize(File paramFile) {
    String str;
    long l = getFileLength(paramFile);
    if (l == -1L) {
      str = "";
    } else {
      str = UtilsBridge.byte2FitMemorySize(l);
    } 
    return str;
  }
  
  public static long getFsAvailableSize(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return 0L; 
    StatFs statFs = new StatFs(paramString);
    return statFs.getBlockSizeLong() * statFs.getAvailableBlocksLong();
  }
  
  public static long getFsTotalSize(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return 0L; 
    StatFs statFs = new StatFs(paramString);
    return statFs.getBlockSizeLong() * statFs.getBlockCountLong();
  }
  
  public static long getLength(File paramFile) {
    return (paramFile == null) ? 0L : (paramFile.isDirectory() ? getDirLength(paramFile) : getFileLength(paramFile));
  }
  
  public static long getLength(String paramString) {
    return getLength(getFileByPath(paramString));
  }
  
  public static String getSize(File paramFile) {
    return (paramFile == null) ? "" : (paramFile.isDirectory() ? getDirSize(paramFile) : getFileSize(paramFile));
  }
  
  public static String getSize(String paramString) {
    return getSize(getFileByPath(paramString));
  }
  
  public static boolean isDir(File paramFile) {
    boolean bool;
    if (paramFile != null && paramFile.exists() && paramFile.isDirectory()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isDir(String paramString) {
    return isDir(getFileByPath(paramString));
  }
  
  public static boolean isFile(File paramFile) {
    boolean bool;
    if (paramFile != null && paramFile.exists() && paramFile.isFile()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isFile(String paramString) {
    return isFile(getFileByPath(paramString));
  }
  
  public static boolean isFileExists(File paramFile) {
    return (paramFile == null) ? false : (paramFile.exists() ? true : isFileExists(paramFile.getAbsolutePath()));
  }
  
  public static boolean isFileExists(String paramString) {
    File file = getFileByPath(paramString);
    return (file == null) ? false : (file.exists() ? true : isFileExistsApi29(paramString));
  }
  
  private static boolean isFileExistsApi29(String paramString) {
    if (Build.VERSION.SDK_INT >= 29)
      try {
        Uri uri = Uri.parse(paramString);
        AssetFileDescriptor assetFileDescriptor = Utils.getApp().getContentResolver().openAssetFileDescriptor(uri, "r");
        if (assetFileDescriptor == null)
          return false; 
        try {
          assetFileDescriptor.close();
        } catch (IOException iOException) {}
      } catch (FileNotFoundException fileNotFoundException) {} 
    return false;
  }
  
  private static int isUtf8(byte[] paramArrayOfbyte) {
    int k;
    if (paramArrayOfbyte.length > 3 && paramArrayOfbyte[0] == -17 && paramArrayOfbyte[1] == -69 && paramArrayOfbyte[2] == -65)
      return 100; 
    int i1 = paramArrayOfbyte.length;
    int j = 0;
    int n = 0;
    int m = n;
    int i = m;
    while (j < i1) {
      int i2;
      int i3;
      int i4 = paramArrayOfbyte[j];
      if (i4 == -1 || (i4 & 0xFFFFFFFE) == -2)
        return 0; 
      if (!i) {
        int i5;
        int i6;
        if ((i4 & 0x7F) == i4 && i4 != 0) {
          i6 = n + 1;
          i5 = m;
          i3 = i;
        } else {
          i6 = n;
          i5 = m;
          i3 = i;
          if ((i4 & 0xFFFFFFC0) == -64) {
            i3 = 0;
            while (i3 < 8) {
              i5 = (byte)(128 >> i3);
              if ((paramArrayOfbyte[j] & i5) == i5) {
                i = i3;
                i3++;
              } 
            } 
            i5 = m + 1;
            i3 = i;
            i6 = n;
          } 
        } 
        j++;
        n = i6;
        m = i5;
        i = i3;
        continue;
      } 
      if (paramArrayOfbyte.length - j > i) {
        i3 = i;
      } else {
        i3 = paramArrayOfbyte.length - j;
      } 
      byte b = 0;
      i = 0;
      while (b < i3) {
        int i6;
        byte b1 = paramArrayOfbyte[j + b];
        i4 = n;
        int i5 = i;
        if ((b1 & Byte.MIN_VALUE) != -128) {
          i = n;
          if ((b1 & Byte.MAX_VALUE) == b1) {
            i = n;
            if (paramArrayOfbyte[j] != 0)
              i = n + 1; 
          } 
          i5 = 1;
          i6 = i;
        } 
        b++;
        n = i6;
        i2 = i5;
      } 
      if (i2 != 0) {
        m--;
        j++;
      } else {
        k = m + i3;
        j += i3;
      } 
      boolean bool = false;
    } 
    return (n == i1) ? 100 : (int)((k + n) / i1 * 100.0F);
  }
  
  public static boolean isUtf8(File paramFile) {
    boolean bool = false;
    if (paramFile == null)
      return false; 
    File file2 = null;
    IOException iOException3 = null;
    IOException iOException1 = iOException3;
    try {
      byte[] arrayOfByte = new byte[24];
      iOException1 = iOException3;
      BufferedInputStream bufferedInputStream = new BufferedInputStream();
      iOException1 = iOException3;
      FileInputStream fileInputStream = new FileInputStream();
      iOException1 = iOException3;
      this(paramFile);
      iOException1 = iOException3;
      this(fileInputStream);
      try {
        int i = bufferedInputStream.read(arrayOfByte);
        if (i != -1) {
          byte[] arrayOfByte1 = new byte[i];
          System.arraycopy(arrayOfByte, 0, arrayOfByte1, 0, i);
          i = isUtf8(arrayOfByte1);
          if (i == 100)
            bool = true; 
          return bool;
        } 
        return false;
      } catch (IOException iOException) {
        BufferedInputStream bufferedInputStream1 = bufferedInputStream;
      } finally {
        paramFile = null;
      } 
    } catch (IOException iOException2) {
      paramFile = file2;
    } finally {}
    File file1 = paramFile;
    iOException2.printStackTrace();
    if (paramFile != null)
      try {
        paramFile.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      }  
    return false;
  }
  
  public static boolean isUtf8(String paramString) {
    return isUtf8(getFileByPath(paramString));
  }
  
  public static List<File> listFilesInDir(File paramFile) {
    return listFilesInDir(paramFile, (Comparator<File>)null);
  }
  
  public static List<File> listFilesInDir(File paramFile, Comparator<File> paramComparator) {
    return listFilesInDir(paramFile, false, paramComparator);
  }
  
  public static List<File> listFilesInDir(File paramFile, boolean paramBoolean) {
    return listFilesInDir(paramFile, paramBoolean, (Comparator<File>)null);
  }
  
  public static List<File> listFilesInDir(File paramFile, boolean paramBoolean, Comparator<File> paramComparator) {
    return listFilesInDirWithFilter(paramFile, new FileFilter() {
          public boolean accept(File param1File) {
            return true;
          }
        },  paramBoolean, paramComparator);
  }
  
  public static List<File> listFilesInDir(String paramString) {
    return listFilesInDir(paramString, (Comparator<File>)null);
  }
  
  public static List<File> listFilesInDir(String paramString, Comparator<File> paramComparator) {
    return listFilesInDir(getFileByPath(paramString), false, paramComparator);
  }
  
  public static List<File> listFilesInDir(String paramString, boolean paramBoolean) {
    return listFilesInDir(getFileByPath(paramString), paramBoolean);
  }
  
  public static List<File> listFilesInDir(String paramString, boolean paramBoolean, Comparator<File> paramComparator) {
    return listFilesInDir(getFileByPath(paramString), paramBoolean, paramComparator);
  }
  
  public static List<File> listFilesInDirWithFilter(File paramFile, FileFilter paramFileFilter) {
    return listFilesInDirWithFilter(paramFile, paramFileFilter, false, (Comparator<File>)null);
  }
  
  public static List<File> listFilesInDirWithFilter(File paramFile, FileFilter paramFileFilter, Comparator<File> paramComparator) {
    return listFilesInDirWithFilter(paramFile, paramFileFilter, false, paramComparator);
  }
  
  public static List<File> listFilesInDirWithFilter(File paramFile, FileFilter paramFileFilter, boolean paramBoolean) {
    return listFilesInDirWithFilter(paramFile, paramFileFilter, paramBoolean, (Comparator<File>)null);
  }
  
  public static List<File> listFilesInDirWithFilter(File paramFile, FileFilter paramFileFilter, boolean paramBoolean, Comparator<File> paramComparator) {
    List<File> list = listFilesInDirWithFilterInner(paramFile, paramFileFilter, paramBoolean);
    if (paramComparator != null)
      Collections.sort(list, paramComparator); 
    return list;
  }
  
  public static List<File> listFilesInDirWithFilter(String paramString, FileFilter paramFileFilter) {
    return listFilesInDirWithFilter(getFileByPath(paramString), paramFileFilter);
  }
  
  public static List<File> listFilesInDirWithFilter(String paramString, FileFilter paramFileFilter, Comparator<File> paramComparator) {
    return listFilesInDirWithFilter(getFileByPath(paramString), paramFileFilter, paramComparator);
  }
  
  public static List<File> listFilesInDirWithFilter(String paramString, FileFilter paramFileFilter, boolean paramBoolean) {
    return listFilesInDirWithFilter(getFileByPath(paramString), paramFileFilter, paramBoolean);
  }
  
  public static List<File> listFilesInDirWithFilter(String paramString, FileFilter paramFileFilter, boolean paramBoolean, Comparator<File> paramComparator) {
    return listFilesInDirWithFilter(getFileByPath(paramString), paramFileFilter, paramBoolean, paramComparator);
  }
  
  private static List<File> listFilesInDirWithFilterInner(File paramFile, FileFilter paramFileFilter, boolean paramBoolean) {
    ArrayList<File> arrayList = new ArrayList();
    if (!isDir(paramFile))
      return arrayList; 
    File[] arrayOfFile = paramFile.listFiles();
    if (arrayOfFile != null && arrayOfFile.length > 0) {
      int i = arrayOfFile.length;
      for (byte b = 0; b < i; b++) {
        File file = arrayOfFile[b];
        if (paramFileFilter.accept(file))
          arrayList.add(file); 
        if (paramBoolean && file.isDirectory())
          arrayList.addAll(listFilesInDirWithFilterInner(file, paramFileFilter, true)); 
      } 
    } 
    return arrayList;
  }
  
  public static boolean move(File paramFile1, File paramFile2) {
    return move(paramFile1, paramFile2, (OnReplaceListener)null);
  }
  
  public static boolean move(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return (paramFile1 == null) ? false : (paramFile1.isDirectory() ? moveDir(paramFile1, paramFile2, paramOnReplaceListener) : moveFile(paramFile1, paramFile2, paramOnReplaceListener));
  }
  
  public static boolean move(String paramString1, String paramString2) {
    return move(getFileByPath(paramString1), getFileByPath(paramString2), (OnReplaceListener)null);
  }
  
  public static boolean move(String paramString1, String paramString2, OnReplaceListener paramOnReplaceListener) {
    return move(getFileByPath(paramString1), getFileByPath(paramString2), paramOnReplaceListener);
  }
  
  public static boolean moveDir(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return copyOrMoveDir(paramFile1, paramFile2, paramOnReplaceListener, true);
  }
  
  public static boolean moveFile(File paramFile1, File paramFile2, OnReplaceListener paramOnReplaceListener) {
    return copyOrMoveFile(paramFile1, paramFile2, paramOnReplaceListener, true);
  }
  
  public static void notifySystemToScan(File paramFile) {
    if (paramFile != null && paramFile.exists()) {
      Intent intent = new Intent("android.intent.action.MEDIA_SCANNER_SCAN_FILE");
      intent.setData(Uri.parse("file://" + paramFile.getAbsolutePath()));
      Utils.getApp().sendBroadcast(intent);
    } 
  }
  
  public static void notifySystemToScan(String paramString) {
    notifySystemToScan(getFileByPath(paramString));
  }
  
  public static boolean rename(File paramFile, String paramString) {
    boolean bool2 = false;
    if (paramFile == null)
      return false; 
    if (!paramFile.exists())
      return false; 
    if (UtilsBridge.isSpace(paramString))
      return false; 
    if (paramString.equals(paramFile.getName()))
      return true; 
    File file = new File(paramFile.getParent() + File.separator + paramString);
    boolean bool1 = bool2;
    if (!file.exists()) {
      bool1 = bool2;
      if (paramFile.renameTo(file))
        bool1 = true; 
    } 
    return bool1;
  }
  
  public static boolean rename(String paramString1, String paramString2) {
    return rename(getFileByPath(paramString1), paramString2);
  }
  
  public static interface OnReplaceListener {
    boolean onReplace(File param1File1, File param1File2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\FileUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */