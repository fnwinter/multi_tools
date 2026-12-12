package com.blankj.utilcode.util;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import android.os.storage.StorageManager;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.Log;
import androidx.core.content.FileProvider;
import java.io.File;
import java.lang.reflect.Array;
import java.lang.reflect.Method;

public final class UriUtils {
  private UriUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static File copyUri2Cache(Uri paramUri) {
    // Byte code:
    //   0: ldc 'UriUtils'
    //   2: ldc 'copyUri2Cache() called'
    //   4: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   7: pop
    //   8: aconst_null
    //   9: astore_2
    //   10: invokestatic getApp : ()Landroid/app/Application;
    //   13: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   16: aload_0
    //   17: invokevirtual openInputStream : (Landroid/net/Uri;)Ljava/io/InputStream;
    //   20: astore_1
    //   21: aload_1
    //   22: astore_0
    //   23: new java/io/File
    //   26: astore_2
    //   27: aload_1
    //   28: astore_0
    //   29: invokestatic getApp : ()Landroid/app/Application;
    //   32: invokevirtual getCacheDir : ()Ljava/io/File;
    //   35: astore #4
    //   37: aload_1
    //   38: astore_0
    //   39: new java/lang/StringBuilder
    //   42: astore_3
    //   43: aload_1
    //   44: astore_0
    //   45: aload_3
    //   46: ldc ''
    //   48: invokespecial <init> : (Ljava/lang/String;)V
    //   51: aload_1
    //   52: astore_0
    //   53: aload_2
    //   54: aload #4
    //   56: aload_3
    //   57: invokestatic currentTimeMillis : ()J
    //   60: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   63: invokevirtual toString : ()Ljava/lang/String;
    //   66: invokespecial <init> : (Ljava/io/File;Ljava/lang/String;)V
    //   69: aload_1
    //   70: astore_0
    //   71: aload_2
    //   72: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   75: aload_1
    //   76: invokestatic writeFileFromIS : (Ljava/lang/String;Ljava/io/InputStream;)Z
    //   79: pop
    //   80: aload_1
    //   81: ifnull -> 96
    //   84: aload_1
    //   85: invokevirtual close : ()V
    //   88: goto -> 96
    //   91: astore_0
    //   92: aload_0
    //   93: invokevirtual printStackTrace : ()V
    //   96: aload_2
    //   97: areturn
    //   98: astore_2
    //   99: goto -> 111
    //   102: astore_1
    //   103: aload_2
    //   104: astore_0
    //   105: goto -> 136
    //   108: astore_2
    //   109: aconst_null
    //   110: astore_1
    //   111: aload_1
    //   112: astore_0
    //   113: aload_2
    //   114: invokevirtual printStackTrace : ()V
    //   117: aload_1
    //   118: ifnull -> 133
    //   121: aload_1
    //   122: invokevirtual close : ()V
    //   125: goto -> 133
    //   128: astore_0
    //   129: aload_0
    //   130: invokevirtual printStackTrace : ()V
    //   133: aconst_null
    //   134: areturn
    //   135: astore_1
    //   136: aload_0
    //   137: ifnull -> 152
    //   140: aload_0
    //   141: invokevirtual close : ()V
    //   144: goto -> 152
    //   147: astore_0
    //   148: aload_0
    //   149: invokevirtual printStackTrace : ()V
    //   152: aload_1
    //   153: athrow
    // Exception table:
    //   from	to	target	type
    //   10	21	108	java/io/FileNotFoundException
    //   10	21	102	finally
    //   23	27	98	java/io/FileNotFoundException
    //   23	27	135	finally
    //   29	37	98	java/io/FileNotFoundException
    //   29	37	135	finally
    //   39	43	98	java/io/FileNotFoundException
    //   39	43	135	finally
    //   45	51	98	java/io/FileNotFoundException
    //   45	51	135	finally
    //   53	69	98	java/io/FileNotFoundException
    //   53	69	135	finally
    //   71	80	98	java/io/FileNotFoundException
    //   71	80	135	finally
    //   84	88	91	java/io/IOException
    //   113	117	135	finally
    //   121	125	128	java/io/IOException
    //   140	144	147	java/io/IOException
  }
  
  public static Uri file2Uri(File paramFile) {
    if (!UtilsBridge.isFileExists(paramFile))
      return null; 
    String str = Utils.getApp().getPackageName() + ".utilcode.fileprovider";
    return FileProvider.getUriForFile((Context)Utils.getApp(), str, paramFile);
  }
  
  private static File getFileFromUri(Uri paramUri, String paramString) {
    return getFileFromUri(paramUri, null, null, paramString);
  }
  
  private static File getFileFromUri(Uri paramUri, String paramString1, String[] paramArrayOfString, String paramString2) {
    if ("com.google.android.apps.photos.content".equals(paramUri.getAuthority())) {
      if (!TextUtils.isEmpty(paramUri.getLastPathSegment()))
        return new File(paramUri.getLastPathSegment()); 
    } else if ("com.tencent.mtt.fileprovider".equals(paramUri.getAuthority())) {
      String str = paramUri.getPath();
      if (!TextUtils.isEmpty(str))
        return new File(Environment.getExternalStorageDirectory(), str.substring("/QQBrowser".length(), str.length())); 
    } else if ("com.huawei.hidisk.fileprovider".equals(paramUri.getAuthority())) {
      String str = paramUri.getPath();
      if (!TextUtils.isEmpty(str))
        return new File(str.replace("/root", "")); 
    } 
    Cursor cursor = Utils.getApp().getContentResolver().query(paramUri, new String[] { "_data" }, paramString1, paramArrayOfString, null);
    if (cursor == null) {
      Log.d("UriUtils", paramUri.toString() + " parse failed(cursor is null). -> " + paramString2);
      return null;
    } 
    try {
      if (cursor.moveToFirst()) {
        int i = cursor.getColumnIndex("_data");
        if (i > -1) {
          File file = new File(cursor.getString(i));
          cursor.close();
          return file;
        } 
        StringBuilder stringBuilder1 = new StringBuilder();
        this();
        Log.d("UriUtils", stringBuilder1.append(paramUri.toString()).append(" parse failed(columnIndex: ").append(i).append(" is wrong). -> ").append(paramString2).toString());
        cursor.close();
        return null;
      } 
      StringBuilder stringBuilder = new StringBuilder();
      this();
      Log.d("UriUtils", stringBuilder.append(paramUri.toString()).append(" parse failed(moveToFirst return false). -> ").append(paramString2).toString());
      cursor.close();
      return null;
    } catch (Exception exception) {
      StringBuilder stringBuilder = new StringBuilder();
      this();
      Log.d("UriUtils", stringBuilder.append(paramUri.toString()).append(" parse failed. -> ").append(paramString2).toString());
      cursor.close();
      return null;
    } finally {}
    cursor.close();
    throw paramUri;
  }
  
  public static Uri res2Uri(String paramString) {
    return Uri.parse("android.resource://" + Utils.getApp().getPackageName() + "/" + paramString);
  }
  
  public static byte[] uri2Bytes(Uri paramUri) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 6
    //   4: aconst_null
    //   5: areturn
    //   6: invokestatic getApp : ()Landroid/app/Application;
    //   9: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   12: aload_0
    //   13: invokevirtual openInputStream : (Landroid/net/Uri;)Ljava/io/InputStream;
    //   16: astore_1
    //   17: aload_1
    //   18: astore_0
    //   19: aload_1
    //   20: invokestatic inputStream2Bytes : (Ljava/io/InputStream;)[B
    //   23: astore_2
    //   24: aload_1
    //   25: ifnull -> 40
    //   28: aload_1
    //   29: invokevirtual close : ()V
    //   32: goto -> 40
    //   35: astore_0
    //   36: aload_0
    //   37: invokevirtual printStackTrace : ()V
    //   40: aload_2
    //   41: areturn
    //   42: astore_2
    //   43: goto -> 55
    //   46: astore_0
    //   47: aconst_null
    //   48: astore_2
    //   49: goto -> 94
    //   52: astore_2
    //   53: aconst_null
    //   54: astore_1
    //   55: aload_1
    //   56: astore_0
    //   57: aload_2
    //   58: invokevirtual printStackTrace : ()V
    //   61: aload_1
    //   62: astore_0
    //   63: ldc 'UriUtils'
    //   65: ldc 'uri to bytes failed.'
    //   67: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   70: pop
    //   71: aload_1
    //   72: ifnull -> 87
    //   75: aload_1
    //   76: invokevirtual close : ()V
    //   79: goto -> 87
    //   82: astore_0
    //   83: aload_0
    //   84: invokevirtual printStackTrace : ()V
    //   87: aconst_null
    //   88: areturn
    //   89: astore_1
    //   90: aload_0
    //   91: astore_2
    //   92: aload_1
    //   93: astore_0
    //   94: aload_2
    //   95: ifnull -> 110
    //   98: aload_2
    //   99: invokevirtual close : ()V
    //   102: goto -> 110
    //   105: astore_1
    //   106: aload_1
    //   107: invokevirtual printStackTrace : ()V
    //   110: aload_0
    //   111: athrow
    // Exception table:
    //   from	to	target	type
    //   6	17	52	java/io/FileNotFoundException
    //   6	17	46	finally
    //   19	24	42	java/io/FileNotFoundException
    //   19	24	89	finally
    //   28	32	35	java/io/IOException
    //   57	61	89	finally
    //   63	71	89	finally
    //   75	79	82	java/io/IOException
    //   98	102	105	java/io/IOException
  }
  
  public static File uri2File(Uri paramUri) {
    if (paramUri == null)
      return null; 
    File file = uri2FileReal(paramUri);
    return (file != null) ? file : copyUri2Cache(paramUri);
  }
  
  public static File uri2FileNoCacheCopy(Uri paramUri) {
    return (paramUri == null) ? null : uri2FileReal(paramUri);
  }
  
  private static File uri2FileReal(Uri paramUri) {
    Uri uri;
    Log.d("UriUtils", paramUri.toString());
    String str2 = paramUri.getAuthority();
    String str1 = paramUri.getScheme();
    String str3 = paramUri.getPath();
    int i = 0;
    if (str3 != null) {
      File file;
      for (byte b = 0; b < 2; b++) {
        (new String[2])[0] = "/external/";
        (new String[2])[1] = "/external_path/";
        file = (File)(new String[2])[b];
        if (str3.startsWith((String)file)) {
          File file1 = new File(Environment.getExternalStorageDirectory().getAbsolutePath() + str3.replace((CharSequence)file, "/"));
          if (file1.exists()) {
            Log.d("UriUtils", paramUri.toString() + " -> " + file);
            return file1;
          } 
        } 
      } 
      if (str3.startsWith("/files_path/")) {
        file = new File(Utils.getApp().getFilesDir().getAbsolutePath() + str3.replace("/files_path/", "/"));
      } else if (str3.startsWith("/cache_path/")) {
        file = new File(Utils.getApp().getCacheDir().getAbsolutePath() + str3.replace("/cache_path/", "/"));
      } else if (str3.startsWith("/external_files_path/")) {
        file = new File(Utils.getApp().getExternalFilesDir(null).getAbsolutePath() + str3.replace("/external_files_path/", "/"));
      } else if (str3.startsWith("/external_cache_path/")) {
        file = new File(Utils.getApp().getExternalCacheDir().getAbsolutePath() + str3.replace("/external_cache_path/", "/"));
      } else {
        file = null;
      } 
      if (file != null && file.exists()) {
        Log.d("UriUtils", paramUri.toString() + " -> " + str3);
        return file;
      } 
    } 
    if ("file".equals(str1)) {
      if (str3 != null)
        return new File(str3); 
      Log.d("UriUtils", paramUri.toString() + " parse failed. -> 0");
      return null;
    } 
    if (DocumentsContract.isDocumentUri((Context)Utils.getApp(), paramUri)) {
      String[] arrayOfString;
      if ("com.android.externalstorage.documents".equals(str2)) {
        arrayOfString = DocumentsContract.getDocumentId(paramUri).split(":");
        String str = arrayOfString[0];
        if ("primary".equalsIgnoreCase(str))
          return new File(Environment.getExternalStorageDirectory() + "/" + arrayOfString[1]); 
        StorageManager storageManager = (StorageManager)Utils.getApp().getSystemService("storage");
        try {
          Class<?> clazz = Class.forName("android.os.storage.StorageVolume");
          Method method6 = storageManager.getClass().getMethod("getVolumeList", new Class[0]);
          Method method3 = clazz.getMethod("getUuid", new Class[0]);
          Method method2 = clazz.getMethod("getState", new Class[0]);
          Method method1 = clazz.getMethod("getPath", new Class[0]);
          Method method4 = clazz.getMethod("isPrimary", new Class[0]);
          Method method5 = clazz.getMethod("isEmulated", new Class[0]);
          Object object = method6.invoke(storageManager, new Object[0]);
          i = Array.getLength(object);
          for (byte b = 0; b < i; b++) {
            Object object1 = Array.get(object, b);
            if (("mounted".equals(method2.invoke(object1, new Object[0])) || "mounted_ro".equals(method2.invoke(object1, new Object[0]))) && (!((Boolean)method4.invoke(object1, new Object[0])).booleanValue() || !((Boolean)method5.invoke(object1, new Object[0])).booleanValue())) {
              String str4 = (String)method3.invoke(object1, new Object[0]);
              if (str4 != null && str4.equals(str)) {
                object = new StringBuilder();
                super();
                return new File(object.append(method1.invoke(object1, new Object[0])).append("/").append(arrayOfString[1]).toString());
              } 
            } 
          } 
        } catch (Exception exception1) {
          Log.d("UriUtils", paramUri.toString() + " parse failed. " + exception1.toString() + " -> 1_0");
        } 
        Log.d("UriUtils", paramUri.toString() + " parse failed. -> 1_0");
        return null;
      } 
      if ("com.android.providers.downloads.documents".equals(arrayOfString)) {
        String str = DocumentsContract.getDocumentId(paramUri);
        if (TextUtils.isEmpty(str)) {
          Log.d("UriUtils", paramUri.toString() + " parse failed(id is null). -> 1_1");
          return null;
        } 
        if (str.startsWith("raw:"))
          return new File(str.substring(4)); 
        if (str.startsWith("msf:"))
          str = str.split(":")[1]; 
        try {
          long l = Long.parseLong(str);
          int j = i;
          while (true) {
            if (j < 3) {
              (new String[3])[0] = "content://downloads/public_downloads";
              (new String[3])[1] = "content://downloads/all_downloads";
              (new String[3])[2] = "content://downloads/my_downloads";
              Uri uri1 = ContentUris.withAppendedId(Uri.parse((new String[3])[j]), l);
              try {
                File file = getFileFromUri(uri1, "1_1");
                if (file != null)
                  return file; 
              } catch (Exception exception1) {}
              j++;
              continue;
            } 
            Log.d("UriUtils", paramUri.toString() + " parse failed. -> 1_1");
            return null;
          } 
        } catch (Exception exception) {
          return null;
        } 
      } 
      if ("com.android.providers.media.documents".equals(arrayOfString)) {
        String[] arrayOfString1 = DocumentsContract.getDocumentId((Uri)exception).split(":");
        str1 = arrayOfString1[0];
        if ("image".equals(str1)) {
          uri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
        } else if ("video".equals(str1)) {
          uri = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
        } else {
          if ("audio".equals(str1)) {
            uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
            return getFileFromUri(uri, "_id=?", new String[] { arrayOfString1[1] }, "1_2");
          } 
          Log.d("UriUtils", uri.toString() + " parse failed. -> 1_2");
          return null;
        } 
        return getFileFromUri(uri, "_id=?", new String[] { arrayOfString1[1] }, "1_2");
      } 
      if ("content".equals(str1))
        return getFileFromUri(uri, "1_3"); 
      Log.d("UriUtils", uri.toString() + " parse failed. -> 1_4");
      return null;
    } 
    if ("content".equals(str1))
      return getFileFromUri(uri, "2"); 
    Log.d("UriUtils", uri.toString() + " parse failed. -> 3");
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UriUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */