package com.luck.picture.lib.utils;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.entity.MediaExtraInfo;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import com.luck.picture.lib.thread.PictureThreadUtils;
import java.io.File;
import java.net.URLConnection;

public class MediaUtils {
  public static final String QUERY_ARG_SQL_LIMIT = "android:query-arg-sql-limit";
  
  public static Bundle createQueryArgsBundle(String paramString1, String[] paramArrayOfString, int paramInt1, int paramInt2, String paramString2) {
    Bundle bundle = new Bundle();
    bundle.putString("android:query-arg-sql-selection", paramString1);
    bundle.putStringArray("android:query-arg-sql-selection-args", paramArrayOfString);
    bundle.putString("android:query-arg-sql-sort-order", paramString2);
    if (SdkVersionUtils.isR())
      bundle.putString("android:query-arg-sql-limit", paramInt1 + " offset " + paramInt2); 
    return bundle;
  }
  
  public static void deleteUri(Context paramContext, String paramString) {
    try {
      if (!TextUtils.isEmpty(paramString) && PictureMimeType.isContent(paramString))
        paramContext.getContentResolver().delete(Uri.parse(paramString), null, null); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static String generateCameraFolderName(String paramString) {
    String str;
    File file = new File(paramString);
    if (file.getParentFile() != null) {
      str = file.getParentFile().getName();
    } else {
      str = "Camera";
    } 
    return str;
  }
  
  public static void getAsyncVideoThumbnail(final Context context, final String url, final OnCallbackListener<MediaExtraInfo> call) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<MediaExtraInfo>() {
          final OnCallbackListener val$call;
          
          final Context val$context;
          
          final String val$url;
          
          public MediaExtraInfo doInBackground() {
            return MediaUtils.getVideoThumbnail(context, url);
          }
          
          public void onSuccess(MediaExtraInfo param1MediaExtraInfo) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnCallbackListener onCallbackListener = call;
            if (onCallbackListener != null)
              onCallbackListener.onCall(param1MediaExtraInfo); 
          }
        });
  }
  
  public static MediaExtraInfo getAudioSize(Context paramContext, String paramString) {
    MediaExtraInfo mediaExtraInfo = new MediaExtraInfo();
    if (PictureMimeType.isHasHttp(paramString))
      return mediaExtraInfo; 
    MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
    try {
      if (PictureMimeType.isContent(paramString)) {
        mediaMetadataRetriever.setDataSource(paramContext, Uri.parse(paramString));
      } else {
        mediaMetadataRetriever.setDataSource(paramString);
      } 
      mediaExtraInfo.setDuration(ValueOf.toLong(mediaMetadataRetriever.extractMetadata(9)));
      try {
        mediaMetadataRetriever.release();
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
      mediaMetadataRetriever.release();
    } finally {}
    return mediaExtraInfo;
  }
  
  public static int getDCIMLastImageId(Context paramContext, String paramString) {
    int i = -1;
    Cursor cursor4 = null;
    Cursor cursor3 = null;
    Cursor cursor1 = cursor3;
    Cursor cursor2 = cursor4;
    try {
      Cursor cursor;
      String[] arrayOfString = new String[1];
      cursor1 = cursor3;
      cursor2 = cursor4;
      StringBuilder stringBuilder = new StringBuilder();
      cursor1 = cursor3;
      cursor2 = cursor4;
      this("%");
      cursor1 = cursor3;
      cursor2 = cursor4;
      arrayOfString[0] = stringBuilder.append(paramString).append("%").toString();
      cursor1 = cursor3;
      cursor2 = cursor4;
      if (SdkVersionUtils.isR()) {
        cursor1 = cursor3;
        cursor2 = cursor4;
        Bundle bundle = createQueryArgsBundle("_data like ?", arrayOfString, 1, 0, "_id DESC");
        cursor1 = cursor3;
        cursor2 = cursor4;
        cursor = paramContext.getApplicationContext().getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, null, bundle, null);
      } else {
        cursor1 = cursor3;
        cursor2 = cursor4;
        cursor = cursor.getApplicationContext().getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, null, "_data like ?", arrayOfString, "_id DESC limit 1 offset 0");
      } 
      if (cursor != null) {
        cursor1 = cursor;
        cursor2 = cursor;
        if (cursor.getCount() > 0) {
          cursor1 = cursor;
          cursor2 = cursor;
          if (cursor.moveToFirst()) {
            cursor1 = cursor;
            cursor2 = cursor;
            int j = cursor.getInt(cursor.getColumnIndex("_id"));
            cursor1 = cursor;
            cursor2 = cursor;
            int k = DateUtils.dateDiffer(cursor.getLong(cursor.getColumnIndex("date_added")));
            if (k <= 1)
              i = j; 
            if (cursor != null)
              cursor.close(); 
            return i;
          } 
        } 
      } 
      if (cursor != null)
        cursor.close(); 
      return -1;
    } catch (Exception exception) {
      cursor1 = cursor2;
      exception.printStackTrace();
      if (cursor2 != null)
        cursor2.close(); 
      return -1;
    } finally {}
    if (cursor1 != null)
      cursor1.close(); 
    throw paramContext;
  }
  
  public static MediaExtraInfo getImageSize(Context paramContext, String paramString) {
    // Byte code:
    //   0: new com/luck/picture/lib/entity/MediaExtraInfo
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #5
    //   9: aload_1
    //   10: invokestatic isHasHttp : (Ljava/lang/String;)Z
    //   13: ifeq -> 19
    //   16: aload #5
    //   18: areturn
    //   19: aconst_null
    //   20: astore_3
    //   21: aconst_null
    //   22: astore #4
    //   24: aload #4
    //   26: astore_2
    //   27: new android/graphics/BitmapFactory$Options
    //   30: astore #6
    //   32: aload #4
    //   34: astore_2
    //   35: aload #6
    //   37: invokespecial <init> : ()V
    //   40: aload #4
    //   42: astore_2
    //   43: aload #6
    //   45: iconst_1
    //   46: putfield inJustDecodeBounds : Z
    //   49: aload #4
    //   51: astore_2
    //   52: aload_1
    //   53: invokestatic isContent : (Ljava/lang/String;)Z
    //   56: ifeq -> 74
    //   59: aload #4
    //   61: astore_2
    //   62: aload_0
    //   63: aload_1
    //   64: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
    //   67: invokestatic openInputStream : (Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    //   70: astore_0
    //   71: goto -> 86
    //   74: aload #4
    //   76: astore_2
    //   77: new java/io/FileInputStream
    //   80: dup
    //   81: aload_1
    //   82: invokespecial <init> : (Ljava/lang/String;)V
    //   85: astore_0
    //   86: aload_0
    //   87: aconst_null
    //   88: aload #6
    //   90: invokestatic decodeStream : (Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    //   93: pop
    //   94: aload #5
    //   96: aload #6
    //   98: getfield outWidth : I
    //   101: invokevirtual setWidth : (I)V
    //   104: aload #5
    //   106: aload #6
    //   108: getfield outHeight : I
    //   111: invokevirtual setHeight : (I)V
    //   114: aload_0
    //   115: invokestatic close : (Ljava/io/Closeable;)V
    //   118: goto -> 150
    //   121: astore_1
    //   122: aload_0
    //   123: astore_2
    //   124: aload_1
    //   125: astore_0
    //   126: goto -> 153
    //   129: astore_1
    //   130: goto -> 140
    //   133: astore_0
    //   134: goto -> 153
    //   137: astore_1
    //   138: aload_3
    //   139: astore_0
    //   140: aload_0
    //   141: astore_2
    //   142: aload_1
    //   143: invokevirtual printStackTrace : ()V
    //   146: aload_0
    //   147: invokestatic close : (Ljava/io/Closeable;)V
    //   150: aload #5
    //   152: areturn
    //   153: aload_2
    //   154: invokestatic close : (Ljava/io/Closeable;)V
    //   157: aload_0
    //   158: athrow
    // Exception table:
    //   from	to	target	type
    //   27	32	137	java/lang/Exception
    //   27	32	133	finally
    //   35	40	137	java/lang/Exception
    //   35	40	133	finally
    //   43	49	137	java/lang/Exception
    //   43	49	133	finally
    //   52	59	137	java/lang/Exception
    //   52	59	133	finally
    //   62	71	137	java/lang/Exception
    //   62	71	133	finally
    //   77	86	137	java/lang/Exception
    //   77	86	133	finally
    //   86	114	129	java/lang/Exception
    //   86	114	121	finally
    //   142	146	133	finally
  }
  
  @Deprecated
  public static MediaExtraInfo getImageSize(String paramString) {
    // Byte code:
    //   0: new com/luck/picture/lib/entity/MediaExtraInfo
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #4
    //   9: aconst_null
    //   10: astore_3
    //   11: aconst_null
    //   12: astore_2
    //   13: aload_2
    //   14: astore_1
    //   15: new android/graphics/BitmapFactory$Options
    //   18: astore #5
    //   20: aload_2
    //   21: astore_1
    //   22: aload #5
    //   24: invokespecial <init> : ()V
    //   27: aload_2
    //   28: astore_1
    //   29: aload #5
    //   31: iconst_1
    //   32: putfield inJustDecodeBounds : Z
    //   35: aload_2
    //   36: astore_1
    //   37: aload_0
    //   38: invokestatic isContent : (Ljava/lang/String;)Z
    //   41: ifeq -> 63
    //   44: aload_2
    //   45: astore_1
    //   46: invokestatic getInstance : ()Lcom/luck/picture/lib/app/PictureAppMaster;
    //   49: invokevirtual getAppContext : ()Landroid/content/Context;
    //   52: aload_0
    //   53: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
    //   56: invokestatic openInputStream : (Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    //   59: astore_0
    //   60: goto -> 74
    //   63: aload_2
    //   64: astore_1
    //   65: new java/io/FileInputStream
    //   68: dup
    //   69: aload_0
    //   70: invokespecial <init> : (Ljava/lang/String;)V
    //   73: astore_0
    //   74: aload_0
    //   75: aconst_null
    //   76: aload #5
    //   78: invokestatic decodeStream : (Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    //   81: pop
    //   82: aload #4
    //   84: aload #5
    //   86: getfield outWidth : I
    //   89: invokevirtual setWidth : (I)V
    //   92: aload #4
    //   94: aload #5
    //   96: getfield outHeight : I
    //   99: invokevirtual setHeight : (I)V
    //   102: aload_0
    //   103: invokestatic close : (Ljava/io/Closeable;)V
    //   106: goto -> 138
    //   109: astore_2
    //   110: aload_0
    //   111: astore_1
    //   112: aload_2
    //   113: astore_0
    //   114: goto -> 141
    //   117: astore_2
    //   118: goto -> 128
    //   121: astore_0
    //   122: goto -> 141
    //   125: astore_2
    //   126: aload_3
    //   127: astore_0
    //   128: aload_0
    //   129: astore_1
    //   130: aload_2
    //   131: invokevirtual printStackTrace : ()V
    //   134: aload_0
    //   135: invokestatic close : (Ljava/io/Closeable;)V
    //   138: aload #4
    //   140: areturn
    //   141: aload_1
    //   142: invokestatic close : (Ljava/io/Closeable;)V
    //   145: aload_0
    //   146: athrow
    // Exception table:
    //   from	to	target	type
    //   15	20	125	java/lang/Exception
    //   15	20	121	finally
    //   22	27	125	java/lang/Exception
    //   22	27	121	finally
    //   29	35	125	java/lang/Exception
    //   29	35	121	finally
    //   37	44	125	java/lang/Exception
    //   37	44	121	finally
    //   46	60	125	java/lang/Exception
    //   46	60	121	finally
    //   65	74	125	java/lang/Exception
    //   65	74	121	finally
    //   74	102	117	java/lang/Exception
    //   74	102	109	finally
    //   130	134	121	finally
  }
  
  public static void getImageSize(final Context context, final String url, final OnCallbackListener<MediaExtraInfo> call) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<MediaExtraInfo>() {
          final OnCallbackListener val$call;
          
          final Context val$context;
          
          final String val$url;
          
          public MediaExtraInfo doInBackground() {
            return MediaUtils.getImageSize(context, url);
          }
          
          public void onSuccess(MediaExtraInfo param1MediaExtraInfo) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnCallbackListener onCallbackListener = call;
            if (onCallbackListener != null)
              onCallbackListener.onCall(param1MediaExtraInfo); 
          }
        });
  }
  
  private static String getMimeType(File paramFile) {
    return URLConnection.getFileNameMap().getContentTypeFor(paramFile.getName());
  }
  
  public static String getMimeTypeFromMediaHttpUrl(String paramString) {
    return TextUtils.isEmpty(paramString) ? null : ((paramString.toLowerCase().endsWith(".jpg") || paramString.toLowerCase().endsWith(".jpeg")) ? "image/jpeg" : (paramString.toLowerCase().endsWith(".png") ? "image/png" : (paramString.toLowerCase().endsWith(".gif") ? "image/gif" : (paramString.toLowerCase().endsWith(".webp") ? "image/webp" : (paramString.toLowerCase().endsWith(".bmp") ? "image/bmp" : (paramString.toLowerCase().endsWith(".mp4") ? "video/mp4" : (paramString.toLowerCase().endsWith(".avi") ? "video/avi" : (paramString.toLowerCase().endsWith(".mp3") ? "audio/mpeg" : (paramString.toLowerCase().endsWith(".amr") ? "audio/amr" : (paramString.toLowerCase().endsWith(".m4a") ? "audio/mpeg" : null))))))))));
  }
  
  public static String getMimeTypeFromMediaUrl(String paramString) {
    String str1 = MimeTypeMap.getFileExtensionFromUrl(paramString);
    String str2 = MimeTypeMap.getSingleton().getMimeTypeFromExtension(str1.toLowerCase());
    str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = getMimeType(new File(paramString)); 
    paramString = str1;
    if (TextUtils.isEmpty(str1))
      paramString = "image/jpeg"; 
    return paramString;
  }
  
  public static Long[] getPathMediaBucketId(Context paramContext, String paramString) {
    Cursor cursor1;
    Long[] arrayOfLong = new Long[2];
    Long long_1 = Long.valueOf(0L);
    arrayOfLong[0] = long_1;
    arrayOfLong[1] = long_1;
    Long long_2 = null;
    Cursor cursor3 = null;
    Cursor cursor2 = cursor3;
    long_1 = long_2;
    try {
      Cursor cursor;
      String[] arrayOfString = new String[1];
      cursor2 = cursor3;
      long_1 = long_2;
      StringBuilder stringBuilder = new StringBuilder();
      cursor2 = cursor3;
      long_1 = long_2;
      this("%");
      cursor2 = cursor3;
      long_1 = long_2;
      arrayOfString[0] = stringBuilder.append(paramString).append("%").toString();
      cursor2 = cursor3;
      long_1 = long_2;
      boolean bool = SdkVersionUtils.isR();
      if (bool) {
        cursor2 = cursor3;
        long_1 = long_2;
        Bundle bundle = createQueryArgsBundle("_data like ?", arrayOfString, 1, 0, "_id DESC");
        cursor2 = cursor3;
        long_1 = long_2;
        cursor = paramContext.getContentResolver().query(MediaStore.Files.getContentUri("external"), null, bundle, null);
      } else {
        cursor2 = cursor3;
        long_1 = long_2;
        cursor = cursor.getContentResolver().query(MediaStore.Files.getContentUri("external"), null, "_data like ?", arrayOfString, "_id DESC limit 1 offset 0");
      } 
      if (cursor != null) {
        cursor2 = cursor;
        cursor1 = cursor;
        if (cursor.getCount() > 0) {
          cursor2 = cursor;
          cursor1 = cursor;
          if (cursor.moveToFirst()) {
            cursor2 = cursor;
            cursor1 = cursor;
            arrayOfLong[0] = Long.valueOf(cursor.getLong(cursor.getColumnIndex("_id")));
            cursor2 = cursor;
            cursor1 = cursor;
            arrayOfLong[1] = Long.valueOf(cursor.getLong(cursor.getColumnIndex("bucket_id")));
          } 
        } 
      } 
      if (cursor != null)
        cursor.close(); 
    } catch (Exception exception) {
      Cursor cursor;
      cursor2 = cursor1;
      exception.printStackTrace();
      if (cursor1 != null) {
        cursor = cursor1;
      } else {
        return arrayOfLong;
      } 
      cursor.close();
    } finally {}
    return arrayOfLong;
  }
  
  public static String getRealPathUri(long paramLong, String paramString) {
    Uri uri;
    if (PictureMimeType.isHasImage(paramString)) {
      uri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
    } else if (PictureMimeType.isHasVideo((String)uri)) {
      uri = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
    } else if (PictureMimeType.isHasAudio((String)uri)) {
      uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
    } else {
      uri = MediaStore.Files.getContentUri("external");
    } 
    return ContentUris.withAppendedId(uri, paramLong).toString();
  }
  
  public static MediaExtraInfo getVideoSize(Context paramContext, String paramString) {
    MediaExtraInfo mediaExtraInfo = new MediaExtraInfo();
    if (PictureMimeType.isHasHttp(paramString))
      return mediaExtraInfo; 
    MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
    try {
      int i;
      int j;
      if (PictureMimeType.isContent(paramString)) {
        mediaMetadataRetriever.setDataSource(paramContext, Uri.parse(paramString));
      } else {
        mediaMetadataRetriever.setDataSource(paramString);
      } 
      String str = mediaMetadataRetriever.extractMetadata(24);
      if (TextUtils.equals("90", str) || TextUtils.equals("270", str)) {
        i = ValueOf.toInt(mediaMetadataRetriever.extractMetadata(18));
        j = ValueOf.toInt(mediaMetadataRetriever.extractMetadata(19));
      } else {
        j = ValueOf.toInt(mediaMetadataRetriever.extractMetadata(18));
        i = ValueOf.toInt(mediaMetadataRetriever.extractMetadata(19));
      } 
      mediaExtraInfo.setWidth(j);
      mediaExtraInfo.setHeight(i);
      mediaExtraInfo.setOrientation(str);
      mediaExtraInfo.setDuration(ValueOf.toLong(mediaMetadataRetriever.extractMetadata(9)));
      try {
        mediaMetadataRetriever.release();
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
      mediaMetadataRetriever.release();
    } finally {}
    return mediaExtraInfo;
  }
  
  public static void getVideoSize(final Context context, final String url, final OnCallbackListener<MediaExtraInfo> call) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<MediaExtraInfo>() {
          final OnCallbackListener val$call;
          
          final Context val$context;
          
          final String val$url;
          
          public MediaExtraInfo doInBackground() {
            return MediaUtils.getVideoSize(context, url);
          }
          
          public void onSuccess(MediaExtraInfo param1MediaExtraInfo) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnCallbackListener onCallbackListener = call;
            if (onCallbackListener != null)
              onCallbackListener.onCall(param1MediaExtraInfo); 
          }
        });
  }
  
  public static MediaExtraInfo getVideoThumbnail(Context paramContext, String paramString) {
    // Byte code:
    //   0: new com/luck/picture/lib/entity/MediaExtraInfo
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #6
    //   9: aconst_null
    //   10: astore_3
    //   11: aconst_null
    //   12: astore #4
    //   14: aconst_null
    //   15: astore_2
    //   16: new android/media/MediaMetadataRetriever
    //   19: astore #5
    //   21: aload #5
    //   23: invokespecial <init> : ()V
    //   26: aload_1
    //   27: invokestatic isContent : (Ljava/lang/String;)Z
    //   30: ifeq -> 46
    //   33: aload #5
    //   35: aload_0
    //   36: aload_1
    //   37: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
    //   40: invokevirtual setDataSource : (Landroid/content/Context;Landroid/net/Uri;)V
    //   43: goto -> 52
    //   46: aload #5
    //   48: aload_1
    //   49: invokevirtual setDataSource : (Ljava/lang/String;)V
    //   52: aload #5
    //   54: invokevirtual getFrameAtTime : ()Landroid/graphics/Bitmap;
    //   57: astore_1
    //   58: aload_1
    //   59: ifnull -> 272
    //   62: aload_1
    //   63: invokevirtual isRecycled : ()Z
    //   66: ifne -> 272
    //   69: new java/io/ByteArrayOutputStream
    //   72: astore_2
    //   73: aload_2
    //   74: invokespecial <init> : ()V
    //   77: aload_1
    //   78: getstatic android/graphics/Bitmap$CompressFormat.JPEG : Landroid/graphics/Bitmap$CompressFormat;
    //   81: bipush #50
    //   83: aload_2
    //   84: invokevirtual compress : (Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    //   87: pop
    //   88: aload_0
    //   89: invokestatic getVideoThumbnailDir : (Landroid/content/Context;)Ljava/lang/String;
    //   92: astore_0
    //   93: new java/io/File
    //   96: astore_3
    //   97: new java/lang/StringBuilder
    //   100: astore #4
    //   102: aload #4
    //   104: invokespecial <init> : ()V
    //   107: aload_3
    //   108: aload_0
    //   109: aload #4
    //   111: ldc_w 'vid_'
    //   114: invokestatic getCreateFileName : (Ljava/lang/String;)Ljava/lang/String;
    //   117: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   120: ldc_w '_thumb.jpg'
    //   123: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   126: invokevirtual toString : ()Ljava/lang/String;
    //   129: invokespecial <init> : (Ljava/lang/String;Ljava/lang/String;)V
    //   132: new java/io/FileOutputStream
    //   135: astore_0
    //   136: aload_0
    //   137: aload_3
    //   138: invokespecial <init> : (Ljava/io/File;)V
    //   141: aload_0
    //   142: aload_2
    //   143: invokevirtual toByteArray : ()[B
    //   146: invokevirtual write : ([B)V
    //   149: aload_0
    //   150: invokevirtual flush : ()V
    //   153: aload #6
    //   155: aload_3
    //   156: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   159: invokevirtual setVideoThumbnail : (Ljava/lang/String;)V
    //   162: aload #6
    //   164: aload_1
    //   165: invokevirtual getWidth : ()I
    //   168: invokevirtual setWidth : (I)V
    //   171: aload #6
    //   173: aload_1
    //   174: invokevirtual getHeight : ()I
    //   177: invokevirtual setHeight : (I)V
    //   180: goto -> 274
    //   183: astore #4
    //   185: aload_2
    //   186: astore_3
    //   187: aload_0
    //   188: astore_2
    //   189: aload_1
    //   190: astore_0
    //   191: aload #4
    //   193: astore_1
    //   194: goto -> 353
    //   197: astore #5
    //   199: aload_0
    //   200: astore #4
    //   202: aload_1
    //   203: astore_0
    //   204: aload_2
    //   205: astore_3
    //   206: aload #5
    //   208: astore_2
    //   209: aload #4
    //   211: astore_1
    //   212: goto -> 316
    //   215: astore #4
    //   217: aload_1
    //   218: astore_0
    //   219: aconst_null
    //   220: astore #5
    //   222: aload_2
    //   223: astore_3
    //   224: aload #4
    //   226: astore_1
    //   227: aload #5
    //   229: astore_2
    //   230: goto -> 353
    //   233: astore #4
    //   235: aload_1
    //   236: astore_0
    //   237: aconst_null
    //   238: astore_1
    //   239: aload_2
    //   240: astore_3
    //   241: aload #4
    //   243: astore_2
    //   244: goto -> 316
    //   247: astore_2
    //   248: aload_1
    //   249: astore_0
    //   250: aconst_null
    //   251: astore #5
    //   253: aload #4
    //   255: astore_3
    //   256: aload_2
    //   257: astore_1
    //   258: aload #5
    //   260: astore_2
    //   261: goto -> 353
    //   264: astore_2
    //   265: aload_1
    //   266: astore_0
    //   267: aconst_null
    //   268: astore_1
    //   269: goto -> 316
    //   272: aconst_null
    //   273: astore_0
    //   274: aload_2
    //   275: invokestatic close : (Ljava/io/Closeable;)V
    //   278: aload_0
    //   279: invokestatic close : (Ljava/io/Closeable;)V
    //   282: aload_1
    //   283: ifnull -> 343
    //   286: aload_1
    //   287: invokevirtual isRecycled : ()Z
    //   290: ifne -> 343
    //   293: aload_1
    //   294: invokevirtual recycle : ()V
    //   297: goto -> 343
    //   300: astore_1
    //   301: aconst_null
    //   302: astore_2
    //   303: aconst_null
    //   304: astore_0
    //   305: aload #4
    //   307: astore_3
    //   308: goto -> 353
    //   311: astore_2
    //   312: aconst_null
    //   313: astore_1
    //   314: aconst_null
    //   315: astore_0
    //   316: aload_2
    //   317: invokevirtual printStackTrace : ()V
    //   320: aload_3
    //   321: invokestatic close : (Ljava/io/Closeable;)V
    //   324: aload_1
    //   325: invokestatic close : (Ljava/io/Closeable;)V
    //   328: aload_0
    //   329: ifnull -> 343
    //   332: aload_0
    //   333: invokevirtual isRecycled : ()Z
    //   336: ifne -> 343
    //   339: aload_0
    //   340: invokevirtual recycle : ()V
    //   343: aload #6
    //   345: areturn
    //   346: astore #4
    //   348: aload_1
    //   349: astore_2
    //   350: aload #4
    //   352: astore_1
    //   353: aload_3
    //   354: invokestatic close : (Ljava/io/Closeable;)V
    //   357: aload_2
    //   358: invokestatic close : (Ljava/io/Closeable;)V
    //   361: aload_0
    //   362: ifnull -> 376
    //   365: aload_0
    //   366: invokevirtual isRecycled : ()Z
    //   369: ifne -> 376
    //   372: aload_0
    //   373: invokevirtual recycle : ()V
    //   376: aload_1
    //   377: athrow
    // Exception table:
    //   from	to	target	type
    //   16	43	311	java/io/IOException
    //   16	43	300	finally
    //   46	52	311	java/io/IOException
    //   46	52	300	finally
    //   52	58	311	java/io/IOException
    //   52	58	300	finally
    //   62	77	264	java/io/IOException
    //   62	77	247	finally
    //   77	141	233	java/io/IOException
    //   77	141	215	finally
    //   141	180	197	java/io/IOException
    //   141	180	183	finally
    //   316	320	346	finally
  }
  
  public static boolean isLongImage(int paramInt1, int paramInt2) {
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (paramInt1 > 0)
      if (paramInt2 <= 0) {
        bool1 = bool2;
      } else {
        bool1 = bool2;
        if (paramInt2 > paramInt1 * 3)
          bool1 = true; 
      }  
    return bool1;
  }
  
  public static void removeMedia(Context paramContext, int paramInt) {
    try {
      paramContext.getApplicationContext().getContentResolver().delete(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, "_id=?", new String[] { Long.toString(paramInt) });
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\MediaUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */