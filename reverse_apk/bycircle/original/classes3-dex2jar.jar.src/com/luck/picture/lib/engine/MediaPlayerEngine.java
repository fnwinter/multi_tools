package com.luck.picture.lib.engine;

import android.content.Context;
import android.media.MediaPlayer;
import android.view.View;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnPlayerListener;
import com.luck.picture.lib.widget.MediaPlayerView;
import java.util.concurrent.CopyOnWriteArrayList;

public class MediaPlayerEngine implements VideoPlayerEngine<MediaPlayerView> {
  private final CopyOnWriteArrayList<OnPlayerListener> listeners = new CopyOnWriteArrayList<>();
  
  public void addPlayListener(OnPlayerListener paramOnPlayerListener) {
    if (!this.listeners.contains(paramOnPlayerListener))
      this.listeners.add(paramOnPlayerListener); 
  }
  
  public void destroy(MediaPlayerView paramMediaPlayerView) {
    paramMediaPlayerView.release();
  }
  
  public boolean isPlaying(MediaPlayerView paramMediaPlayerView) {
    boolean bool;
    MediaPlayer mediaPlayer = paramMediaPlayerView.getMediaPlayer();
    if (mediaPlayer != null && mediaPlayer.isPlaying()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public View onCreateVideoPlayer(Context paramContext) {
    return (View)new MediaPlayerView(paramContext);
  }
  
  public void onPause(MediaPlayerView paramMediaPlayerView) {
    MediaPlayer mediaPlayer = paramMediaPlayerView.getMediaPlayer();
    if (mediaPlayer != null)
      mediaPlayer.pause(); 
  }
  
  public void onPlayerAttachedToWindow(final MediaPlayerView player) {
    MediaPlayer mediaPlayer = player.initMediaPlayer();
    mediaPlayer.setOnPreparedListener(new MediaPlayer.OnPreparedListener() {
          final MediaPlayerEngine this$0;
          
          public void onPrepared(MediaPlayer param1MediaPlayer) {
            param1MediaPlayer.start();
            for (byte b = 0; b < MediaPlayerEngine.this.listeners.size(); b++)
              ((OnPlayerListener)MediaPlayerEngine.this.listeners.get(b)).onPlayerReady(); 
          }
        });
    mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
          final MediaPlayerEngine this$0;
          
          final MediaPlayerView val$player;
          
          public void onCompletion(MediaPlayer param1MediaPlayer) {
            param1MediaPlayer.reset();
            for (byte b = 0; b < MediaPlayerEngine.this.listeners.size(); b++)
              ((OnPlayerListener)MediaPlayerEngine.this.listeners.get(b)).onPlayerEnd(); 
            player.clearCanvas();
          }
        });
    mediaPlayer.setOnErrorListener(new MediaPlayer.OnErrorListener() {
          final MediaPlayerEngine this$0;
          
          public boolean onError(MediaPlayer param1MediaPlayer, int param1Int1, int param1Int2) {
            for (param1Int1 = 0; param1Int1 < MediaPlayerEngine.this.listeners.size(); param1Int1++)
              ((OnPlayerListener)MediaPlayerEngine.this.listeners.get(param1Int1)).onPlayerError(); 
            return false;
          }
        });
  }
  
  public void onPlayerDetachedFromWindow(MediaPlayerView paramMediaPlayerView) {
    paramMediaPlayerView.release();
  }
  
  public void onResume(MediaPlayerView paramMediaPlayerView) {
    MediaPlayer mediaPlayer = paramMediaPlayerView.getMediaPlayer();
    if (mediaPlayer != null)
      mediaPlayer.start(); 
  }
  
  public void onStarPlayer(MediaPlayerView paramMediaPlayerView, LocalMedia paramLocalMedia) {
    String str = paramLocalMedia.getAvailablePath();
    MediaPlayer mediaPlayer = paramMediaPlayerView.getMediaPlayer();
    paramMediaPlayerView.getSurfaceView().setZOrderOnTop(PictureMimeType.isHasHttp(str));
    mediaPlayer.setLooping((SelectorProviders.getInstance().getSelectorConfig()).isLoopAutoPlay);
    paramMediaPlayerView.start(str);
  }
  
  public void removePlayListener(OnPlayerListener paramOnPlayerListener) {
    if (paramOnPlayerListener != null) {
      this.listeners.remove(paramOnPlayerListener);
    } else {
      this.listeners.clear();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\MediaPlayerEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */