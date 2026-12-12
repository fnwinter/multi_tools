package com.yalantis.ucrop.util;

import android.content.ContentUris;
import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.Log;
import android.webkit.MimeTypeMap;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.channels.FileChannel;
import java.text.SimpleDateFormat;

public class FileUtils {
  public static final String GIF = ".gif";
  
  public static final String JPEG = ".jpeg";
  
  private static final String TAG = "FileUtils";
  
  public static final String WEBP = ".webp";
  
  private static final SimpleDateFormat sf = new SimpleDateFormat("yyyyMMddHHmmssSSS");
  
  public static void copyFile(Context paramContext, Uri paramUri1, Uri paramUri2) throws IOException {
    FileChannel fileChannel1;
    if (paramUri1.equals(paramUri2))
      return; 
    FileChannel fileChannel2 = null;
    Uri uri = null;
    try {
      InputStream inputStream = paramContext.getContentResolver().openInputStream(paramUri1);
    } finally {
      paramUri2 = null;
      paramContext = null;
    } 
    if (fileChannel1 != null)
      fileChannel1.close(); 
    if (paramContext != null)
      paramContext.close(); 
    throw paramUri2;
  }
  
  public static void copyFile(String paramString1, String paramString2) throws IOException {
    FileChannel fileChannel;
    if (paramString1.equalsIgnoreCase(paramString2))
      return; 
    FileOutputStream fileOutputStream = null;
    String str = null;
    try {
      FileInputStream fileInputStream = new FileInputStream();
      File file = new File();
      this(paramString1);
      this(file);
      FileChannel fileChannel1 = fileInputStream.getChannel();
      paramString1 = str;
    } finally {
      paramString2 = null;
    } 
    if (fileChannel != null)
      fileChannel.close(); 
    if (paramString1 != null)
      paramString1.close(); 
    throw paramString2;
  }
  
  public static String getCreateFileName() {
    long l = System.currentTimeMillis();
    return sf.format(Long.valueOf(l));
  }
  
  public static String getCreateFileName(String paramString) {
    long l = System.currentTimeMillis();
    return paramString + sf.format(Long.valueOf(l));
  }
  
  public static String getDataColumn(Context paramContext, Uri paramUri, String paramString, String[] paramArrayOfString) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #4
    //   3: aload_0
    //   4: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   7: aload_1
    //   8: iconst_1
    //   9: anewarray java/lang/String
    //   12: dup
    //   13: iconst_0
    //   14: ldc '_data'
    //   16: aastore
    //   17: aload_2
    //   18: aload_3
    //   19: aconst_null
    //   20: invokevirtual query : (Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    //   23: astore_0
    //   24: aload_0
    //   25: ifnull -> 72
    //   28: aload_0
    //   29: astore_1
    //   30: aload_0
    //   31: invokeinterface moveToFirst : ()Z
    //   36: ifeq -> 72
    //   39: aload_0
    //   40: astore_1
    //   41: aload_0
    //   42: aload_0
    //   43: ldc '_data'
    //   45: invokeinterface getColumnIndexOrThrow : (Ljava/lang/String;)I
    //   50: invokeinterface getString : (I)Ljava/lang/String;
    //   55: astore_2
    //   56: aload_0
    //   57: ifnull -> 66
    //   60: aload_0
    //   61: invokeinterface close : ()V
    //   66: aload_2
    //   67: areturn
    //   68: astore_2
    //   69: goto -> 97
    //   72: aload_0
    //   73: ifnull -> 131
    //   76: aload_0
    //   77: invokeinterface close : ()V
    //   82: goto -> 131
    //   85: astore_1
    //   86: aload #4
    //   88: astore_0
    //   89: aload_1
    //   90: astore_2
    //   91: goto -> 138
    //   94: astore_2
    //   95: aconst_null
    //   96: astore_0
    //   97: aload_0
    //   98: astore_1
    //   99: ldc 'FileUtils'
    //   101: invokestatic getDefault : ()Ljava/util/Locale;
    //   104: ldc 'getDataColumn: _data - [%s]'
    //   106: iconst_1
    //   107: anewarray java/lang/Object
    //   110: dup
    //   111: iconst_0
    //   112: aload_2
    //   113: invokevirtual getMessage : ()Ljava/lang/String;
    //   116: aastore
    //   117: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   120: invokestatic i : (Ljava/lang/String;Ljava/lang/String;)I
    //   123: pop
    //   124: aload_0
    //   125: ifnull -> 131
    //   128: goto -> 76
    //   131: aconst_null
    //   132: areturn
    //   133: astore_0
    //   134: aload_0
    //   135: astore_2
    //   136: aload_1
    //   137: astore_0
    //   138: aload_0
    //   139: ifnull -> 148
    //   142: aload_0
    //   143: invokeinterface close : ()V
    //   148: aload_2
    //   149: athrow
    // Exception table:
    //   from	to	target	type
    //   3	24	94	java/lang/IllegalArgumentException
    //   3	24	85	finally
    //   30	39	68	java/lang/IllegalArgumentException
    //   30	39	133	finally
    //   41	56	68	java/lang/IllegalArgumentException
    //   41	56	133	finally
    //   99	124	133	finally
  }
  
  public static String getInputPath(Uri paramUri) {
    return (isContent(paramUri.toString()) || isHasHttp(paramUri.toString())) ? paramUri.toString() : paramUri.getPath();
  }
  
  public static String getMimeTypeFromMediaContentUri(Context paramContext, Uri paramUri) {
    String str;
    if (paramUri.getScheme().equals("content")) {
      str = paramContext.getContentResolver().getType(paramUri);
    } else {
      str = MimeTypeMap.getFileExtensionFromUrl(paramUri.toString());
      str = MimeTypeMap.getSingleton().getMimeTypeFromExtension(str.toLowerCase());
    } 
    return str;
  }
  
  public static String getPath(Context paramContext, Uri paramUri) {
    Uri uri;
    boolean bool = DocumentsContract.isDocumentUri(paramContext, paramUri);
    String str = null;
    if (bool) {
      String[] arrayOfString;
      if (isExternalStorageDocument(paramUri)) {
        arrayOfString = DocumentsContract.getDocumentId(paramUri).split(":");
        if ("primary".equalsIgnoreCase(arrayOfString[0]))
          return Environment.getExternalStorageDirectory() + "/" + arrayOfString[1]; 
      } else {
        String str1;
        if (isDownloadsDocument(paramUri)) {
          str1 = DocumentsContract.getDocumentId(paramUri);
          if (!TextUtils.isEmpty(str1))
            try {
              return getDataColumn((Context)arrayOfString, ContentUris.withAppendedId(Uri.parse("content://downloads/public_downloads"), Long.valueOf(str1).longValue()), null, null);
            } catch (NumberFormatException numberFormatException) {
              Log.i("FileUtils", numberFormatException.getMessage());
              return null;
            }  
        } else if (isMediaDocument((Uri)str1)) {
          String[] arrayOfString1 = DocumentsContract.getDocumentId((Uri)str1).split(":");
          String str2 = arrayOfString1[0];
          if ("image".equals(str2)) {
            uri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
          } else if ("video".equals(str2)) {
            uri = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
          } else {
            str1 = str;
            if ("audio".equals(str2))
              uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI; 
          } 
          return getDataColumn((Context)numberFormatException, uri, "_id=?", new String[] { arrayOfString1[1] });
        } 
      } 
    } else {
      if ("content".equalsIgnoreCase(uri.getScheme()))
        return isGooglePhotosUri(uri) ? uri.getLastPathSegment() : getDataColumn((Context)numberFormatException, uri, null, null); 
      if ("file".equalsIgnoreCase(uri.getScheme()))
        return uri.getPath(); 
    } 
    return null;
  }
  
  public static String getPostfixDefaultEmpty(Context paramContext, boolean paramBoolean, Uri paramUri) {
    if (paramBoolean) {
      String str1 = getMimeTypeFromMediaContentUri(paramContext, paramUri);
      if (isGif(str1)) {
        str1 = ".gif";
      } else {
        if (isWebp(str1))
          return ".webp"; 
        str1 = "";
      } 
      return str1;
    } 
    String str = "";
  }
  
  public static String getPostfixDefaultJPEG(Context paramContext, boolean paramBoolean, Uri paramUri) {
    if (paramBoolean) {
      String str1 = getMimeTypeFromMediaContentUri(paramContext, paramUri);
      if (isGif(str1)) {
        str1 = ".gif";
      } else {
        if (isWebp(str1))
          return ".webp"; 
        str1 = ".jpeg";
      } 
      return str1;
    } 
    String str = ".jpeg";
  }
  
  public static boolean isContent(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : paramString.startsWith("content://");
  }
  
  public static boolean isDownloadsDocument(Uri paramUri) {
    return "com.android.providers.downloads.documents".equals(paramUri.getAuthority());
  }
  
  public static boolean isExternalStorageDocument(Uri paramUri) {
    return "com.android.externalstorage.documents".equals(paramUri.getAuthority());
  }
  
  public static boolean isGif(String paramString) {
    boolean bool;
    if (paramString != null && (paramString.equals("image/gif") || paramString.equals("image/GIF"))) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isGooglePhotosUri(Uri paramUri) {
    return "com.google.android.apps.photos.content".equals(paramUri.getAuthority());
  }
  
  public static boolean isHasAudio(String paramString) {
    boolean bool;
    if (paramString != null && paramString.startsWith("audio")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isHasHttp(String paramString) {
    boolean bool1 = TextUtils.isEmpty(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramString.startsWith("http") || paramString.startsWith("https") || paramString.startsWith("/http") || paramString.startsWith("/https"))
      bool = true; 
    return bool;
  }
  
  public static boolean isHasVideo(String paramString) {
    boolean bool;
    if (paramString != null && paramString.startsWith("video")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isMediaDocument(Uri paramUri) {
    return "com.android.providers.media.documents".equals(paramUri.getAuthority());
  }
  
  public static boolean isUrlHasVideo(String paramString) {
    boolean bool;
    if (!TextUtils.isEmpty(paramString) && paramString.toLowerCase().endsWith(".mp4")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isWebp(String paramString) {
    boolean bool;
    if (paramString != null && (paramString.equals("image/webp") || paramString.equals("image/WEBP"))) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static Uri replaceOutputUri(Context paramContext, boolean paramBoolean, Uri paramUri1, Uri paramUri2) {
    Uri uri;
    try {
      String str1;
      String str2 = getPostfixDefaultEmpty(paramContext, paramBoolean, paramUri1);
      if (TextUtils.isEmpty(str2))
        return paramUri2; 
      if (isContent(paramUri2.toString())) {
        str1 = paramUri2.toString();
      } else {
        str1 = paramUri2.getPath();
      } 
      str2 = str1.replace(str1.substring(str1.lastIndexOf(".")), str2);
      if (isContent(str2)) {
        uri = Uri.parse(str2);
      } else {
        File file = new File();
        this(str2);
        uri = Uri.fromFile(file);
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
      uri = paramUri2;
    } 
    return uri;
  }
  
  public static boolean writeFileFromIS(InputStream paramInputStream, OutputStream paramOutputStream) {
    Exception exception1;
    InputStream inputStream1;
    InputStream inputStream2;
    Exception exception2;
    Exception exception4;
    BufferedOutputStream bufferedOutputStream = null;
    InputStream inputStream3 = null;
    try {
      InputStream inputStream = new BufferedInputStream();
    } catch (Exception exception3) {
    
    } finally {
      exception4 = null;
      paramInputStream = null;
      exception1 = exception3;
    } 
    try {
      inputStream2.printStackTrace();
      return false;
    } finally {
      exception4 = null;
      exception2 = exception1;
    } 
    BitmapLoadUtils.close(inputStream1);
    BitmapLoadUtils.close((Closeable)exception2);
    throw exception4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\FileUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */