package com.blankj.utilcode.util;

import android.os.Vibrator;

public final class VibrateUtils {
  private static Vibrator vibrator;
  
  private VibrateUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void cancel() {
    Vibrator vibrator = getVibrator();
    if (vibrator == null)
      return; 
    vibrator.cancel();
  }
  
  private static Vibrator getVibrator() {
    if (vibrator == null)
      vibrator = (Vibrator)Utils.getApp().getSystemService("vibrator"); 
    return vibrator;
  }
  
  public static void vibrate(long paramLong) {
    Vibrator vibrator = getVibrator();
    if (vibrator == null)
      return; 
    vibrator.vibrate(paramLong);
  }
  
  public static void vibrate(long[] paramArrayOflong, int paramInt) {
    Vibrator vibrator = getVibrator();
    if (vibrator == null)
      return; 
    vibrator.vibrate(paramArrayOflong, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\VibrateUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */