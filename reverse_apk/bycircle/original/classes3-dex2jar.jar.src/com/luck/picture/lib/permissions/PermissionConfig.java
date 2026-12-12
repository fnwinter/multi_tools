package com.luck.picture.lib.permissions;

import android.content.Context;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.utils.SdkVersionUtils;

public class PermissionConfig {
  public static final String[] CAMERA;
  
  public static String[] CURRENT_REQUEST_PERMISSION = new String[0];
  
  public static final String READ_EXTERNAL_STORAGE = "android.permission.READ_EXTERNAL_STORAGE";
  
  public static final String READ_MEDIA_AUDIO = "android.permission.READ_MEDIA_AUDIO";
  
  public static final String READ_MEDIA_IMAGES = "android.permission.READ_MEDIA_IMAGES";
  
  public static final String READ_MEDIA_VIDEO = "android.permission.READ_MEDIA_VIDEO";
  
  public static final String READ_MEDIA_VISUAL_USER_SELECTED = "android.permission.READ_MEDIA_VISUAL_USER_SELECTED";
  
  public static final String WRITE_EXTERNAL_STORAGE = "android.permission.WRITE_EXTERNAL_STORAGE";
  
  static {
    CAMERA = new String[] { "android.permission.CAMERA" };
  }
  
  public static String[] getReadPermissionArray(Context paramContext, int paramInt) {
    String[] arrayOfString;
    if (SdkVersionUtils.isUPSIDE_DOWN_CAKE()) {
      int i = (paramContext.getApplicationInfo()).targetSdkVersion;
      if (paramInt == SelectMimeType.ofImage())
        return (i >= 34) ? new String[] { "android.permission.READ_MEDIA_VISUAL_USER_SELECTED", "android.permission.READ_MEDIA_IMAGES" } : ((i == 33) ? new String[] { "android.permission.READ_MEDIA_IMAGES" } : new String[] { "android.permission.READ_EXTERNAL_STORAGE" }); 
      if (paramInt == SelectMimeType.ofVideo())
        return (i >= 34) ? new String[] { "android.permission.READ_MEDIA_VISUAL_USER_SELECTED", "android.permission.READ_MEDIA_VIDEO" } : ((i == 33) ? new String[] { "android.permission.READ_MEDIA_VIDEO" } : new String[] { "android.permission.READ_EXTERNAL_STORAGE" }); 
      if (paramInt == SelectMimeType.ofAudio()) {
        if (i >= 33) {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_MEDIA_AUDIO";
        } else {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_EXTERNAL_STORAGE";
        } 
        return arrayOfString;
      } 
      return (i >= 34) ? new String[] { "android.permission.READ_MEDIA_VISUAL_USER_SELECTED", "android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO" } : ((i == 33) ? new String[] { "android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO" } : new String[] { "android.permission.READ_EXTERNAL_STORAGE" });
    } 
    if (SdkVersionUtils.isTIRAMISU()) {
      int i = (arrayOfString.getApplicationInfo()).targetSdkVersion;
      if (paramInt == SelectMimeType.ofImage()) {
        if (i >= 33) {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_MEDIA_IMAGES";
        } else {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_EXTERNAL_STORAGE";
        } 
        return arrayOfString;
      } 
      if (paramInt == SelectMimeType.ofVideo()) {
        if (i >= 33) {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_MEDIA_VIDEO";
        } else {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_EXTERNAL_STORAGE";
        } 
        return arrayOfString;
      } 
      if (paramInt == SelectMimeType.ofAudio()) {
        if (i >= 33) {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_MEDIA_AUDIO";
        } else {
          arrayOfString = new String[1];
          arrayOfString[0] = "android.permission.READ_EXTERNAL_STORAGE";
        } 
        return arrayOfString;
      } 
      if (i >= 33) {
        arrayOfString = new String[2];
        arrayOfString[0] = "android.permission.READ_MEDIA_IMAGES";
        arrayOfString[1] = "android.permission.READ_MEDIA_VIDEO";
      } else {
        arrayOfString = new String[1];
        arrayOfString[0] = "android.permission.READ_EXTERNAL_STORAGE";
      } 
      return arrayOfString;
    } 
    return new String[] { "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE" };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\permissions\PermissionConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */