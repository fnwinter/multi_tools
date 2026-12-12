package com.ltwoo.estep.utils;

import android.content.res.AssetFileDescriptor;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Log;
import android.view.Surface;
import cn.jzvd.JZMediaInterface;
import cn.jzvd.Jzvd;

public class JZMediaSystemAssertFolder extends JZMediaInterface implements MediaPlayer.OnPreparedListener, MediaPlayer.OnCompletionListener, MediaPlayer.OnBufferingUpdateListener, MediaPlayer.OnSeekCompleteListener, MediaPlayer.OnErrorListener, MediaPlayer.OnInfoListener, MediaPlayer.OnVideoSizeChangedListener {
  public MediaPlayer mediaPlayer;
  
  public JZMediaSystemAssertFolder(Jzvd paramJzvd) {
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
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda3(this, paramInt));
  }
  
  public void onCompletion(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda12(this));
  }
  
  public boolean onError(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda10(this, paramInt1, paramInt2));
    return true;
  }
  
  public boolean onInfo(MediaPlayer paramMediaPlayer, int paramInt1, int paramInt2) {
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda0(this, paramInt1, paramInt2));
    return false;
  }
  
  public void onPrepared(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda9(this));
  }
  
  public void onSeekComplete(MediaPlayer paramMediaPlayer) {
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda6(this));
  }
  
  public void onSurfaceTextureAvailable(SurfaceTexture paramSurfaceTexture, int paramInt1, int paramInt2) {
    Log.i("GD", "======= onSurfaceTextureAvailable =======");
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
    this.handler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda2(this, paramInt1, paramInt2));
  }
  
  public void pause() {
    this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda4(this));
  }
  
  public void prepare() {
    release();
    this.mMediaHandlerThread = new HandlerThread("JZVD");
    this.mMediaHandlerThread.start();
    this.mMediaHandler = new Handler(this.mMediaHandlerThread.getLooper());
    this.handler = new Handler();
    this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda8(this));
  }
  
  public void release() {
    if (this.mMediaHandler != null && this.mMediaHandlerThread != null && this.mediaPlayer != null) {
      HandlerThread handlerThread = this.mMediaHandlerThread;
      MediaPlayer mediaPlayer = this.mediaPlayer;
      JZMediaInterface.SAVED_SURFACE = null;
      this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda11(mediaPlayer, handlerThread));
      this.mediaPlayer = null;
    } 
  }
  
  public void seekTo(long paramLong) {
    this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda1(this, paramLong));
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
    this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda7(this, paramFloat1, paramFloat2));
  }
  
  public void start() {
    this.mMediaHandler.post(new JZMediaSystemAssertFolder$$ExternalSyntheticLambda5(this));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\JZMediaSystemAssertFolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */