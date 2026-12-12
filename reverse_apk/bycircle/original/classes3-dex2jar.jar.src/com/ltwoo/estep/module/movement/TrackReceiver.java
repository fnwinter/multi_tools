package com.ltwoo.estep.module.movement;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.PowerManager;
import android.util.Log;

public class TrackReceiver extends BroadcastReceiver {
  private PowerManager.WakeLock wakeLock;
  
  public TrackReceiver(PowerManager.WakeLock paramWakeLock) {
    this.wakeLock = paramWakeLock;
  }
  
  public void onReceive(Context paramContext, Intent paramIntent) {
    PowerManager.WakeLock wakeLock;
    String str = paramIntent.getAction();
    if ("android.intent.action.SCREEN_OFF".equals(str)) {
      wakeLock = this.wakeLock;
      if (wakeLock != null && !wakeLock.isHeld())
        this.wakeLock.acquire(); 
    } else {
      if ("android.intent.action.SCREEN_ON".equals(wakeLock) || "android.intent.action.USER_PRESENT".equals(wakeLock)) {
        wakeLock = this.wakeLock;
        if (wakeLock != null && wakeLock.isHeld())
          this.wakeLock.release(); 
        return;
      } 
      if ("com.baidu.trace.action.GPS_STATUS".equals(wakeLock))
        Log.e("TrackReceiver", String.format("GPS status, statusCode:%d, statusMessage:%s", new Object[] { Integer.valueOf(paramIntent.getIntExtra("statusCode", 0)), paramIntent.getStringExtra("statusMessage") })); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\movement\TrackReceiver.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */