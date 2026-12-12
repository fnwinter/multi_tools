package com.blankj.utilcode.util;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.media.AudioAttributes;
import android.net.Uri;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class NotificationUtils {
  public static final int IMPORTANCE_DEFAULT = 3;
  
  public static final int IMPORTANCE_HIGH = 4;
  
  public static final int IMPORTANCE_LOW = 2;
  
  public static final int IMPORTANCE_MIN = 1;
  
  public static final int IMPORTANCE_NONE = 0;
  
  public static final int IMPORTANCE_UNSPECIFIED = -1000;
  
  public static boolean areNotificationsEnabled() {
    return NotificationManagerCompat.from((Context)Utils.getApp()).areNotificationsEnabled();
  }
  
  public static void cancel(int paramInt) {
    NotificationManagerCompat.from((Context)Utils.getApp()).cancel(paramInt);
  }
  
  public static void cancel(String paramString, int paramInt) {
    NotificationManagerCompat.from((Context)Utils.getApp()).cancel(paramString, paramInt);
  }
  
  public static void cancelAll() {
    NotificationManagerCompat.from((Context)Utils.getApp()).cancelAll();
  }
  
  public static Notification getNotification(ChannelConfig paramChannelConfig, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    ((NotificationManager)Utils.getApp().getSystemService("notification")).createNotificationChannel(paramChannelConfig.getNotificationChannel());
    NotificationCompat.Builder builder = new NotificationCompat.Builder((Context)Utils.getApp());
    builder.setChannelId(paramChannelConfig.mNotificationChannel.getId());
    if (paramConsumer != null)
      paramConsumer.accept(builder); 
    return builder.build();
  }
  
  private static void invokePanels(String paramString) {
    try {
      Object object = Utils.getApp().getSystemService("statusbar");
      Class.forName("android.app.StatusBarManager").getMethod(paramString, new Class[0]).invoke(object, new Object[0]);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static void notify(int paramInt, ChannelConfig paramChannelConfig, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    notify(null, paramInt, paramChannelConfig, paramConsumer);
  }
  
  public static void notify(int paramInt, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    notify(null, paramInt, ChannelConfig.DEFAULT_CHANNEL_CONFIG, paramConsumer);
  }
  
  public static void notify(String paramString, int paramInt, ChannelConfig paramChannelConfig, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    NotificationManagerCompat.from((Context)Utils.getApp()).notify(paramString, paramInt, getNotification(paramChannelConfig, paramConsumer));
  }
  
  public static void notify(String paramString, int paramInt, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    notify(paramString, paramInt, ChannelConfig.DEFAULT_CHANNEL_CONFIG, paramConsumer);
  }
  
  public static void setNotificationBarVisibility(boolean paramBoolean) {
    String str;
    if (paramBoolean) {
      str = "expandNotificationsPanel";
    } else {
      str = "collapsePanels";
    } 
    invokePanels(str);
  }
  
  public static class ChannelConfig {
    public static final ChannelConfig DEFAULT_CHANNEL_CONFIG = new ChannelConfig(Utils.getApp().getPackageName(), Utils.getApp().getPackageName(), 3);
    
    private NotificationChannel mNotificationChannel;
    
    public ChannelConfig(String param1String, CharSequence param1CharSequence, int param1Int) {
      this.mNotificationChannel = new NotificationChannel(param1String, param1CharSequence, param1Int);
    }
    
    public NotificationChannel getNotificationChannel() {
      return this.mNotificationChannel;
    }
    
    public ChannelConfig setBypassDnd(boolean param1Boolean) {
      this.mNotificationChannel.setBypassDnd(param1Boolean);
      return this;
    }
    
    public ChannelConfig setDescription(String param1String) {
      this.mNotificationChannel.setDescription(param1String);
      return this;
    }
    
    public ChannelConfig setGroup(String param1String) {
      this.mNotificationChannel.setGroup(param1String);
      return this;
    }
    
    public ChannelConfig setImportance(int param1Int) {
      this.mNotificationChannel.setImportance(param1Int);
      return this;
    }
    
    public ChannelConfig setLightColor(int param1Int) {
      this.mNotificationChannel.setLightColor(param1Int);
      return this;
    }
    
    public ChannelConfig setLockscreenVisibility(int param1Int) {
      this.mNotificationChannel.setLockscreenVisibility(param1Int);
      return this;
    }
    
    public ChannelConfig setName(CharSequence param1CharSequence) {
      this.mNotificationChannel.setName(param1CharSequence);
      return this;
    }
    
    public ChannelConfig setShowBadge(boolean param1Boolean) {
      this.mNotificationChannel.setShowBadge(param1Boolean);
      return this;
    }
    
    public ChannelConfig setSound(Uri param1Uri, AudioAttributes param1AudioAttributes) {
      this.mNotificationChannel.setSound(param1Uri, param1AudioAttributes);
      return this;
    }
    
    public ChannelConfig setVibrationPattern(long[] param1ArrayOflong) {
      this.mNotificationChannel.setVibrationPattern(param1ArrayOflong);
      return this;
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Importance {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\NotificationUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */