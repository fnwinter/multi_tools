package com.king.camera.scan.manager;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.MediaPlayer;
import android.os.Vibrator;
import com.king.camera.scan.R;
import com.king.logx.LogX;
import java.io.Closeable;

public final class BeepManager implements MediaPlayer.OnErrorListener, Closeable {
  private static final long VIBRATE_DURATION = 100L;
  
  private final Context context;
  
  private MediaPlayer mediaPlayer;
  
  private boolean playBeep;
  
  private boolean vibrate;
  
  private Vibrator vibrator;
  
  public BeepManager(Context paramContext) {
    this.context = paramContext;
    this.mediaPlayer = null;
    updatePrefs();
  }
  
  private MediaPlayer buildMediaPlayer(Context paramContext) {
    MediaPlayer mediaPlayer = new MediaPlayer();
    try {
      AssetFileDescriptor assetFileDescriptor = paramContext.getResources().openRawResourceFd(R.raw.camera_scan_beep);
      mediaPlayer.setDataSource(assetFileDescriptor.getFileDescriptor(), assetFileDescriptor.getStartOffset(), assetFileDescriptor.getLength());
      mediaPlayer.setOnErrorListener(this);
      mediaPlayer.setLooping(false);
      mediaPlayer.prepare();
      return mediaPlayer;
    } catch (Exception exception) {
      LogX.w(exception);
      mediaPlayer.release();
      return null;
    } 
  }
  
  private void updatePrefs() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield mediaPlayer : Landroid/media/MediaPlayer;
    //   6: ifnonnull -> 21
    //   9: aload_0
    //   10: aload_0
    //   11: aload_0
    //   12: getfield context : Landroid/content/Context;
    //   15: invokespecial buildMediaPlayer : (Landroid/content/Context;)Landroid/media/MediaPlayer;
    //   18: putfield mediaPlayer : Landroid/media/MediaPlayer;
    //   21: aload_0
    //   22: getfield vibrator : Landroid/os/Vibrator;
    //   25: ifnonnull -> 74
    //   28: getstatic android/os/Build$VERSION.SDK_INT : I
    //   31: bipush #31
    //   33: if_icmplt -> 58
    //   36: aload_0
    //   37: aload_0
    //   38: getfield context : Landroid/content/Context;
    //   41: ldc 'vibrator_manager'
    //   43: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   46: checkcast android/os/VibratorManager
    //   49: invokevirtual getDefaultVibrator : ()Landroid/os/Vibrator;
    //   52: putfield vibrator : Landroid/os/Vibrator;
    //   55: goto -> 74
    //   58: aload_0
    //   59: aload_0
    //   60: getfield context : Landroid/content/Context;
    //   63: ldc 'vibrator'
    //   65: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   68: checkcast android/os/Vibrator
    //   71: putfield vibrator : Landroid/os/Vibrator;
    //   74: aload_0
    //   75: monitorexit
    //   76: return
    //   77: astore_1
    //   78: aload_0
    //   79: monitorexit
    //   80: aload_1
    //   81: athrow
    // Exception table:
    //   from	to	target	type
    //   2	21	77	finally
    //   21	55	77	finally
    //   58	74	77	finally
    //   78	80	77	finally
  }
  
  public void close() {
    /* monitor enter ThisExpression{ObjectType{com/king/camera/scan/manager/BeepManager}} */
    try {
      MediaPlayer mediaPlayer = this.mediaPlayer;
      if (mediaPlayer != null) {
        mediaPlayer.release();
        this.mediaPlayer = null;
      } 
    } catch (Exception exception) {
      LogX.w(exception);
    } finally {
      Exception exception;
    } 
    /* monitor exit ThisExpression{ObjectType{com/king/camera/scan/manager/BeepManager}} */
  }
  
  public boolean onError(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual close : ()V
    //   6: aload_0
    //   7: invokespecial updatePrefs : ()V
    //   10: aload_0
    //   11: monitorexit
    //   12: iconst_1
    //   13: ireturn
    //   14: astore_1
    //   15: aload_0
    //   16: monitorexit
    //   17: aload_1
    //   18: athrow
    // Exception table:
    //   from	to	target	type
    //   2	10	14	finally
    //   15	17	14	finally
  }
  
  public void playBeepSoundAndVibrate() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield playBeep : Z
    //   6: ifeq -> 22
    //   9: aload_0
    //   10: getfield mediaPlayer : Landroid/media/MediaPlayer;
    //   13: astore_1
    //   14: aload_1
    //   15: ifnull -> 22
    //   18: aload_1
    //   19: invokevirtual start : ()V
    //   22: aload_0
    //   23: getfield vibrate : Z
    //   26: ifeq -> 59
    //   29: aload_0
    //   30: getfield vibrator : Landroid/os/Vibrator;
    //   33: astore_1
    //   34: aload_1
    //   35: ifnull -> 59
    //   38: aload_1
    //   39: invokevirtual hasVibrator : ()Z
    //   42: ifeq -> 59
    //   45: aload_0
    //   46: getfield vibrator : Landroid/os/Vibrator;
    //   49: ldc2_w 100
    //   52: iconst_m1
    //   53: invokestatic createOneShot : (JI)Landroid/os/VibrationEffect;
    //   56: invokevirtual vibrate : (Landroid/os/VibrationEffect;)V
    //   59: aload_0
    //   60: monitorexit
    //   61: return
    //   62: astore_1
    //   63: aload_0
    //   64: monitorexit
    //   65: aload_1
    //   66: athrow
    // Exception table:
    //   from	to	target	type
    //   2	14	62	finally
    //   18	22	62	finally
    //   22	34	62	finally
    //   38	59	62	finally
    //   63	65	62	finally
  }
  
  public void setPlayBeep(boolean paramBoolean) {
    this.playBeep = paramBoolean;
  }
  
  public void setVibrate(boolean paramBoolean) {
    this.vibrate = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\manager\BeepManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */