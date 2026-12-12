package com.blankj.utilcode.util;

import android.media.AudioManager;
import android.os.Build;

public class VolumeUtils {
  public static int getMaxVolume(int paramInt) {
    return ((AudioManager)Utils.getApp().getSystemService("audio")).getStreamMaxVolume(paramInt);
  }
  
  public static int getMinVolume(int paramInt) {
    AudioManager audioManager = (AudioManager)Utils.getApp().getSystemService("audio");
    return (Build.VERSION.SDK_INT >= 28) ? audioManager.getStreamMinVolume(paramInt) : 0;
  }
  
  public static int getVolume(int paramInt) {
    return ((AudioManager)Utils.getApp().getSystemService("audio")).getStreamVolume(paramInt);
  }
  
  public static void setVolume(int paramInt1, int paramInt2, int paramInt3) {
    AudioManager audioManager = (AudioManager)Utils.getApp().getSystemService("audio");
    try {
      audioManager.setStreamVolume(paramInt1, paramInt2, paramInt3);
    } catch (SecurityException securityException) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\VolumeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */