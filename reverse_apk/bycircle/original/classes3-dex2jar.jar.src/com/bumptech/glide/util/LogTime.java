package com.bumptech.glide.util;

import android.os.SystemClock;

public final class LogTime {
  private static final double MILLIS_MULTIPLIER = 1.0D / Math.pow(10.0D, 6.0D);
  
  public static double getElapsedMillis(long paramLong) {
    return (getLogTime() - paramLong) * MILLIS_MULTIPLIER;
  }
  
  public static long getLogTime() {
    return SystemClock.elapsedRealtimeNanos();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glid\\util\LogTime.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */