package com.luck.picture.lib.service;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import androidx.core.app.NotificationCompat;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.utils.SdkVersionUtils;

public class ForegroundService extends Service {
  private static final String CHANNEL_ID = "com.luck.picture.lib." + ForegroundService.class.getName();
  
  private static final String CHANNEL_NAME = "com.luck.picture.lib";
  
  private static final int NOTIFICATION_ID = 1;
  
  private static boolean isForegroundServiceIng = false;
  
  private Notification createForegroundNotification() {
    int i;
    if (SdkVersionUtils.isMaxN()) {
      i = 4;
    } else {
      i = 0;
    } 
    if (SdkVersionUtils.isO()) {
      NotificationChannel notificationChannel = new NotificationChannel(CHANNEL_ID, "com.luck.picture.lib", i);
      notificationChannel.setLightColor(-16776961);
      notificationChannel.canBypassDnd();
      notificationChannel.setBypassDnd(true);
      notificationChannel.setLockscreenVisibility(0);
      ((NotificationManager)getSystemService("notification")).createNotificationChannel(notificationChannel);
    } 
    if ((SelectorProviders.getInstance().getSelectorConfig()).chooseMode == SelectMimeType.ofAudio()) {
      i = R.string.ps_use_sound;
    } else {
      i = R.string.ps_use_camera;
    } 
    String str = getString(i);
    return (new NotificationCompat.Builder((Context)this, CHANNEL_ID)).setSmallIcon(R.drawable.ps_ic_trans_1px).setContentTitle(getAppName()).setContentText(str).setOngoing(true).build();
  }
  
  private String getAppName() {
    try {
      return (getPackageManager().getPackageInfo(getPackageName(), 0)).applicationInfo.loadLabel(getPackageManager()).toString();
    } catch (Exception exception) {
      exception.printStackTrace();
      return "";
    } 
  }
  
  public static void startForegroundService(Context paramContext, boolean paramBoolean) {
    try {
      if (!isForegroundServiceIng && paramBoolean) {
        Intent intent = new Intent();
        this(paramContext, ForegroundService.class);
        if (SdkVersionUtils.isO()) {
          paramContext.startForegroundService(intent);
        } else {
          paramContext.startService(intent);
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static void stopService(Context paramContext) {
    try {
      if (isForegroundServiceIng) {
        Intent intent = new Intent();
        this(paramContext, ForegroundService.class);
        paramContext.stopService(intent);
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public IBinder onBind(Intent paramIntent) {
    return null;
  }
  
  public void onCreate() {
    super.onCreate();
    startForeground(1, createForegroundNotification());
  }
  
  public void onDestroy() {
    isForegroundServiceIng = false;
    stopForeground(true);
    super.onDestroy();
  }
  
  public int onStartCommand(Intent paramIntent, int paramInt1, int paramInt2) {
    isForegroundServiceIng = true;
    return super.onStartCommand(paramIntent, paramInt1, paramInt2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\service\ForegroundService.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */