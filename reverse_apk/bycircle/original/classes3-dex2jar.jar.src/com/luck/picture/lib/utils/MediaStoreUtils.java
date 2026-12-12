package com.luck.picture.lib.utils;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.TextUtils;
import com.luck.picture.lib.config.SelectorConfig;
import java.io.File;

public class MediaStoreUtils {
  public static ContentValues buildImageContentValues(String paramString1, String paramString2) {
    // Byte code:
    //   0: invokestatic currentTimeMillis : ()J
    //   3: invokestatic valueOf : (J)Ljava/lang/Long;
    //   6: invokestatic toString : (Ljava/lang/Object;)Ljava/lang/String;
    //   9: astore_3
    //   10: new android/content/ContentValues
    //   13: dup
    //   14: iconst_3
    //   15: invokespecial <init> : (I)V
    //   18: astore_2
    //   19: aload_0
    //   20: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   23: ifeq -> 40
    //   26: aload_2
    //   27: ldc '_display_name'
    //   29: ldc 'IMG_'
    //   31: invokestatic getCreateFileName : (Ljava/lang/String;)Ljava/lang/String;
    //   34: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   37: goto -> 86
    //   40: aload_0
    //   41: ldc '.'
    //   43: invokevirtual lastIndexOf : (Ljava/lang/String;)I
    //   46: iconst_m1
    //   47: if_icmpne -> 64
    //   50: aload_2
    //   51: ldc '_display_name'
    //   53: ldc 'IMG_'
    //   55: invokestatic getCreateFileName : (Ljava/lang/String;)Ljava/lang/String;
    //   58: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   61: goto -> 86
    //   64: aload_2
    //   65: ldc '_display_name'
    //   67: aload_0
    //   68: aload_0
    //   69: aload_0
    //   70: ldc '.'
    //   72: invokevirtual lastIndexOf : (Ljava/lang/String;)I
    //   75: invokevirtual substring : (I)Ljava/lang/String;
    //   78: ldc ''
    //   80: invokevirtual replaceAll : (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    //   83: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   86: aload_1
    //   87: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   90: ifne -> 104
    //   93: aload_1
    //   94: astore_0
    //   95: aload_1
    //   96: ldc 'video'
    //   98: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   101: ifeq -> 107
    //   104: ldc 'image/jpeg'
    //   106: astore_0
    //   107: aload_2
    //   108: ldc 'mime_type'
    //   110: aload_0
    //   111: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   114: invokestatic isQ : ()Z
    //   117: ifeq -> 135
    //   120: aload_2
    //   121: ldc 'datetaken'
    //   123: aload_3
    //   124: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   127: aload_2
    //   128: ldc 'relative_path'
    //   130: ldc 'DCIM/Camera'
    //   132: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   135: aload_2
    //   136: areturn
  }
  
  public static ContentValues buildVideoContentValues(String paramString1, String paramString2) {
    // Byte code:
    //   0: invokestatic currentTimeMillis : ()J
    //   3: invokestatic valueOf : (J)Ljava/lang/Long;
    //   6: invokestatic toString : (Ljava/lang/Object;)Ljava/lang/String;
    //   9: astore_2
    //   10: new android/content/ContentValues
    //   13: dup
    //   14: iconst_3
    //   15: invokespecial <init> : (I)V
    //   18: astore_3
    //   19: aload_0
    //   20: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   23: ifeq -> 40
    //   26: aload_3
    //   27: ldc '_display_name'
    //   29: ldc 'VID_'
    //   31: invokestatic getCreateFileName : (Ljava/lang/String;)Ljava/lang/String;
    //   34: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   37: goto -> 86
    //   40: aload_0
    //   41: ldc '.'
    //   43: invokevirtual lastIndexOf : (Ljava/lang/String;)I
    //   46: iconst_m1
    //   47: if_icmpne -> 64
    //   50: aload_3
    //   51: ldc '_display_name'
    //   53: ldc 'VID_'
    //   55: invokestatic getCreateFileName : (Ljava/lang/String;)Ljava/lang/String;
    //   58: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   61: goto -> 86
    //   64: aload_3
    //   65: ldc '_display_name'
    //   67: aload_0
    //   68: aload_0
    //   69: aload_0
    //   70: ldc '.'
    //   72: invokevirtual lastIndexOf : (Ljava/lang/String;)I
    //   75: invokevirtual substring : (I)Ljava/lang/String;
    //   78: ldc ''
    //   80: invokevirtual replaceAll : (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    //   83: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   86: aload_1
    //   87: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   90: ifne -> 104
    //   93: aload_1
    //   94: astore_0
    //   95: aload_1
    //   96: ldc 'image'
    //   98: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   101: ifeq -> 107
    //   104: ldc 'video/mp4'
    //   106: astore_0
    //   107: aload_3
    //   108: ldc 'mime_type'
    //   110: aload_0
    //   111: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   114: invokestatic isQ : ()Z
    //   117: ifeq -> 136
    //   120: aload_3
    //   121: ldc 'datetaken'
    //   123: aload_2
    //   124: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   127: aload_3
    //   128: ldc 'relative_path'
    //   130: getstatic android/os/Environment.DIRECTORY_MOVIES : Ljava/lang/String;
    //   133: invokevirtual put : (Ljava/lang/String;Ljava/lang/String;)V
    //   136: aload_3
    //   137: areturn
  }
  
  public static Uri createCameraOutImageUri(Context paramContext, SelectorConfig paramSelectorConfig) {
    Uri uri1;
    String str1;
    Uri uri2;
    boolean bool = TextUtils.isEmpty(paramSelectorConfig.outPutCameraImageFileName);
    String str2 = "";
    if (bool) {
      str1 = "";
    } else if (paramSelectorConfig.isOnlyCamera) {
      str1 = paramSelectorConfig.outPutCameraImageFileName;
    } else {
      str1 = System.currentTimeMillis() + "_" + paramSelectorConfig.outPutCameraImageFileName;
    } 
    if (SdkVersionUtils.isQ() && TextUtils.isEmpty(paramSelectorConfig.outPutCameraDir)) {
      uri2 = createImageUri(paramContext, str1, paramSelectorConfig.cameraImageFormatForQ);
      String str = str2;
      if (uri2 != null)
        str = uri2.toString(); 
      paramSelectorConfig.cameraPath = str;
      uri1 = uri2;
    } else {
      File file = PictureFileUtils.createCameraFile((Context)uri1, 1, (String)uri2, paramSelectorConfig.cameraImageFormat, paramSelectorConfig.outPutCameraDir);
      paramSelectorConfig.cameraPath = file.getAbsolutePath();
      uri1 = PictureFileUtils.parUri((Context)uri1, file);
    } 
    return uri1;
  }
  
  public static Uri createCameraOutVideoUri(Context paramContext, SelectorConfig paramSelectorConfig) {
    Uri uri1;
    String str1;
    Uri uri2;
    boolean bool = TextUtils.isEmpty(paramSelectorConfig.outPutCameraVideoFileName);
    String str2 = "";
    if (bool) {
      str1 = "";
    } else if (paramSelectorConfig.isOnlyCamera) {
      str1 = paramSelectorConfig.outPutCameraVideoFileName;
    } else {
      str1 = System.currentTimeMillis() + "_" + paramSelectorConfig.outPutCameraVideoFileName;
    } 
    if (SdkVersionUtils.isQ() && TextUtils.isEmpty(paramSelectorConfig.outPutCameraDir)) {
      uri2 = createVideoUri(paramContext, str1, paramSelectorConfig.cameraVideoFormatForQ);
      String str = str2;
      if (uri2 != null)
        str = uri2.toString(); 
      paramSelectorConfig.cameraPath = str;
      uri1 = uri2;
    } else {
      File file = PictureFileUtils.createCameraFile((Context)uri1, 2, (String)uri2, paramSelectorConfig.cameraVideoFormat, paramSelectorConfig.outPutCameraDir);
      paramSelectorConfig.cameraPath = file.getAbsolutePath();
      uri1 = PictureFileUtils.parUri((Context)uri1, file);
    } 
    return uri1;
  }
  
  public static Uri createImageUri(Context paramContext, String paramString1, String paramString2) {
    Context context = paramContext.getApplicationContext();
    Uri[] arrayOfUri = new Uri[1];
    arrayOfUri[0] = null;
    String str = Environment.getExternalStorageState();
    ContentValues contentValues = buildImageContentValues(paramString1, paramString2);
    if (str.equals("mounted")) {
      arrayOfUri[0] = context.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
    } else {
      arrayOfUri[0] = context.getContentResolver().insert(MediaStore.Images.Media.INTERNAL_CONTENT_URI, contentValues);
    } 
    return arrayOfUri[0];
  }
  
  public static Uri createVideoUri(Context paramContext, String paramString1, String paramString2) {
    Context context = paramContext.getApplicationContext();
    Uri[] arrayOfUri = new Uri[1];
    arrayOfUri[0] = null;
    String str = Environment.getExternalStorageState();
    ContentValues contentValues = buildVideoContentValues(paramString1, paramString2);
    if (str.equals("mounted")) {
      arrayOfUri[0] = context.getContentResolver().insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, contentValues);
    } else {
      arrayOfUri[0] = context.getContentResolver().insert(MediaStore.Video.Media.INTERNAL_CONTENT_URI, contentValues);
    } 
    return arrayOfUri[0];
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\MediaStoreUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */