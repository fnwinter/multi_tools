package com.luck.picture.lib.config;

import android.text.TextUtils;

public final class PictureMimeType {
  public static final String AMR = ".amr";
  
  public static final String AMR_Q = "audio/amr";
  
  public static final String AVI = ".avi";
  
  public static final String AVI_Q = "video/avi";
  
  public static final String BMP = ".bmp";
  
  public static final String CAMERA = "Camera";
  
  public static final String DCIM = "DCIM/Camera";
  
  public static final String GIF = ".gif";
  
  public static final String JPEG = ".jpeg";
  
  public static final String JPEG_Q = "image/jpeg";
  
  public static final String JPG = ".jpg";
  
  private static final String MIME_TYPE_3GP = "video/3gp";
  
  public static final String MIME_TYPE_AUDIO = "audio/mpeg";
  
  public static final String MIME_TYPE_AUDIO_AMR = "audio/amr";
  
  private static final String MIME_TYPE_AVI = "video/avi";
  
  private static final String MIME_TYPE_BMP = "image/bmp";
  
  private static final String MIME_TYPE_GIF = "image/gif";
  
  private static final String MIME_TYPE_HEIC = "image/heic";
  
  public static final String MIME_TYPE_IMAGE = "image/jpeg";
  
  public static final String MIME_TYPE_JPEG = "image/jpeg";
  
  private static final String MIME_TYPE_JPG = "image/jpg";
  
  private static final String MIME_TYPE_MP4 = "video/mp4";
  
  private static final String MIME_TYPE_MPEG = "video/mpeg";
  
  private static final String MIME_TYPE_PNG = "image/png";
  
  public static final String MIME_TYPE_PREFIX_AUDIO = "audio";
  
  public static final String MIME_TYPE_PREFIX_IMAGE = "image";
  
  public static final String MIME_TYPE_PREFIX_VIDEO = "video";
  
  public static final String MIME_TYPE_VIDEO = "video/mp4";
  
  private static final String MIME_TYPE_WAP_BMP = "image/vnd.wap.wbmp";
  
  private static final String MIME_TYPE_WEBP = "image/webp";
  
  private static final String MIME_TYPE_XMS_BMP = "image/x-ms-bmp";
  
  public static final String MP3 = ".mp3";
  
  public static final String MP3_Q = "audio/mpeg";
  
  public static final String MP4 = ".mp4";
  
  public static final String MP4_Q = "video/mp4";
  
  public static final String PNG = ".png";
  
  public static final String PNG_Q = "image/png";
  
  public static final String WAV = ".wav";
  
  public static final String WAV_Q = "audio/x-wav";
  
  public static final String WEBP = ".webp";
  
  public static String getLastSourceSuffix(String paramString) {
    try {
      return paramString.substring(paramString.lastIndexOf("/")).replace("/", ".");
    } catch (Exception exception) {
      exception.printStackTrace();
      return ".jpg";
    } 
  }
  
  public static int getMimeType(String paramString) {
    return TextUtils.isEmpty(paramString) ? 1 : (paramString.startsWith("video") ? 2 : (paramString.startsWith("audio") ? 3 : 1));
  }
  
  public static String getUrlToFileName(String paramString) {
    String str1;
    String str2 = "";
    try {
      int i = paramString.lastIndexOf("/");
      str1 = str2;
      if (i != -1)
        str1 = paramString.substring(i + 1); 
    } catch (Exception exception) {
      exception.printStackTrace();
      str1 = str2;
    } 
    return str1;
  }
  
  public static boolean isContent(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : paramString.startsWith("content://");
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
  
  public static boolean isHasBmp(String paramString) {
    boolean bool1 = TextUtils.isEmpty(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramString.startsWith(ofBMP()) || paramString.startsWith(ofXmsBMP()) || paramString.startsWith(ofWapBMP()))
      bool = true; 
    return bool;
  }
  
  public static boolean isHasGif(String paramString) {
    boolean bool;
    if (paramString != null && (paramString.equals("image/gif") || paramString.equals("image/GIF"))) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isHasHeic(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : paramString.startsWith(ofHeic());
  }
  
  public static boolean isHasHttp(String paramString) {
    boolean bool1 = TextUtils.isEmpty(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramString.startsWith("http") || paramString.startsWith("https"))
      bool = true; 
    return bool;
  }
  
  public static boolean isHasImage(String paramString) {
    boolean bool;
    if (paramString != null && paramString.startsWith("image")) {
      bool = true;
    } else {
      bool = false;
    } 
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
  
  public static boolean isHasWebp(String paramString) {
    boolean bool;
    if (paramString != null && paramString.equalsIgnoreCase("image/webp")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isJPEG(String paramString) {
    boolean bool1 = TextUtils.isEmpty(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramString.startsWith("image/jpeg") || paramString.startsWith("image/jpg"))
      bool = true; 
    return bool;
  }
  
  public static boolean isJPG(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : paramString.startsWith("image/jpg");
  }
  
  public static boolean isMimeTypeSame(String paramString1, String paramString2) {
    boolean bool1 = TextUtils.isEmpty(paramString1);
    boolean bool = true;
    if (bool1)
      return true; 
    if (getMimeType(paramString1) != getMimeType(paramString2))
      bool = false; 
    return bool;
  }
  
  public static boolean isUrlHasAudio(String paramString) {
    return (paramString.toLowerCase().endsWith(".amr") || paramString.toLowerCase().endsWith(".mp3"));
  }
  
  public static boolean isUrlHasGif(String paramString) {
    return paramString.toLowerCase().endsWith(".gif");
  }
  
  public static boolean isUrlHasImage(String paramString) {
    return (paramString.toLowerCase().endsWith(".jpg") || paramString.toLowerCase().endsWith(".jpeg") || paramString.toLowerCase().endsWith(".png") || paramString.toLowerCase().endsWith(".heic"));
  }
  
  public static boolean isUrlHasVideo(String paramString) {
    return paramString.toLowerCase().endsWith(".mp4");
  }
  
  public static boolean isUrlHasWebp(String paramString) {
    return paramString.toLowerCase().endsWith(".webp");
  }
  
  public static String of3GP() {
    return "video/3gp";
  }
  
  public static String ofAVI() {
    return "video/avi";
  }
  
  public static String ofBMP() {
    return "image/bmp";
  }
  
  public static String ofGIF() {
    return "image/gif";
  }
  
  public static String ofHeic() {
    return "image/heic";
  }
  
  public static String ofJPEG() {
    return "image/jpeg";
  }
  
  public static String ofMP4() {
    return "video/mp4";
  }
  
  public static String ofMPEG() {
    return "video/mpeg";
  }
  
  public static String ofPNG() {
    return "image/png";
  }
  
  public static String ofWEBP() {
    return "image/webp";
  }
  
  public static String ofWapBMP() {
    return "image/vnd.wap.wbmp";
  }
  
  public static String ofXmsBMP() {
    return "image/x-ms-bmp";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\config\PictureMimeType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */