package com.luck.picture.lib.utils;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.Log;
import androidx.core.content.FileProvider;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectMimeType;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.channels.FileChannel;
import java.util.Locale;
import java.util.Objects;

public class PictureFileUtils {
  private static final int BYTE_SIZE = 1024;
  
  private static final String POSTFIX_AMR = ".amr";
  
  private static final String POSTFIX_JPG = ".jpg";
  
  private static final String POSTFIX_MP4 = ".mp4";
  
  static final String TAG = "PictureFileUtils";
  
  public static void close(Closeable paramCloseable) {
    if (paramCloseable instanceof Closeable)
      try {
        paramCloseable.close();
      } catch (Exception exception) {} 
  }
  
  public static void copyFile(String paramString1, String paramString2) {
    Exception exception;
    if (paramString1.equalsIgnoreCase(paramString2))
      return; 
    String str1 = null;
    FileOutputStream fileOutputStream = null;
    String str2 = null;
    FileInputStream fileInputStream = null;
    try {
      FileInputStream fileInputStream1 = new FileInputStream();
      this(paramString1);
      FileChannel fileChannel2 = fileInputStream1.getChannel();
      fileInputStream1 = fileInputStream;
    } catch (Exception null) {
    
    } finally {
      exception = null;
      paramString2 = null;
    } 
    try {
      exception.printStackTrace();
      close((Closeable)paramString1);
      close((Closeable)paramString2);
      return;
    } finally {}
  }
  
  public static File createCameraFile(Context paramContext, int paramInt, String paramString1, String paramString2, String paramString3) {
    return createMediaFile(paramContext, paramInt, paramString1, paramString2, paramString3);
  }
  
  public static String createFilePath(Context paramContext, String paramString1, String paramString2) {
    String str1;
    File file;
    String str3 = PictureMimeType.getLastSourceSuffix(paramString1);
    if (PictureMimeType.isHasVideo(paramString1)) {
      file = getRootDirFile(paramContext, 2);
      str1 = "VID_";
    } else if (PictureMimeType.isHasAudio((String)file)) {
      file = getRootDirFile((Context)str1, 3);
      str1 = "AUD_";
    } else {
      file = getRootDirFile((Context)str1, 1);
      str1 = "IMG_";
    } 
    StringBuilder stringBuilder = (new StringBuilder()).append(file.getPath()).append(File.separator);
    String str2 = paramString2;
    if (TextUtils.isEmpty(paramString2))
      str2 = DateUtils.getCreateFileName(str1) + str3; 
    return stringBuilder.append(str2).toString();
  }
  
  private static File createMediaFile(Context paramContext, int paramInt, String paramString1, String paramString2, String paramString3) {
    return createOutFile(paramContext, paramInt, paramString1, paramString2, paramString3);
  }
  
  private static File createOutFile(Context paramContext, int paramInt, String paramString1, String paramString2, String paramString3) {
    File file;
    paramContext = paramContext.getApplicationContext();
    if (TextUtils.isEmpty(paramString3)) {
      File file1;
      File file2;
      if (TextUtils.equals("mounted", Environment.getExternalStorageState())) {
        file2 = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM);
        file1 = new File(file2.getAbsolutePath() + File.separator + "Camera" + File.separator);
      } else {
        file2 = getRootDirFile((Context)file1, paramInt);
        file1 = new File(file2.getAbsolutePath() + File.separator);
      } 
      file = file1;
      if (!file2.exists()) {
        file2.mkdirs();
        file = file1;
      } 
    } else {
      file = new File((String)file);
      if (!((File)Objects.<File>requireNonNull(file.getParentFile())).exists())
        file.getParentFile().mkdirs(); 
    } 
    if (!file.exists())
      file.mkdirs(); 
    boolean bool = TextUtils.isEmpty(paramString1);
    if (paramInt != 2) {
      if (paramInt != 3) {
        String str = paramString2;
        if (TextUtils.isEmpty(paramString2))
          str = ".jpg"; 
        if (bool)
          paramString1 = DateUtils.getCreateFileName("IMG_") + str; 
        return new File(file, paramString1);
      } 
      if (bool)
        paramString1 = DateUtils.getCreateFileName("AUD_") + ".amr"; 
      return new File(file, paramString1);
    } 
    if (bool)
      paramString1 = DateUtils.getCreateFileName("VID_") + ".mp4"; 
    return new File(file, paramString1);
  }
  
  @Deprecated
  public static void deleteAllCacheDirFile(Context paramContext) {
    File file2 = paramContext.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
    byte b = 0;
    if (file2 != null) {
      File[] arrayOfFile = file2.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = 0; b1 < i; b1++) {
          File file = arrayOfFile[b1];
          if (file.isFile())
            file.delete(); 
        } 
      } 
    } 
    file2 = paramContext.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
    if (file2 != null) {
      File[] arrayOfFile = file2.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = 0; b1 < i; b1++) {
          file2 = arrayOfFile[b1];
          if (file2.isFile())
            file2.delete(); 
        } 
      } 
    } 
    File file1 = paramContext.getExternalFilesDir(Environment.DIRECTORY_MUSIC);
    if (file1 != null) {
      File[] arrayOfFile = file1.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (byte b1 = b; b1 < i; b1++) {
          file1 = arrayOfFile[b1];
          if (file1.isFile())
            file1.delete(); 
        } 
      } 
    } 
  }
  
  @Deprecated
  public static void deleteCacheDirFile(Context paramContext, int paramInt) {
    String str;
    if (paramInt == SelectMimeType.ofImage()) {
      str = Environment.DIRECTORY_PICTURES;
    } else {
      str = Environment.DIRECTORY_MOVIES;
    } 
    File file = paramContext.getExternalFilesDir(str);
    if (file != null) {
      File[] arrayOfFile = file.listFiles();
      if (arrayOfFile != null) {
        int i = arrayOfFile.length;
        for (paramInt = 0; paramInt < i; paramInt++) {
          file = arrayOfFile[paramInt];
          if (file.isFile())
            file.delete(); 
        } 
      } 
    } 
  }
  
  public static String formatAccurateUnitFileSize(long paramLong) {
    if (paramLong >= 0L) {
      double d;
      String str1;
      Long long_;
      if (paramLong < 1000L) {
        d = paramLong;
        str1 = "";
      } else if (paramLong < 1000000L) {
        d = paramLong / 1000.0D;
        str1 = "KB";
      } else if (paramLong < 1000000000L) {
        d = paramLong / 1000000.0D;
        str1 = "MB";
      } else {
        d = paramLong / 1.0E9D;
        str1 = "GB";
      } 
      String str3 = String.format(new Locale("zh"), "%.2f", new Object[] { Double.valueOf(d) });
      StringBuilder stringBuilder = new StringBuilder();
      String str2 = str3;
      if (Math.round(ValueOf.toDouble(str3)) - ValueOf.toDouble(str3) == 0.0D)
        long_ = Long.valueOf(Math.round(ValueOf.toDouble(str3))); 
      return stringBuilder.append(long_).append(str1).toString();
    } 
    throw new IllegalArgumentException("byteSize shouldn't be less than zero!");
  }
  
  public static String formatFileSize(long paramLong) {
    if (paramLong >= 0L) {
      Long long_;
      if (paramLong < 1024L) {
        String str1 = String.format("%.2f", new Object[] { Double.valueOf(paramLong) });
        double d1 = ValueOf.toDouble(str1);
        paramLong = Math.round(d1);
        StringBuilder stringBuilder1 = new StringBuilder();
        if (paramLong - d1 == 0.0D)
          long_ = Long.valueOf(paramLong); 
        return stringBuilder1.append(long_).append("B").toString();
      } 
      if (paramLong < 1048576L) {
        String str1 = String.format("%.2f", new Object[] { Double.valueOf(paramLong / 1024.0D) });
        double d1 = ValueOf.toDouble(str1);
        paramLong = Math.round(d1);
        StringBuilder stringBuilder1 = new StringBuilder();
        if (paramLong - d1 == 0.0D)
          long_ = Long.valueOf(paramLong); 
        return stringBuilder1.append(long_).append("KB").toString();
      } 
      if (paramLong < 1073741824L) {
        String str1 = String.format("%.2f", new Object[] { Double.valueOf(paramLong / 1048576.0D) });
        double d1 = ValueOf.toDouble(str1);
        paramLong = Math.round(d1);
        StringBuilder stringBuilder1 = new StringBuilder();
        if (paramLong - d1 == 0.0D)
          long_ = Long.valueOf(paramLong); 
        return stringBuilder1.append(long_).append("MB").toString();
      } 
      String str = String.format("%.2f", new Object[] { Double.valueOf(paramLong / 1.073741824E9D) });
      double d = ValueOf.toDouble(str);
      paramLong = Math.round(d);
      StringBuilder stringBuilder = new StringBuilder();
      if (paramLong - d == 0.0D)
        long_ = Long.valueOf(paramLong); 
      return stringBuilder.append(long_).append("GB").toString();
    } 
    throw new IllegalArgumentException("byteSize shouldn't be less than zero!");
  }
  
  public static String getDataColumn(Context paramContext, Uri paramUri, String paramString, String[] paramArrayOfString) {
    Cursor cursor1 = null;
    Cursor cursor2 = null;
    try {
      Cursor cursor = paramContext.getContentResolver().query(paramUri, new String[] { "_data" }, paramString, paramArrayOfString, null);
      if (cursor != null) {
        cursor2 = cursor;
        cursor1 = cursor;
        if (cursor.moveToFirst()) {
          cursor2 = cursor;
          cursor1 = cursor;
          String str = cursor.getString(cursor.getColumnIndexOrThrow("_data"));
          if (cursor != null)
            cursor.close(); 
          return str;
        } 
      } 
      if (cursor != null)
        cursor.close(); 
    } catch (IllegalArgumentException illegalArgumentException) {
      Cursor cursor;
      cursor2 = cursor1;
      Log.i("PictureFileUtils", String.format(Locale.getDefault(), "getDataColumn: _data - [%s]", new Object[] { illegalArgumentException.getMessage() }));
      if (cursor1 != null) {
        cursor = cursor1;
      } else {
        return "";
      } 
      cursor.close();
    } finally {}
    return "";
  }
  
  public static String getPath(Context paramContext, Uri paramUri) {
    String[] arrayOfString;
    Context context = paramContext.getApplicationContext();
    boolean bool = DocumentsContract.isDocumentUri(context, paramUri);
    paramContext = null;
    if (bool) {
      if (isExternalStorageDocument(paramUri)) {
        String[] arrayOfString1 = DocumentsContract.getDocumentId(paramUri).split(":");
        if ("primary".equalsIgnoreCase(arrayOfString1[0]))
          return SdkVersionUtils.isQ() ? (context.getExternalFilesDir(Environment.DIRECTORY_PICTURES) + "/" + arrayOfString1[1]) : (Environment.getExternalStorageDirectory() + "/" + arrayOfString1[1]); 
      } else {
        if (isDownloadsDocument(paramUri)) {
          String str = DocumentsContract.getDocumentId(paramUri);
          return getDataColumn(context, ContentUris.withAppendedId(Uri.parse("content://downloads/public_downloads"), ValueOf.toLong(str)), null, null);
        } 
        if (isMediaDocument(paramUri)) {
          Uri uri;
          arrayOfString = DocumentsContract.getDocumentId(paramUri).split(":");
          String str = arrayOfString[0];
          if ("image".equals(str)) {
            uri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
          } else if ("video".equals(str)) {
            uri = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
          } else if ("audio".equals(str)) {
            uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
          } 
          return getDataColumn(context, uri, "_id=?", new String[] { arrayOfString[1] });
        } 
      } 
    } else {
      if ("content".equalsIgnoreCase(arrayOfString.getScheme()))
        return isGooglePhotosUri((Uri)arrayOfString) ? arrayOfString.getLastPathSegment() : getDataColumn(context, (Uri)arrayOfString, null, null); 
      if ("file".equalsIgnoreCase(arrayOfString.getScheme()))
        return arrayOfString.getPath(); 
    } 
    return "";
  }
  
  private static File getRootDirFile(Context paramContext, int paramInt) {
    return new File(FileDirMap.getFileDirPath(paramContext, paramInt));
  }
  
  public static String getVideoThumbnailDir(Context paramContext) {
    File file = new File(paramContext.getExternalFilesDir("").getAbsolutePath(), "VideoThumbnail");
    if (!file.exists())
      file.mkdirs(); 
    return file.getAbsolutePath() + File.separator;
  }
  
  public static boolean isDownloadsDocument(Uri paramUri) {
    return "com.android.providers.downloads.documents".equals(paramUri.getAuthority());
  }
  
  public static boolean isExternalStorageDocument(Uri paramUri) {
    return "com.android.externalstorage.documents".equals(paramUri.getAuthority());
  }
  
  public static boolean isFileExists(String paramString) {
    boolean bool;
    if (!TextUtils.isEmpty(paramString) && (new File(paramString)).exists()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isGooglePhotosUri(Uri paramUri) {
    return "com.google.android.apps.photos.content".equals(paramUri.getAuthority());
  }
  
  public static boolean isImageFileExists(String paramString) {
    BitmapFactory.Options options = new BitmapFactory.Options();
    boolean bool = true;
    options.inJustDecodeBounds = true;
    options.inSampleSize = 2;
    BitmapFactory.decodeFile(paramString, options);
    if (options.outWidth <= 0 || options.outHeight <= 0)
      bool = false; 
    return bool;
  }
  
  public static boolean isMediaDocument(Uri paramUri) {
    return "com.android.providers.media.documents".equals(paramUri.getAuthority());
  }
  
  public static Uri parUri(Context paramContext, File paramFile) {
    return FileProvider.getUriForFile(paramContext, paramContext.getPackageName() + ".luckProvider", paramFile);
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
    close(inputStream1);
    close((Closeable)exception2);
    throw exception4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\PictureFileUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */