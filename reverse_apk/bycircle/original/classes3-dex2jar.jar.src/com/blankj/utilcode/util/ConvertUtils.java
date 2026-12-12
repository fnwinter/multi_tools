package com.blankj.utilcode.util;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

public final class ConvertUtils {
  private static final int BUFFER_SIZE = 8192;
  
  private static final char[] HEX_DIGITS_LOWER;
  
  private static final char[] HEX_DIGITS_UPPER = new char[] { 
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
      'A', 'B', 'C', 'D', 'E', 'F' };
  
  static {
    HEX_DIGITS_LOWER = new char[] { 
        '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
        'a', 'b', 'c', 'd', 'e', 'f' };
  }
  
  private ConvertUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static byte[] bitmap2Bytes(Bitmap paramBitmap) {
    return UtilsBridge.bitmap2Bytes(paramBitmap);
  }
  
  public static byte[] bitmap2Bytes(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return UtilsBridge.bitmap2Bytes(paramBitmap, paramCompressFormat, paramInt);
  }
  
  public static Drawable bitmap2Drawable(Bitmap paramBitmap) {
    return UtilsBridge.bitmap2Drawable(paramBitmap);
  }
  
  public static byte[] bits2Bytes(String paramString) {
    int k = paramString.length() % 8;
    int j = paramString.length() / 8;
    int i = j;
    String str = paramString;
    if (k != 0) {
      for (i = k; i < 8; i++)
        paramString = "0" + paramString; 
      i = j + 1;
      str = paramString;
    } 
    byte[] arrayOfByte = new byte[i];
    for (j = 0; j < i; j++) {
      for (k = 0; k < 8; k++) {
        byte b = (byte)(arrayOfByte[j] << 1);
        arrayOfByte[j] = b;
        arrayOfByte[j] = (byte)(b | str.charAt(j * 8 + k) - 48);
      } 
    } 
    return arrayOfByte;
  }
  
  public static String byte2FitMemorySize(long paramLong) {
    return byte2FitMemorySize(paramLong, 3);
  }
  
  public static String byte2FitMemorySize(long paramLong, int paramInt) {
    if (paramInt >= 0) {
      if (paramLong >= 0L)
        return (paramLong < 1024L) ? String.format("%." + paramInt + "fB", new Object[] { Double.valueOf(paramLong) }) : ((paramLong < 1048576L) ? String.format("%." + paramInt + "fKB", new Object[] { Double.valueOf(paramLong / 1024.0D) }) : ((paramLong < 1073741824L) ? String.format("%." + paramInt + "fMB", new Object[] { Double.valueOf(paramLong / 1048576.0D) }) : String.format("%." + paramInt + "fGB", new Object[] { Double.valueOf(paramLong / 1.073741824E9D) }))); 
      throw new IllegalArgumentException("byteSize shouldn't be less than zero!");
    } 
    throw new IllegalArgumentException("precision shouldn't be less than zero!");
  }
  
  public static double byte2MemorySize(long paramLong, int paramInt) {
    return (paramLong < 0L) ? -1.0D : (paramLong / paramInt);
  }
  
  public static Bitmap bytes2Bitmap(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2Bitmap(paramArrayOfbyte);
  }
  
  public static String bytes2Bits(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null || paramArrayOfbyte.length == 0)
      return ""; 
    StringBuilder stringBuilder = new StringBuilder();
    int i = paramArrayOfbyte.length;
    for (byte b = 0; b < i; b++) {
      byte b2 = paramArrayOfbyte[b];
      for (byte b1 = 7; b1 >= 0; b1--) {
        byte b3;
        if ((b2 >> b1 & 0x1) == 0) {
          b3 = 48;
        } else {
          b3 = 49;
        } 
        stringBuilder.append(b3);
      } 
    } 
    return stringBuilder.toString();
  }
  
  public static char[] bytes2Chars(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return null; 
    int i = paramArrayOfbyte.length;
    if (i <= 0)
      return null; 
    char[] arrayOfChar = new char[i];
    for (byte b = 0; b < i; b++)
      arrayOfChar[b] = (char)(paramArrayOfbyte[b] & 0xFF); 
    return arrayOfChar;
  }
  
  public static Drawable bytes2Drawable(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2Drawable(paramArrayOfbyte);
  }
  
  public static String bytes2HexString(byte[] paramArrayOfbyte) {
    return bytes2HexString(paramArrayOfbyte, true);
  }
  
  public static String bytes2HexString(byte[] paramArrayOfbyte, boolean paramBoolean) {
    char[] arrayOfChar1;
    if (paramArrayOfbyte == null)
      return ""; 
    if (paramBoolean) {
      arrayOfChar1 = HEX_DIGITS_UPPER;
    } else {
      arrayOfChar1 = HEX_DIGITS_LOWER;
    } 
    int j = paramArrayOfbyte.length;
    if (j <= 0)
      return ""; 
    char[] arrayOfChar2 = new char[j << 1];
    byte b = 0;
    int i = 0;
    while (true) {
      int k = i;
      if (b < j) {
        byte b1 = paramArrayOfbyte[b];
        arrayOfChar2[k] = arrayOfChar1[b1 >> 4 & 0xF];
        i = k + 2;
        arrayOfChar2[k + 1] = arrayOfChar1[b1 & 0xF];
        b++;
        continue;
      } 
      return new String(arrayOfChar2);
    } 
  }
  
  public static InputStream bytes2InputStream(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null || paramArrayOfbyte.length <= 0) ? null : new ByteArrayInputStream(paramArrayOfbyte);
  }
  
  public static JSONArray bytes2JSONArray(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return null; 
    try {
      String str = new String();
      this(paramArrayOfbyte);
      return new JSONArray(str);
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
  
  public static JSONObject bytes2JSONObject(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return null; 
    try {
      String str = new String();
      this(paramArrayOfbyte);
      return new JSONObject(str);
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
  
  public static Object bytes2Object(byte[] paramArrayOfbyte) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_2
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: aconst_null
    //   7: areturn
    //   8: new java/io/ObjectInputStream
    //   11: astore_1
    //   12: new java/io/ByteArrayInputStream
    //   15: astore_3
    //   16: aload_3
    //   17: aload_0
    //   18: invokespecial <init> : ([B)V
    //   21: aload_1
    //   22: aload_3
    //   23: invokespecial <init> : (Ljava/io/InputStream;)V
    //   26: aload_1
    //   27: astore_0
    //   28: aload_1
    //   29: invokevirtual readObject : ()Ljava/lang/Object;
    //   32: astore_2
    //   33: aload_1
    //   34: invokevirtual close : ()V
    //   37: goto -> 45
    //   40: astore_0
    //   41: aload_0
    //   42: invokevirtual printStackTrace : ()V
    //   45: aload_2
    //   46: areturn
    //   47: astore_2
    //   48: goto -> 60
    //   51: astore_0
    //   52: aload_2
    //   53: astore_1
    //   54: goto -> 91
    //   57: astore_2
    //   58: aconst_null
    //   59: astore_1
    //   60: aload_1
    //   61: astore_0
    //   62: aload_2
    //   63: invokevirtual printStackTrace : ()V
    //   66: aload_1
    //   67: ifnull -> 82
    //   70: aload_1
    //   71: invokevirtual close : ()V
    //   74: goto -> 82
    //   77: astore_0
    //   78: aload_0
    //   79: invokevirtual printStackTrace : ()V
    //   82: aconst_null
    //   83: areturn
    //   84: astore_1
    //   85: aload_0
    //   86: astore_2
    //   87: aload_1
    //   88: astore_0
    //   89: aload_2
    //   90: astore_1
    //   91: aload_1
    //   92: ifnull -> 107
    //   95: aload_1
    //   96: invokevirtual close : ()V
    //   99: goto -> 107
    //   102: astore_1
    //   103: aload_1
    //   104: invokevirtual printStackTrace : ()V
    //   107: aload_0
    //   108: athrow
    // Exception table:
    //   from	to	target	type
    //   8	26	57	java/lang/Exception
    //   8	26	51	finally
    //   28	33	47	java/lang/Exception
    //   28	33	84	finally
    //   33	37	40	java/io/IOException
    //   62	66	84	finally
    //   70	74	77	java/io/IOException
    //   95	99	102	java/io/IOException
  }
  
  public static OutputStream bytes2OutputStream(byte[] paramArrayOfbyte) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_1
    //   2: aload_0
    //   3: ifnull -> 101
    //   6: aload_0
    //   7: arraylength
    //   8: ifgt -> 14
    //   11: goto -> 101
    //   14: new java/io/ByteArrayOutputStream
    //   17: astore_2
    //   18: aload_2
    //   19: invokespecial <init> : ()V
    //   22: aload_2
    //   23: astore_1
    //   24: aload_2
    //   25: aload_0
    //   26: invokevirtual write : ([B)V
    //   29: aload_2
    //   30: invokevirtual close : ()V
    //   33: goto -> 41
    //   36: astore_0
    //   37: aload_0
    //   38: invokevirtual printStackTrace : ()V
    //   41: aload_2
    //   42: areturn
    //   43: astore_1
    //   44: aload_2
    //   45: astore_0
    //   46: aload_1
    //   47: astore_2
    //   48: goto -> 58
    //   51: astore_0
    //   52: goto -> 83
    //   55: astore_2
    //   56: aconst_null
    //   57: astore_0
    //   58: aload_0
    //   59: astore_1
    //   60: aload_2
    //   61: invokevirtual printStackTrace : ()V
    //   64: aload_0
    //   65: ifnull -> 80
    //   68: aload_0
    //   69: invokevirtual close : ()V
    //   72: goto -> 80
    //   75: astore_0
    //   76: aload_0
    //   77: invokevirtual printStackTrace : ()V
    //   80: aconst_null
    //   81: areturn
    //   82: astore_0
    //   83: aload_1
    //   84: ifnull -> 99
    //   87: aload_1
    //   88: invokevirtual close : ()V
    //   91: goto -> 99
    //   94: astore_1
    //   95: aload_1
    //   96: invokevirtual printStackTrace : ()V
    //   99: aload_0
    //   100: athrow
    //   101: aconst_null
    //   102: areturn
    // Exception table:
    //   from	to	target	type
    //   14	22	55	java/io/IOException
    //   14	22	51	finally
    //   24	29	43	java/io/IOException
    //   24	29	82	finally
    //   29	33	36	java/io/IOException
    //   60	64	82	finally
    //   68	72	75	java/io/IOException
    //   87	91	94	java/io/IOException
  }
  
  public static <T> T bytes2Parcelable(byte[] paramArrayOfbyte, Parcelable.Creator<T> paramCreator) {
    if (paramArrayOfbyte == null)
      return null; 
    Parcel parcel = Parcel.obtain();
    parcel.unmarshall(paramArrayOfbyte, 0, paramArrayOfbyte.length);
    parcel.setDataPosition(0);
    Object object = paramCreator.createFromParcel(parcel);
    parcel.recycle();
    return (T)object;
  }
  
  public static String bytes2String(byte[] paramArrayOfbyte) {
    return bytes2String(paramArrayOfbyte, "");
  }
  
  public static String bytes2String(byte[] paramArrayOfbyte, String paramString) {
    if (paramArrayOfbyte == null)
      return null; 
    try {
      return new String(paramArrayOfbyte, getSafeCharset(paramString));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return new String(paramArrayOfbyte);
    } 
  }
  
  public static byte[] chars2Bytes(char[] paramArrayOfchar) {
    if (paramArrayOfchar == null || paramArrayOfchar.length <= 0)
      return null; 
    int i = paramArrayOfchar.length;
    byte[] arrayOfByte = new byte[i];
    for (byte b = 0; b < i; b++)
      arrayOfByte[b] = (byte)paramArrayOfchar[b]; 
    return arrayOfByte;
  }
  
  public static int dp2px(float paramFloat) {
    return UtilsBridge.dp2px(paramFloat);
  }
  
  public static Bitmap drawable2Bitmap(Drawable paramDrawable) {
    return UtilsBridge.drawable2Bitmap(paramDrawable);
  }
  
  public static byte[] drawable2Bytes(Drawable paramDrawable) {
    return UtilsBridge.drawable2Bytes(paramDrawable);
  }
  
  public static byte[] drawable2Bytes(Drawable paramDrawable, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return UtilsBridge.drawable2Bytes(paramDrawable, paramCompressFormat, paramInt);
  }
  
  private static String getSafeCharset(String paramString) {
    if (!UtilsBridge.isSpace(paramString)) {
      String str = paramString;
      return !Charset.isSupported(paramString) ? "UTF-8" : str;
    } 
    return "UTF-8";
  }
  
  private static int hex2Dec(char paramChar) {
    if (paramChar >= '0' && paramChar <= '9')
      return paramChar - 48; 
    if (paramChar >= 'A' && paramChar <= 'F')
      return paramChar - 55; 
    throw new IllegalArgumentException();
  }
  
  public static byte[] hexString2Bytes(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    byte b = 0;
    if (bool)
      return new byte[0]; 
    int j = paramString.length();
    int i = j;
    String str = paramString;
    if (j % 2 != 0) {
      str = "0" + paramString;
      i = j + 1;
    } 
    char[] arrayOfChar = str.toUpperCase().toCharArray();
    byte[] arrayOfByte = new byte[i >> 1];
    while (b < i) {
      arrayOfByte[b >> 1] = (byte)(hex2Dec(arrayOfChar[b]) << 4 | hex2Dec(arrayOfChar[b + 1]));
      b += 2;
    } 
    return arrayOfByte;
  }
  
  public static int hexString2Int(String paramString) {
    return Integer.parseInt(paramString, 16);
  }
  
  public static ByteArrayOutputStream input2OutputStream(InputStream paramInputStream) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 6
    //   4: aconst_null
    //   5: areturn
    //   6: new java/io/ByteArrayOutputStream
    //   9: astore_2
    //   10: aload_2
    //   11: invokespecial <init> : ()V
    //   14: sipush #8192
    //   17: newarray byte
    //   19: astore_3
    //   20: aload_0
    //   21: aload_3
    //   22: iconst_0
    //   23: sipush #8192
    //   26: invokevirtual read : ([BII)I
    //   29: istore_1
    //   30: iload_1
    //   31: iconst_m1
    //   32: if_icmpeq -> 45
    //   35: aload_2
    //   36: aload_3
    //   37: iconst_0
    //   38: iload_1
    //   39: invokevirtual write : ([BII)V
    //   42: goto -> 20
    //   45: aload_0
    //   46: invokevirtual close : ()V
    //   49: goto -> 57
    //   52: astore_0
    //   53: aload_0
    //   54: invokevirtual printStackTrace : ()V
    //   57: aload_2
    //   58: areturn
    //   59: astore_2
    //   60: goto -> 82
    //   63: astore_2
    //   64: aload_2
    //   65: invokevirtual printStackTrace : ()V
    //   68: aload_0
    //   69: invokevirtual close : ()V
    //   72: goto -> 80
    //   75: astore_0
    //   76: aload_0
    //   77: invokevirtual printStackTrace : ()V
    //   80: aconst_null
    //   81: areturn
    //   82: aload_0
    //   83: invokevirtual close : ()V
    //   86: goto -> 94
    //   89: astore_0
    //   90: aload_0
    //   91: invokevirtual printStackTrace : ()V
    //   94: aload_2
    //   95: athrow
    // Exception table:
    //   from	to	target	type
    //   6	20	63	java/io/IOException
    //   6	20	59	finally
    //   20	30	63	java/io/IOException
    //   20	30	59	finally
    //   35	42	63	java/io/IOException
    //   35	42	59	finally
    //   45	49	52	java/io/IOException
    //   64	68	59	finally
    //   68	72	75	java/io/IOException
    //   82	86	89	java/io/IOException
  }
  
  public static byte[] inputStream2Bytes(InputStream paramInputStream) {
    return (paramInputStream == null) ? null : input2OutputStream(paramInputStream).toByteArray();
  }
  
  public static List<String> inputStream2Lines(InputStream paramInputStream) {
    return inputStream2Lines(paramInputStream, "");
  }
  
  public static List<String> inputStream2Lines(InputStream paramInputStream, String paramString) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_3
    //   2: new java/util/ArrayList
    //   5: astore #4
    //   7: aload #4
    //   9: invokespecial <init> : ()V
    //   12: new java/io/BufferedReader
    //   15: astore_2
    //   16: new java/io/InputStreamReader
    //   19: astore #5
    //   21: aload #5
    //   23: aload_0
    //   24: aload_1
    //   25: invokestatic getSafeCharset : (Ljava/lang/String;)Ljava/lang/String;
    //   28: invokespecial <init> : (Ljava/io/InputStream;Ljava/lang/String;)V
    //   31: aload_2
    //   32: aload #5
    //   34: invokespecial <init> : (Ljava/io/Reader;)V
    //   37: aload_2
    //   38: astore_0
    //   39: aload_2
    //   40: invokevirtual readLine : ()Ljava/lang/String;
    //   43: astore_1
    //   44: aload_1
    //   45: ifnull -> 62
    //   48: aload_2
    //   49: astore_0
    //   50: aload #4
    //   52: aload_1
    //   53: invokeinterface add : (Ljava/lang/Object;)Z
    //   58: pop
    //   59: goto -> 37
    //   62: aload_2
    //   63: invokevirtual close : ()V
    //   66: goto -> 74
    //   69: astore_0
    //   70: aload_0
    //   71: invokevirtual printStackTrace : ()V
    //   74: aload #4
    //   76: areturn
    //   77: astore_0
    //   78: aload_2
    //   79: astore_1
    //   80: aload_0
    //   81: astore_2
    //   82: goto -> 94
    //   85: astore_0
    //   86: aload_3
    //   87: astore_2
    //   88: goto -> 123
    //   91: astore_2
    //   92: aconst_null
    //   93: astore_1
    //   94: aload_1
    //   95: astore_0
    //   96: aload_2
    //   97: invokevirtual printStackTrace : ()V
    //   100: aload_1
    //   101: ifnull -> 116
    //   104: aload_1
    //   105: invokevirtual close : ()V
    //   108: goto -> 116
    //   111: astore_0
    //   112: aload_0
    //   113: invokevirtual printStackTrace : ()V
    //   116: aconst_null
    //   117: areturn
    //   118: astore_1
    //   119: aload_0
    //   120: astore_2
    //   121: aload_1
    //   122: astore_0
    //   123: aload_2
    //   124: ifnull -> 139
    //   127: aload_2
    //   128: invokevirtual close : ()V
    //   131: goto -> 139
    //   134: astore_1
    //   135: aload_1
    //   136: invokevirtual printStackTrace : ()V
    //   139: aload_0
    //   140: athrow
    // Exception table:
    //   from	to	target	type
    //   2	37	91	java/io/IOException
    //   2	37	85	finally
    //   39	44	77	java/io/IOException
    //   39	44	118	finally
    //   50	59	77	java/io/IOException
    //   50	59	118	finally
    //   62	66	69	java/io/IOException
    //   96	100	118	finally
    //   104	108	111	java/io/IOException
    //   127	131	134	java/io/IOException
  }
  
  public static String inputStream2String(InputStream paramInputStream, String paramString) {
    if (paramInputStream == null)
      return ""; 
    try {
      ByteArrayOutputStream byteArrayOutputStream = input2OutputStream(paramInputStream);
      return (byteArrayOutputStream == null) ? "" : byteArrayOutputStream.toString(getSafeCharset(paramString));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return "";
    } 
  }
  
  public static String int2HexString(int paramInt) {
    return Integer.toHexString(paramInt);
  }
  
  public static byte[] jsonArray2Bytes(JSONArray paramJSONArray) {
    return (paramJSONArray == null) ? null : paramJSONArray.toString().getBytes();
  }
  
  public static byte[] jsonObject2Bytes(JSONObject paramJSONObject) {
    return (paramJSONObject == null) ? null : paramJSONObject.toString().getBytes();
  }
  
  public static long memorySize2Byte(long paramLong, int paramInt) {
    return (paramLong < 0L) ? -1L : (paramLong * paramInt);
  }
  
  public static String millis2FitTimeSpan(long paramLong, int paramInt) {
    return UtilsBridge.millis2FitTimeSpan(paramLong, paramInt);
  }
  
  public static long millis2TimeSpan(long paramLong, int paramInt) {
    return paramLong / paramInt;
  }
  
  public static ByteArrayInputStream output2InputStream(OutputStream paramOutputStream) {
    return (paramOutputStream == null) ? null : new ByteArrayInputStream(((ByteArrayOutputStream)paramOutputStream).toByteArray());
  }
  
  public static byte[] outputStream2Bytes(OutputStream paramOutputStream) {
    return (paramOutputStream == null) ? null : ((ByteArrayOutputStream)paramOutputStream).toByteArray();
  }
  
  public static String outputStream2String(OutputStream paramOutputStream, String paramString) {
    if (paramOutputStream == null)
      return ""; 
    try {
      return new String(outputStream2Bytes(paramOutputStream), getSafeCharset(paramString));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return "";
    } 
  }
  
  public static byte[] parcelable2Bytes(Parcelable paramParcelable) {
    if (paramParcelable == null)
      return null; 
    Parcel parcel = Parcel.obtain();
    paramParcelable.writeToParcel(parcel, 0);
    byte[] arrayOfByte = parcel.marshall();
    parcel.recycle();
    return arrayOfByte;
  }
  
  public static int px2dp(float paramFloat) {
    return UtilsBridge.px2dp(paramFloat);
  }
  
  public static int px2sp(float paramFloat) {
    return UtilsBridge.px2sp(paramFloat);
  }
  
  public static byte[] serializable2Bytes(Serializable paramSerializable) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_1
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: aconst_null
    //   7: areturn
    //   8: new java/io/ObjectOutputStream
    //   11: astore_2
    //   12: new java/io/ByteArrayOutputStream
    //   15: astore_3
    //   16: aload_3
    //   17: invokespecial <init> : ()V
    //   20: aload_2
    //   21: aload_3
    //   22: invokespecial <init> : (Ljava/io/OutputStream;)V
    //   25: aload_2
    //   26: astore_1
    //   27: aload_2
    //   28: aload_0
    //   29: invokevirtual writeObject : (Ljava/lang/Object;)V
    //   32: aload_2
    //   33: astore_1
    //   34: aload_3
    //   35: invokevirtual toByteArray : ()[B
    //   38: astore_0
    //   39: aload_2
    //   40: invokevirtual close : ()V
    //   43: goto -> 51
    //   46: astore_1
    //   47: aload_1
    //   48: invokevirtual printStackTrace : ()V
    //   51: aload_0
    //   52: areturn
    //   53: astore_1
    //   54: aload_2
    //   55: astore_0
    //   56: aload_1
    //   57: astore_2
    //   58: goto -> 68
    //   61: astore_0
    //   62: goto -> 93
    //   65: astore_2
    //   66: aconst_null
    //   67: astore_0
    //   68: aload_0
    //   69: astore_1
    //   70: aload_2
    //   71: invokevirtual printStackTrace : ()V
    //   74: aload_0
    //   75: ifnull -> 90
    //   78: aload_0
    //   79: invokevirtual close : ()V
    //   82: goto -> 90
    //   85: astore_0
    //   86: aload_0
    //   87: invokevirtual printStackTrace : ()V
    //   90: aconst_null
    //   91: areturn
    //   92: astore_0
    //   93: aload_1
    //   94: ifnull -> 109
    //   97: aload_1
    //   98: invokevirtual close : ()V
    //   101: goto -> 109
    //   104: astore_1
    //   105: aload_1
    //   106: invokevirtual printStackTrace : ()V
    //   109: aload_0
    //   110: athrow
    // Exception table:
    //   from	to	target	type
    //   8	25	65	java/lang/Exception
    //   8	25	61	finally
    //   27	32	53	java/lang/Exception
    //   27	32	92	finally
    //   34	39	53	java/lang/Exception
    //   34	39	92	finally
    //   39	43	46	java/io/IOException
    //   70	74	92	finally
    //   78	82	85	java/io/IOException
    //   97	101	104	java/io/IOException
  }
  
  public static int sp2px(float paramFloat) {
    return UtilsBridge.sp2px(paramFloat);
  }
  
  public static byte[] string2Bytes(String paramString) {
    return string2Bytes(paramString, "");
  }
  
  public static byte[] string2Bytes(String paramString1, String paramString2) {
    if (paramString1 == null)
      return null; 
    try {
      return paramString1.getBytes(getSafeCharset(paramString2));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return paramString1.getBytes();
    } 
  }
  
  public static InputStream string2InputStream(String paramString1, String paramString2) {
    if (paramString1 == null)
      return null; 
    try {
      return new ByteArrayInputStream(paramString1.getBytes(getSafeCharset(paramString2)));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return null;
    } 
  }
  
  public static OutputStream string2OutputStream(String paramString1, String paramString2) {
    if (paramString1 == null)
      return null; 
    try {
      return bytes2OutputStream(paramString1.getBytes(getSafeCharset(paramString2)));
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return null;
    } 
  }
  
  public static long timeSpan2Millis(long paramLong, int paramInt) {
    return paramLong * paramInt;
  }
  
  public static Bitmap view2Bitmap(View paramView) {
    return UtilsBridge.view2Bitmap(paramView);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ConvertUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */