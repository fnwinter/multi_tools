package com.blankj.utilcode.util;

import android.util.Log;
import java.io.BufferedOutputStream;
import java.io.BufferedWriter;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.util.List;

public final class FileIOUtils {
  private static int sBufferSize = 524288;
  
  private FileIOUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static byte[] readFile2BytesByChannel(File paramFile) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isFileExists : (Ljava/io/File;)Z
    //   4: istore_1
    //   5: aconst_null
    //   6: astore_3
    //   7: iload_1
    //   8: ifne -> 13
    //   11: aconst_null
    //   12: areturn
    //   13: new java/io/RandomAccessFile
    //   16: astore_2
    //   17: aload_2
    //   18: aload_0
    //   19: ldc 'r'
    //   21: invokespecial <init> : (Ljava/io/File;Ljava/lang/String;)V
    //   24: aload_2
    //   25: invokevirtual getChannel : ()Ljava/nio/channels/FileChannel;
    //   28: astore_2
    //   29: aload_2
    //   30: ifnonnull -> 63
    //   33: aload_2
    //   34: astore_0
    //   35: ldc 'FileIOUtils'
    //   37: ldc 'fc is null.'
    //   39: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   42: pop
    //   43: aload_2
    //   44: ifnull -> 59
    //   47: aload_2
    //   48: invokevirtual close : ()V
    //   51: goto -> 59
    //   54: astore_0
    //   55: aload_0
    //   56: invokevirtual printStackTrace : ()V
    //   59: iconst_0
    //   60: newarray byte
    //   62: areturn
    //   63: aload_2
    //   64: astore_0
    //   65: aload_2
    //   66: invokevirtual size : ()J
    //   69: l2i
    //   70: invokestatic allocate : (I)Ljava/nio/ByteBuffer;
    //   73: astore_3
    //   74: aload_2
    //   75: astore_0
    //   76: aload_2
    //   77: aload_3
    //   78: invokevirtual read : (Ljava/nio/ByteBuffer;)I
    //   81: ifgt -> 74
    //   84: aload_2
    //   85: astore_0
    //   86: aload_3
    //   87: invokevirtual array : ()[B
    //   90: astore_3
    //   91: aload_2
    //   92: ifnull -> 107
    //   95: aload_2
    //   96: invokevirtual close : ()V
    //   99: goto -> 107
    //   102: astore_0
    //   103: aload_0
    //   104: invokevirtual printStackTrace : ()V
    //   107: aload_3
    //   108: areturn
    //   109: astore_3
    //   110: goto -> 120
    //   113: astore_0
    //   114: goto -> 149
    //   117: astore_3
    //   118: aconst_null
    //   119: astore_2
    //   120: aload_2
    //   121: astore_0
    //   122: aload_3
    //   123: invokevirtual printStackTrace : ()V
    //   126: aload_2
    //   127: ifnull -> 142
    //   130: aload_2
    //   131: invokevirtual close : ()V
    //   134: goto -> 142
    //   137: astore_0
    //   138: aload_0
    //   139: invokevirtual printStackTrace : ()V
    //   142: aconst_null
    //   143: areturn
    //   144: astore_2
    //   145: aload_0
    //   146: astore_3
    //   147: aload_2
    //   148: astore_0
    //   149: aload_3
    //   150: ifnull -> 165
    //   153: aload_3
    //   154: invokevirtual close : ()V
    //   157: goto -> 165
    //   160: astore_2
    //   161: aload_2
    //   162: invokevirtual printStackTrace : ()V
    //   165: aload_0
    //   166: athrow
    // Exception table:
    //   from	to	target	type
    //   13	29	117	java/io/IOException
    //   13	29	113	finally
    //   35	43	109	java/io/IOException
    //   35	43	144	finally
    //   47	51	54	java/io/IOException
    //   65	74	109	java/io/IOException
    //   65	74	144	finally
    //   76	84	109	java/io/IOException
    //   76	84	144	finally
    //   86	91	109	java/io/IOException
    //   86	91	144	finally
    //   95	99	102	java/io/IOException
    //   122	126	144	finally
    //   130	134	137	java/io/IOException
    //   153	157	160	java/io/IOException
  }
  
  public static byte[] readFile2BytesByChannel(String paramString) {
    return readFile2BytesByChannel(UtilsBridge.getFileByPath(paramString));
  }
  
  public static byte[] readFile2BytesByMap(File paramFile) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isFileExists : (Ljava/io/File;)Z
    //   4: istore_2
    //   5: aconst_null
    //   6: astore #4
    //   8: iload_2
    //   9: ifne -> 14
    //   12: aconst_null
    //   13: areturn
    //   14: new java/io/RandomAccessFile
    //   17: astore_3
    //   18: aload_3
    //   19: aload_0
    //   20: ldc 'r'
    //   22: invokespecial <init> : (Ljava/io/File;Ljava/lang/String;)V
    //   25: aload_3
    //   26: invokevirtual getChannel : ()Ljava/nio/channels/FileChannel;
    //   29: astore_3
    //   30: aload_3
    //   31: ifnonnull -> 64
    //   34: aload_3
    //   35: astore_0
    //   36: ldc 'FileIOUtils'
    //   38: ldc 'fc is null.'
    //   40: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   43: pop
    //   44: aload_3
    //   45: ifnull -> 60
    //   48: aload_3
    //   49: invokevirtual close : ()V
    //   52: goto -> 60
    //   55: astore_0
    //   56: aload_0
    //   57: invokevirtual printStackTrace : ()V
    //   60: iconst_0
    //   61: newarray byte
    //   63: areturn
    //   64: aload_3
    //   65: astore_0
    //   66: aload_3
    //   67: invokevirtual size : ()J
    //   70: l2i
    //   71: istore_1
    //   72: aload_3
    //   73: astore_0
    //   74: aload_3
    //   75: getstatic java/nio/channels/FileChannel$MapMode.READ_ONLY : Ljava/nio/channels/FileChannel$MapMode;
    //   78: lconst_0
    //   79: iload_1
    //   80: i2l
    //   81: invokevirtual map : (Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    //   84: invokevirtual load : ()Ljava/nio/MappedByteBuffer;
    //   87: astore #5
    //   89: aload_3
    //   90: astore_0
    //   91: iload_1
    //   92: newarray byte
    //   94: astore #4
    //   96: aload_3
    //   97: astore_0
    //   98: aload #5
    //   100: aload #4
    //   102: iconst_0
    //   103: iload_1
    //   104: invokevirtual get : ([BII)Ljava/nio/ByteBuffer;
    //   107: pop
    //   108: aload_3
    //   109: ifnull -> 124
    //   112: aload_3
    //   113: invokevirtual close : ()V
    //   116: goto -> 124
    //   119: astore_0
    //   120: aload_0
    //   121: invokevirtual printStackTrace : ()V
    //   124: aload #4
    //   126: areturn
    //   127: astore #4
    //   129: goto -> 143
    //   132: astore_3
    //   133: aload #4
    //   135: astore_0
    //   136: goto -> 169
    //   139: astore #4
    //   141: aconst_null
    //   142: astore_3
    //   143: aload_3
    //   144: astore_0
    //   145: aload #4
    //   147: invokevirtual printStackTrace : ()V
    //   150: aload_3
    //   151: ifnull -> 166
    //   154: aload_3
    //   155: invokevirtual close : ()V
    //   158: goto -> 166
    //   161: astore_0
    //   162: aload_0
    //   163: invokevirtual printStackTrace : ()V
    //   166: aconst_null
    //   167: areturn
    //   168: astore_3
    //   169: aload_0
    //   170: ifnull -> 185
    //   173: aload_0
    //   174: invokevirtual close : ()V
    //   177: goto -> 185
    //   180: astore_0
    //   181: aload_0
    //   182: invokevirtual printStackTrace : ()V
    //   185: aload_3
    //   186: athrow
    // Exception table:
    //   from	to	target	type
    //   14	30	139	java/io/IOException
    //   14	30	132	finally
    //   36	44	127	java/io/IOException
    //   36	44	168	finally
    //   48	52	55	java/io/IOException
    //   66	72	127	java/io/IOException
    //   66	72	168	finally
    //   74	89	127	java/io/IOException
    //   74	89	168	finally
    //   91	96	127	java/io/IOException
    //   91	96	168	finally
    //   98	108	127	java/io/IOException
    //   98	108	168	finally
    //   112	116	119	java/io/IOException
    //   145	150	168	finally
    //   154	158	161	java/io/IOException
    //   173	177	180	java/io/IOException
  }
  
  public static byte[] readFile2BytesByMap(String paramString) {
    return readFile2BytesByMap(UtilsBridge.getFileByPath(paramString));
  }
  
  public static byte[] readFile2BytesByStream(File paramFile) {
    return readFile2BytesByStream(paramFile, (OnProgressUpdateListener)null);
  }
  
  public static byte[] readFile2BytesByStream(File paramFile, OnProgressUpdateListener paramOnProgressUpdateListener) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isFileExists : (Ljava/io/File;)Z
    //   4: ifne -> 9
    //   7: aconst_null
    //   8: areturn
    //   9: new java/io/BufferedInputStream
    //   12: astore #7
    //   14: new java/io/FileInputStream
    //   17: astore #6
    //   19: aload #6
    //   21: aload_0
    //   22: invokespecial <init> : (Ljava/io/File;)V
    //   25: aload #7
    //   27: aload #6
    //   29: getstatic com/blankj/utilcode/util/FileIOUtils.sBufferSize : I
    //   32: invokespecial <init> : (Ljava/io/InputStream;I)V
    //   35: new java/io/ByteArrayOutputStream
    //   38: astore #6
    //   40: aload #6
    //   42: invokespecial <init> : ()V
    //   45: aload #6
    //   47: astore_0
    //   48: getstatic com/blankj/utilcode/util/FileIOUtils.sBufferSize : I
    //   51: newarray byte
    //   53: astore #8
    //   55: aload_1
    //   56: ifnonnull -> 97
    //   59: aload #6
    //   61: astore_0
    //   62: aload #7
    //   64: aload #8
    //   66: iconst_0
    //   67: getstatic com/blankj/utilcode/util/FileIOUtils.sBufferSize : I
    //   70: invokevirtual read : ([BII)I
    //   73: istore #4
    //   75: iload #4
    //   77: iconst_m1
    //   78: if_icmpeq -> 179
    //   81: aload #6
    //   83: astore_0
    //   84: aload #6
    //   86: aload #8
    //   88: iconst_0
    //   89: iload #4
    //   91: invokevirtual write : ([BII)V
    //   94: goto -> 59
    //   97: aload #6
    //   99: astore_0
    //   100: aload #7
    //   102: invokevirtual available : ()I
    //   105: i2d
    //   106: dstore_2
    //   107: aload #6
    //   109: astore_0
    //   110: aload_1
    //   111: dconst_0
    //   112: invokeinterface onProgressUpdate : (D)V
    //   117: iconst_0
    //   118: istore #4
    //   120: aload #6
    //   122: astore_0
    //   123: aload #7
    //   125: aload #8
    //   127: iconst_0
    //   128: getstatic com/blankj/utilcode/util/FileIOUtils.sBufferSize : I
    //   131: invokevirtual read : ([BII)I
    //   134: istore #5
    //   136: iload #5
    //   138: iconst_m1
    //   139: if_icmpeq -> 179
    //   142: aload #6
    //   144: astore_0
    //   145: aload #6
    //   147: aload #8
    //   149: iconst_0
    //   150: iload #5
    //   152: invokevirtual write : ([BII)V
    //   155: iload #4
    //   157: iload #5
    //   159: iadd
    //   160: istore #4
    //   162: aload #6
    //   164: astore_0
    //   165: aload_1
    //   166: iload #4
    //   168: i2d
    //   169: dload_2
    //   170: ddiv
    //   171: invokeinterface onProgressUpdate : (D)V
    //   176: goto -> 120
    //   179: aload #6
    //   181: astore_0
    //   182: aload #6
    //   184: invokevirtual toByteArray : ()[B
    //   187: astore_1
    //   188: aload #7
    //   190: invokevirtual close : ()V
    //   193: goto -> 201
    //   196: astore_0
    //   197: aload_0
    //   198: invokevirtual printStackTrace : ()V
    //   201: aload #6
    //   203: invokevirtual close : ()V
    //   206: goto -> 214
    //   209: astore_0
    //   210: aload_0
    //   211: invokevirtual printStackTrace : ()V
    //   214: aload_1
    //   215: areturn
    //   216: astore_0
    //   217: aload #6
    //   219: astore_1
    //   220: aload_0
    //   221: astore #6
    //   223: goto -> 236
    //   226: astore_1
    //   227: aconst_null
    //   228: astore_0
    //   229: goto -> 275
    //   232: astore #6
    //   234: aconst_null
    //   235: astore_1
    //   236: aload_1
    //   237: astore_0
    //   238: aload #6
    //   240: invokevirtual printStackTrace : ()V
    //   243: aload #7
    //   245: invokevirtual close : ()V
    //   248: goto -> 256
    //   251: astore_0
    //   252: aload_0
    //   253: invokevirtual printStackTrace : ()V
    //   256: aload_1
    //   257: ifnull -> 272
    //   260: aload_1
    //   261: invokevirtual close : ()V
    //   264: goto -> 272
    //   267: astore_0
    //   268: aload_0
    //   269: invokevirtual printStackTrace : ()V
    //   272: aconst_null
    //   273: areturn
    //   274: astore_1
    //   275: aload #7
    //   277: invokevirtual close : ()V
    //   280: goto -> 290
    //   283: astore #6
    //   285: aload #6
    //   287: invokevirtual printStackTrace : ()V
    //   290: aload_0
    //   291: ifnull -> 306
    //   294: aload_0
    //   295: invokevirtual close : ()V
    //   298: goto -> 306
    //   301: astore_0
    //   302: aload_0
    //   303: invokevirtual printStackTrace : ()V
    //   306: aload_1
    //   307: athrow
    //   308: astore_0
    //   309: aload_0
    //   310: invokevirtual printStackTrace : ()V
    //   313: aconst_null
    //   314: areturn
    // Exception table:
    //   from	to	target	type
    //   9	35	308	java/io/FileNotFoundException
    //   35	45	232	java/io/IOException
    //   35	45	226	finally
    //   48	55	216	java/io/IOException
    //   48	55	274	finally
    //   62	75	216	java/io/IOException
    //   62	75	274	finally
    //   84	94	216	java/io/IOException
    //   84	94	274	finally
    //   100	107	216	java/io/IOException
    //   100	107	274	finally
    //   110	117	216	java/io/IOException
    //   110	117	274	finally
    //   123	136	216	java/io/IOException
    //   123	136	274	finally
    //   145	155	216	java/io/IOException
    //   145	155	274	finally
    //   165	176	216	java/io/IOException
    //   165	176	274	finally
    //   182	188	216	java/io/IOException
    //   182	188	274	finally
    //   188	193	196	java/io/IOException
    //   188	193	308	java/io/FileNotFoundException
    //   197	201	308	java/io/FileNotFoundException
    //   201	206	209	java/io/IOException
    //   201	206	308	java/io/FileNotFoundException
    //   210	214	308	java/io/FileNotFoundException
    //   238	243	274	finally
    //   243	248	251	java/io/IOException
    //   243	248	308	java/io/FileNotFoundException
    //   252	256	308	java/io/FileNotFoundException
    //   260	264	267	java/io/IOException
    //   260	264	308	java/io/FileNotFoundException
    //   268	272	308	java/io/FileNotFoundException
    //   275	280	283	java/io/IOException
    //   275	280	308	java/io/FileNotFoundException
    //   285	290	308	java/io/FileNotFoundException
    //   294	298	301	java/io/IOException
    //   294	298	308	java/io/FileNotFoundException
    //   302	306	308	java/io/FileNotFoundException
    //   306	308	308	java/io/FileNotFoundException
  }
  
  public static byte[] readFile2BytesByStream(String paramString) {
    return readFile2BytesByStream(UtilsBridge.getFileByPath(paramString), (OnProgressUpdateListener)null);
  }
  
  public static byte[] readFile2BytesByStream(String paramString, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return readFile2BytesByStream(UtilsBridge.getFileByPath(paramString), paramOnProgressUpdateListener);
  }
  
  public static List<String> readFile2List(File paramFile) {
    return readFile2List(paramFile, 0, 2147483647, (String)null);
  }
  
  public static List<String> readFile2List(File paramFile, int paramInt1, int paramInt2) {
    return readFile2List(paramFile, paramInt1, paramInt2, (String)null);
  }
  
  public static List<String> readFile2List(File paramFile, int paramInt1, int paramInt2, String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isFileExists : (Ljava/io/File;)Z
    //   4: istore #5
    //   6: aconst_null
    //   7: astore #6
    //   9: iload #5
    //   11: ifne -> 16
    //   14: aconst_null
    //   15: areturn
    //   16: iload_1
    //   17: iload_2
    //   18: if_icmple -> 23
    //   21: aconst_null
    //   22: areturn
    //   23: new java/util/ArrayList
    //   26: astore #7
    //   28: aload #7
    //   30: invokespecial <init> : ()V
    //   33: aload_3
    //   34: invokestatic isSpace : (Ljava/lang/String;)Z
    //   37: istore #5
    //   39: iconst_1
    //   40: istore #4
    //   42: iload #5
    //   44: ifeq -> 85
    //   47: new java/io/BufferedReader
    //   50: astore_3
    //   51: new java/io/InputStreamReader
    //   54: astore #9
    //   56: new java/io/FileInputStream
    //   59: astore #8
    //   61: aload #8
    //   63: aload_0
    //   64: invokespecial <init> : (Ljava/io/File;)V
    //   67: aload #9
    //   69: aload #8
    //   71: invokespecial <init> : (Ljava/io/InputStream;)V
    //   74: aload_3
    //   75: aload #9
    //   77: invokespecial <init> : (Ljava/io/Reader;)V
    //   80: aload_3
    //   81: astore_0
    //   82: goto -> 119
    //   85: new java/io/InputStreamReader
    //   88: astore #9
    //   90: new java/io/FileInputStream
    //   93: astore #8
    //   95: aload #8
    //   97: aload_0
    //   98: invokespecial <init> : (Ljava/io/File;)V
    //   101: aload #9
    //   103: aload #8
    //   105: aload_3
    //   106: invokespecial <init> : (Ljava/io/InputStream;Ljava/lang/String;)V
    //   109: new java/io/BufferedReader
    //   112: dup
    //   113: aload #9
    //   115: invokespecial <init> : (Ljava/io/Reader;)V
    //   118: astore_0
    //   119: aload_0
    //   120: astore_3
    //   121: aload_0
    //   122: invokevirtual readLine : ()Ljava/lang/String;
    //   125: astore #6
    //   127: aload #6
    //   129: ifnull -> 171
    //   132: iload #4
    //   134: iload_2
    //   135: if_icmple -> 141
    //   138: goto -> 171
    //   141: iload_1
    //   142: iload #4
    //   144: if_icmpgt -> 165
    //   147: iload #4
    //   149: iload_2
    //   150: if_icmpgt -> 165
    //   153: aload_0
    //   154: astore_3
    //   155: aload #7
    //   157: aload #6
    //   159: invokeinterface add : (Ljava/lang/Object;)Z
    //   164: pop
    //   165: iinc #4, 1
    //   168: goto -> 119
    //   171: aload_0
    //   172: ifnull -> 187
    //   175: aload_0
    //   176: invokevirtual close : ()V
    //   179: goto -> 187
    //   182: astore_0
    //   183: aload_0
    //   184: invokevirtual printStackTrace : ()V
    //   187: aload #7
    //   189: areturn
    //   190: astore #6
    //   192: goto -> 206
    //   195: astore_0
    //   196: aload #6
    //   198: astore_3
    //   199: goto -> 232
    //   202: astore #6
    //   204: aconst_null
    //   205: astore_0
    //   206: aload_0
    //   207: astore_3
    //   208: aload #6
    //   210: invokevirtual printStackTrace : ()V
    //   213: aload_0
    //   214: ifnull -> 229
    //   217: aload_0
    //   218: invokevirtual close : ()V
    //   221: goto -> 229
    //   224: astore_0
    //   225: aload_0
    //   226: invokevirtual printStackTrace : ()V
    //   229: aconst_null
    //   230: areturn
    //   231: astore_0
    //   232: aload_3
    //   233: ifnull -> 248
    //   236: aload_3
    //   237: invokevirtual close : ()V
    //   240: goto -> 248
    //   243: astore_3
    //   244: aload_3
    //   245: invokevirtual printStackTrace : ()V
    //   248: aload_0
    //   249: athrow
    // Exception table:
    //   from	to	target	type
    //   23	39	202	java/io/IOException
    //   23	39	195	finally
    //   47	80	202	java/io/IOException
    //   47	80	195	finally
    //   85	119	202	java/io/IOException
    //   85	119	195	finally
    //   121	127	190	java/io/IOException
    //   121	127	231	finally
    //   155	165	190	java/io/IOException
    //   155	165	231	finally
    //   175	179	182	java/io/IOException
    //   208	213	231	finally
    //   217	221	224	java/io/IOException
    //   236	240	243	java/io/IOException
  }
  
  public static List<String> readFile2List(File paramFile, String paramString) {
    return readFile2List(paramFile, 0, 2147483647, paramString);
  }
  
  public static List<String> readFile2List(String paramString) {
    return readFile2List(UtilsBridge.getFileByPath(paramString), (String)null);
  }
  
  public static List<String> readFile2List(String paramString, int paramInt1, int paramInt2) {
    return readFile2List(UtilsBridge.getFileByPath(paramString), paramInt1, paramInt2, (String)null);
  }
  
  public static List<String> readFile2List(String paramString1, int paramInt1, int paramInt2, String paramString2) {
    return readFile2List(UtilsBridge.getFileByPath(paramString1), paramInt1, paramInt2, paramString2);
  }
  
  public static List<String> readFile2List(String paramString1, String paramString2) {
    return readFile2List(UtilsBridge.getFileByPath(paramString1), paramString2);
  }
  
  public static String readFile2String(File paramFile) {
    return readFile2String(paramFile, (String)null);
  }
  
  public static String readFile2String(File paramFile, String paramString) {
    byte[] arrayOfByte = readFile2BytesByStream(paramFile);
    if (arrayOfByte == null)
      return null; 
    if (UtilsBridge.isSpace(paramString))
      return new String(arrayOfByte); 
    try {
      return new String(arrayOfByte, paramString);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return "";
    } 
  }
  
  public static String readFile2String(String paramString) {
    return readFile2String(UtilsBridge.getFileByPath(paramString), (String)null);
  }
  
  public static String readFile2String(String paramString1, String paramString2) {
    return readFile2String(UtilsBridge.getFileByPath(paramString1), paramString2);
  }
  
  public static void setBufferSize(int paramInt) {
    sBufferSize = paramInt;
  }
  
  public static boolean writeFileFromBytesByChannel(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByChannel(paramFile, paramArrayOfbyte, false, paramBoolean);
  }
  
  public static boolean writeFileFromBytesByChannel(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean1, boolean paramBoolean2) {
    IOException iOException1;
    IOException iOException2;
    if (paramArrayOfbyte == null) {
      Log.e("FileIOUtils", "bytes is null.");
      return false;
    } 
    if (!UtilsBridge.createOrExistsFile(paramFile)) {
      Log.e("FileIOUtils", "create file <" + paramFile + "> failed.");
      return false;
    } 
    FileChannel fileChannel3 = null;
    FileChannel fileChannel4 = null;
    FileChannel fileChannel1 = fileChannel4;
    FileChannel fileChannel2 = fileChannel3;
    try {
      FileOutputStream fileOutputStream = new FileOutputStream();
      fileChannel1 = fileChannel4;
      fileChannel2 = fileChannel3;
      this(paramFile, paramBoolean1);
      fileChannel1 = fileChannel4;
      fileChannel2 = fileChannel3;
      FileChannel fileChannel = fileOutputStream.getChannel();
      if (fileChannel == null) {
        fileChannel1 = fileChannel;
        fileChannel2 = fileChannel;
        Log.e("FileIOUtils", "fc is null.");
        if (fileChannel != null)
          try {
            fileChannel.close();
          } catch (IOException iOException) {
            iOException.printStackTrace();
          }  
        return false;
      } 
      iOException1 = iOException;
      iOException2 = iOException;
      iOException.position(iOException.size());
      iOException1 = iOException;
      iOException2 = iOException;
      iOException.write(ByteBuffer.wrap(paramArrayOfbyte));
      if (paramBoolean2) {
        iOException1 = iOException;
        iOException2 = iOException;
        iOException.force(true);
      } 
      if (iOException != null)
        try {
          iOException.close();
        } catch (IOException iOException3) {
          iOException3.printStackTrace();
        }  
      return true;
    } catch (IOException iOException) {
      iOException1 = iOException2;
      iOException.printStackTrace();
      if (iOException2 != null)
        try {
          iOException2.close();
        } catch (IOException iOException3) {
          iOException3.printStackTrace();
        }  
      return false;
    } finally {}
    if (iOException1 != null)
      try {
        iOException1.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      }  
    throw paramFile;
  }
  
  public static boolean writeFileFromBytesByChannel(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByChannel(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, false, paramBoolean);
  }
  
  public static boolean writeFileFromBytesByChannel(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean1, boolean paramBoolean2) {
    return writeFileFromBytesByChannel(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, paramBoolean1, paramBoolean2);
  }
  
  public static boolean writeFileFromBytesByMap(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByMap(paramFile, paramArrayOfbyte, false, paramBoolean);
  }
  
  public static boolean writeFileFromBytesByMap(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean1, boolean paramBoolean2) {
    IOException iOException1;
    IOException iOException2;
    if (paramArrayOfbyte == null || !UtilsBridge.createOrExistsFile(paramFile)) {
      Log.e("FileIOUtils", "create file <" + paramFile + "> failed.");
      return false;
    } 
    FileChannel fileChannel4 = null;
    FileChannel fileChannel3 = null;
    FileChannel fileChannel1 = fileChannel3;
    FileChannel fileChannel2 = fileChannel4;
    try {
      FileOutputStream fileOutputStream = new FileOutputStream();
      fileChannel1 = fileChannel3;
      fileChannel2 = fileChannel4;
      this(paramFile, paramBoolean1);
      fileChannel1 = fileChannel3;
      fileChannel2 = fileChannel4;
      FileChannel fileChannel = fileOutputStream.getChannel();
      if (fileChannel == null) {
        fileChannel1 = fileChannel;
        fileChannel2 = fileChannel;
        Log.e("FileIOUtils", "fc is null.");
        if (fileChannel != null)
          try {
            fileChannel.close();
          } catch (IOException iOException) {
            iOException.printStackTrace();
          }  
        return false;
      } 
      iOException1 = iOException;
      iOException2 = iOException;
      MappedByteBuffer mappedByteBuffer = iOException.map(FileChannel.MapMode.READ_WRITE, iOException.size(), paramArrayOfbyte.length);
      iOException1 = iOException;
      iOException2 = iOException;
      mappedByteBuffer.put(paramArrayOfbyte);
      if (paramBoolean2) {
        iOException1 = iOException;
        iOException2 = iOException;
        mappedByteBuffer.force();
      } 
      if (iOException != null)
        try {
          iOException.close();
        } catch (IOException iOException3) {
          iOException3.printStackTrace();
        }  
      return true;
    } catch (IOException iOException) {
      iOException1 = iOException2;
      iOException.printStackTrace();
      if (iOException2 != null)
        try {
          iOException2.close();
        } catch (IOException iOException3) {
          iOException3.printStackTrace();
        }  
      return false;
    } finally {}
    if (iOException1 != null)
      try {
        iOException1.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      }  
    throw paramFile;
  }
  
  public static boolean writeFileFromBytesByMap(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByMap(paramString, paramArrayOfbyte, false, paramBoolean);
  }
  
  public static boolean writeFileFromBytesByMap(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean1, boolean paramBoolean2) {
    return writeFileFromBytesByMap(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, paramBoolean1, paramBoolean2);
  }
  
  public static boolean writeFileFromBytesByStream(File paramFile, byte[] paramArrayOfbyte) {
    return writeFileFromBytesByStream(paramFile, paramArrayOfbyte, false, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromBytesByStream(File paramFile, byte[] paramArrayOfbyte, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromBytesByStream(paramFile, paramArrayOfbyte, false, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromBytesByStream(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByStream(paramFile, paramArrayOfbyte, paramBoolean, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromBytesByStream(File paramFile, byte[] paramArrayOfbyte, boolean paramBoolean, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return (paramArrayOfbyte == null) ? false : writeFileFromIS(paramFile, new ByteArrayInputStream(paramArrayOfbyte), paramBoolean, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromBytesByStream(String paramString, byte[] paramArrayOfbyte) {
    return writeFileFromBytesByStream(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, false, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromBytesByStream(String paramString, byte[] paramArrayOfbyte, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromBytesByStream(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, false, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromBytesByStream(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean) {
    return writeFileFromBytesByStream(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, paramBoolean, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromBytesByStream(String paramString, byte[] paramArrayOfbyte, boolean paramBoolean, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromBytesByStream(UtilsBridge.getFileByPath(paramString), paramArrayOfbyte, paramBoolean, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromIS(File paramFile, InputStream paramInputStream) {
    return writeFileFromIS(paramFile, paramInputStream, false, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromIS(File paramFile, InputStream paramInputStream, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromIS(paramFile, paramInputStream, false, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromIS(File paramFile, InputStream paramInputStream, boolean paramBoolean) {
    return writeFileFromIS(paramFile, paramInputStream, paramBoolean, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromIS(File paramFile, InputStream paramInputStream, boolean paramBoolean, OnProgressUpdateListener paramOnProgressUpdateListener) {
    if (paramInputStream == null || !UtilsBridge.createOrExistsFile(paramFile)) {
      Log.e("FileIOUtils", "create file <" + paramFile + "> failed.");
      return false;
    } 
    File file2 = null;
    BufferedOutputStream bufferedOutputStream2 = null;
    BufferedOutputStream bufferedOutputStream1 = bufferedOutputStream2;
    try {
      BufferedOutputStream bufferedOutputStream = new BufferedOutputStream();
      bufferedOutputStream1 = bufferedOutputStream2;
      FileOutputStream fileOutputStream = new FileOutputStream();
      bufferedOutputStream1 = bufferedOutputStream2;
      this(paramFile, paramBoolean);
      bufferedOutputStream1 = bufferedOutputStream2;
      this(fileOutputStream, sBufferSize);
      if (paramOnProgressUpdateListener == null) {
        try {
          byte[] arrayOfByte = new byte[sBufferSize];
          while (true) {
            int i = paramInputStream.read(arrayOfByte);
            if (i != -1) {
              bufferedOutputStream.write(arrayOfByte, 0, i);
              continue;
            } 
            break;
          } 
        } catch (IOException null) {
        
        } finally {
          paramFile = null;
        } 
      } else {
        double d = paramInputStream.available();
        iOException.onProgressUpdate(0.0D);
        byte[] arrayOfByte = new byte[sBufferSize];
        int i = 0;
        while (true) {
          int j = paramInputStream.read(arrayOfByte);
          if (j != -1) {
            bufferedOutputStream.write(arrayOfByte, 0, j);
            i += j;
            iOException.onProgressUpdate(i / d);
            continue;
          } 
          break;
        } 
        try {
          paramInputStream.close();
        } catch (IOException iOException1) {
          iOException1.printStackTrace();
        } 
      } 
    } catch (IOException iOException) {
      paramFile = file2;
    } finally {}
    File file1 = paramFile;
    iOException.printStackTrace();
    try {
      paramInputStream.close();
    } catch (IOException iOException1) {
      iOException1.printStackTrace();
    } 
    if (paramFile != null)
      try {
        paramFile.close();
      } catch (IOException iOException1) {
        iOException1.printStackTrace();
      }  
    return false;
  }
  
  public static boolean writeFileFromIS(String paramString, InputStream paramInputStream) {
    return writeFileFromIS(UtilsBridge.getFileByPath(paramString), paramInputStream, false, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromIS(String paramString, InputStream paramInputStream, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromIS(UtilsBridge.getFileByPath(paramString), paramInputStream, false, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromIS(String paramString, InputStream paramInputStream, boolean paramBoolean) {
    return writeFileFromIS(UtilsBridge.getFileByPath(paramString), paramInputStream, paramBoolean, (OnProgressUpdateListener)null);
  }
  
  public static boolean writeFileFromIS(String paramString, InputStream paramInputStream, boolean paramBoolean, OnProgressUpdateListener paramOnProgressUpdateListener) {
    return writeFileFromIS(UtilsBridge.getFileByPath(paramString), paramInputStream, paramBoolean, paramOnProgressUpdateListener);
  }
  
  public static boolean writeFileFromString(File paramFile, String paramString) {
    return writeFileFromString(paramFile, paramString, false);
  }
  
  public static boolean writeFileFromString(File paramFile, String paramString, boolean paramBoolean) {
    if (paramFile == null || paramString == null)
      return false; 
    if (!UtilsBridge.createOrExistsFile(paramFile)) {
      Log.e("FileIOUtils", "create file <" + paramFile + "> failed.");
      return false;
    } 
    File file2 = null;
    BufferedWriter bufferedWriter2 = null;
    BufferedWriter bufferedWriter1 = bufferedWriter2;
    try {
      BufferedWriter bufferedWriter = new BufferedWriter();
      bufferedWriter1 = bufferedWriter2;
      FileWriter fileWriter = new FileWriter();
      bufferedWriter1 = bufferedWriter2;
      this(paramFile, paramBoolean);
      bufferedWriter1 = bufferedWriter2;
      this(fileWriter);
      try {
        bufferedWriter.write(paramString);
        return true;
      } catch (IOException null) {
      
      } finally {
        paramFile = null;
      } 
    } catch (IOException iOException) {
      paramFile = file2;
    } finally {}
    File file1 = paramFile;
    iOException.printStackTrace();
    if (paramFile != null)
      try {
        paramFile.close();
      } catch (IOException iOException1) {
        iOException1.printStackTrace();
      }  
    return false;
  }
  
  public static boolean writeFileFromString(String paramString1, String paramString2) {
    return writeFileFromString(UtilsBridge.getFileByPath(paramString1), paramString2, false);
  }
  
  public static boolean writeFileFromString(String paramString1, String paramString2, boolean paramBoolean) {
    return writeFileFromString(UtilsBridge.getFileByPath(paramString1), paramString2, paramBoolean);
  }
  
  public static interface OnProgressUpdateListener {
    void onProgressUpdate(double param1Double);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\FileIOUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */