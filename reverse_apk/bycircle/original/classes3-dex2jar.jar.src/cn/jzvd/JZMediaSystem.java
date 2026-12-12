package cn.jzvd;

import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.os.Handler;
import android.os.HandlerThread;
import android.view.Surface;
import java.util.Map;

public class JZMediaSystem extends JZMediaInterface implements MediaPlayer.OnPreparedListener, MediaPlayer.OnCompletionListener, MediaPlayer.OnBufferingUpdateListener, MediaPlayer.OnSeekCompleteListener, MediaPlayer.OnErrorListener, MediaPlayer.OnInfoListener, MediaPlayer.OnVideoSizeChangedListener {
  public MediaPlayer mediaPlayer;
  
  public JZMediaSystem(Jzvd paramJzvd) {
    super(paramJzvd);
  }
  
  public long getCurrentPosition() {
    MediaPlayer mediaPlayer = this.mediaPlayer;
    return (mediaPlayer != null) ? mediaPlayer.getCurrentPosition() : 0L;
  }
  
  public long getDuration() {
    MediaPlayer mediaPlayer = this.mediaPlayer;
    return (mediaPlayer != null) ? mediaPlayer.getDuration() : 0L;
  }
  
  public boolean isPlaying() {
    return this.mediaPlayer.isPlaying();
  }
  
  public void onBufferingUpdate(MediaPlayer paramMediaPlayer, int paramInt) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda2(this, paramInt));
  }
  
  public void onCompletion(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda11(this));
  }
  
  public boolean onError(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda3(this, paramInt1, paramInt2));
    return true;
  }
  
  public boolean onInfo(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda8(this, paramInt1, paramInt2));
    return false;
  }
  
  public void onPrepared(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda0(this));
  }
  
  public void onSeekComplete(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda12(this));
  }
  
  public void onSurfaceTextureAvailable(SurfaceTexture paramSurfaceTexture, int paramInt1, int paramInt2) {
    if (SAVED_SURFACE == null) {
      SAVED_SURFACE = paramSurfaceTexture;
      prepare();
    } else {
      this.jzvd.textureView.setSurfaceTexture(SAVED_SURFACE);
    } 
  }
  
  public boolean onSurfaceTextureDestroyed(SurfaceTexture paramSurfaceTexture) {
    return false;
  }
  
  public void onSurfaceTextureSizeChanged(SurfaceTexture paramSurfaceTexture, int paramInt1, int paramInt2) {}
  
  public void onSurfaceTextureUpdated(SurfaceTexture paramSurfaceTexture) {}
  
  public void onVideoSizeChanged(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    this.handler.post(new JZMediaSystem$$ExternalSyntheticLambda6(this, paramInt1, paramInt2));
  }
  
  public void pause() {
    this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda7(this));
  }
  
  public void prepare() {
    release();
    this.mMediaHandlerThread = new HandlerThread("JZVD");
    this.mMediaHandlerThread.start();
    this.mMediaHandler = new Handler(this.mMediaHandlerThread.getLooper());
    this.handler = new Handler();
    this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda4(this));
  }
  
  public void release() {
    if (this.mMediaHandler != null && this.mMediaHandlerThread != null && this.mediaPlayer != null) {
      HandlerThread handlerThread = this.mMediaHandlerThread;
      MediaPlayer mediaPlayer = this.mediaPlayer;
      JZMediaInterface.SAVED_SURFACE = null;
      this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda9(mediaPlayer, handlerThread));
      this.mediaPlayer = null;
    } 
  }
  
  public void seekTo(long paramLong) {
    this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda5(this, paramLong));
  }
  
  public void setSpeed(float paramFloat) {
    PlaybackParams playbackParams = this.mediaPlayer.getPlaybackParams();
    playbackParams.setSpeed(paramFloat);
    this.mediaPlayer.setPlaybackParams(playbackParams);
  }
  
  public void setSurface(Surface paramSurface) {
    this.mediaPlayer.setSurface(paramSurface);
  }
  
  public void setVolume(float paramFloat1, float paramFloat2) {
    if (this.mMediaHandler == null)
      return; 
    this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda1(this, paramFloat1, paramFloat2));
  }
  
  public void start() {
    this.mMediaHandler.post(new JZMediaSystem$$ExternalSyntheticLambda10(this));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\cn\jzvd\JZMediaSystem.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */