package com.luck.picture.lib.adapter.holder;

import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.ForegroundColorSpan;
import android.view.View;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.photoview.OnViewTapListener;
import com.luck.picture.lib.utils.DateUtils;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.DoubleUtils;
import com.luck.picture.lib.utils.PictureFileUtils;
import java.io.IOException;

public class PreviewAudioHolder extends BasePreviewHolder {
  private static final long MAX_BACK_FAST_MS = 3000L;
  
  private static final long MAX_UPDATE_INTERVAL_MS = 1000L;
  
  private static final long MIN_CURRENT_POSITION = 1000L;
  
  private boolean isPausePlayer = false;
  
  public ImageView ivPlayBack;
  
  public ImageView ivPlayButton;
  
  public ImageView ivPlayFast;
  
  private final Handler mHandler = new Handler(Looper.getMainLooper());
  
  private final MediaPlayer.OnCompletionListener mPlayCompletionListener = new MediaPlayer.OnCompletionListener() {
      final PreviewAudioHolder this$0;
      
      public void onCompletion(MediaPlayer param1MediaPlayer) {
        PreviewAudioHolder.this.stopUpdateProgress();
        PreviewAudioHolder.this.resetMediaPlayer();
        PreviewAudioHolder.this.playerDefaultUI(true);
      }
    };
  
  private final MediaPlayer.OnErrorListener mPlayErrorListener = new MediaPlayer.OnErrorListener() {
      final PreviewAudioHolder this$0;
      
      public boolean onError(MediaPlayer param1MediaPlayer, int param1Int1, int param1Int2) {
        PreviewAudioHolder.this.resetMediaPlayer();
        PreviewAudioHolder.this.playerDefaultUI(true);
        return false;
      }
    };
  
  private final MediaPlayer.OnPreparedListener mPlayPreparedListener = new MediaPlayer.OnPreparedListener() {
      final PreviewAudioHolder this$0;
      
      public void onPrepared(MediaPlayer param1MediaPlayer) {
        if (param1MediaPlayer.isPlaying()) {
          PreviewAudioHolder.this.seekBar.setMax(param1MediaPlayer.getDuration());
          PreviewAudioHolder.this.startUpdateProgress();
          PreviewAudioHolder.this.playerIngUI();
        } else {
          PreviewAudioHolder.this.stopUpdateProgress();
          PreviewAudioHolder.this.resetMediaPlayer();
          PreviewAudioHolder.this.playerDefaultUI(true);
        } 
      }
    };
  
  private MediaPlayer mPlayer = new MediaPlayer();
  
  public Runnable mTickerRunnable = new Runnable() {
      final PreviewAudioHolder this$0;
      
      public void run() {
        long l = PreviewAudioHolder.this.mPlayer.getCurrentPosition();
        String str = DateUtils.formatDurationTime(l);
        if (!TextUtils.equals(str, PreviewAudioHolder.this.tvCurrentTime.getText())) {
          PreviewAudioHolder.this.tvCurrentTime.setText(str);
          if (PreviewAudioHolder.this.mPlayer.getDuration() - l > 1000L) {
            PreviewAudioHolder.this.seekBar.setProgress((int)l);
          } else {
            PreviewAudioHolder.this.seekBar.setProgress(PreviewAudioHolder.this.mPlayer.getDuration());
          } 
        } 
        PreviewAudioHolder.this.mHandler.postDelayed(this, 1000L - l % 1000L);
      }
    };
  
  public SeekBar seekBar;
  
  public TextView tvAudioName;
  
  public TextView tvCurrentTime;
  
  public TextView tvTotalDuration;
  
  public PreviewAudioHolder(View paramView) {
    super(paramView);
    this.ivPlayButton = (ImageView)paramView.findViewById(R.id.iv_play_video);
    this.tvAudioName = (TextView)paramView.findViewById(R.id.tv_audio_name);
    this.tvCurrentTime = (TextView)paramView.findViewById(R.id.tv_current_time);
    this.tvTotalDuration = (TextView)paramView.findViewById(R.id.tv_total_duration);
    this.seekBar = (SeekBar)paramView.findViewById(R.id.music_seek_bar);
    this.ivPlayBack = (ImageView)paramView.findViewById(R.id.iv_play_back);
    this.ivPlayFast = (ImageView)paramView.findViewById(R.id.iv_play_fast);
  }
  
  private void fastAudioPlay() {
    long l = this.seekBar.getProgress() + 3000L;
    if (l >= this.seekBar.getMax()) {
      SeekBar seekBar = this.seekBar;
      seekBar.setProgress(seekBar.getMax());
    } else {
      this.seekBar.setProgress((int)l);
    } 
    setCurrentPlayTime(this.seekBar.getProgress());
    this.mPlayer.seekTo(this.seekBar.getProgress());
  }
  
  private void pausePlayer() {
    this.mPlayer.pause();
    this.isPausePlayer = true;
    playerDefaultUI(false);
    stopUpdateProgress();
  }
  
  private void playerDefaultUI(boolean paramBoolean) {
    stopUpdateProgress();
    if (paramBoolean) {
      this.seekBar.setProgress(0);
      this.tvCurrentTime.setText("00:00");
    } 
    setBackFastUI(false);
    this.ivPlayButton.setImageResource(R.drawable.ps_ic_audio_play);
    if (this.mPreviewEventListener != null)
      this.mPreviewEventListener.onPreviewVideoTitle(null); 
  }
  
  private void playerIngUI() {
    startUpdateProgress();
    setBackFastUI(true);
    this.ivPlayButton.setImageResource(R.drawable.ps_ic_audio_stop);
  }
  
  private void resetMediaPlayer() {
    this.isPausePlayer = false;
    this.mPlayer.stop();
    this.mPlayer.reset();
  }
  
  private void resumePlayer() {
    this.mPlayer.seekTo(this.seekBar.getProgress());
    this.mPlayer.start();
    startUpdateProgress();
    playerIngUI();
  }
  
  private void setBackFastUI(boolean paramBoolean) {
    this.ivPlayBack.setEnabled(paramBoolean);
    this.ivPlayFast.setEnabled(paramBoolean);
    if (paramBoolean) {
      this.ivPlayBack.setAlpha(1.0F);
      this.ivPlayFast.setAlpha(1.0F);
    } else {
      this.ivPlayBack.setAlpha(0.5F);
      this.ivPlayFast.setAlpha(0.5F);
    } 
  }
  
  private void setCurrentPlayTime(int paramInt) {
    String str = DateUtils.formatDurationTime(paramInt);
    this.tvCurrentTime.setText(str);
  }
  
  private void setMediaPlayerListener() {
    this.mPlayer.setOnCompletionListener(this.mPlayCompletionListener);
    this.mPlayer.setOnErrorListener(this.mPlayErrorListener);
    this.mPlayer.setOnPreparedListener(this.mPlayPreparedListener);
  }
  
  private void setNullMediaPlayerListener() {
    this.mPlayer.setOnCompletionListener(null);
    this.mPlayer.setOnErrorListener(null);
    this.mPlayer.setOnPreparedListener(null);
  }
  
  private void slowAudioPlay() {
    long l = this.seekBar.getProgress() - 3000L;
    if (l <= 0L) {
      this.seekBar.setProgress(0);
    } else {
      this.seekBar.setProgress((int)l);
    } 
    setCurrentPlayTime(this.seekBar.getProgress());
    this.mPlayer.seekTo(this.seekBar.getProgress());
  }
  
  private void startPlayer(String paramString) {
    try {
      if (PictureMimeType.isContent(paramString)) {
        this.mPlayer.setDataSource(this.itemView.getContext(), Uri.parse(paramString));
      } else {
        this.mPlayer.setDataSource(paramString);
      } 
      this.mPlayer.prepare();
      this.mPlayer.seekTo(this.seekBar.getProgress());
      this.mPlayer.start();
      this.isPausePlayer = false;
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
  
  private void startUpdateProgress() {
    this.mHandler.post(this.mTickerRunnable);
  }
  
  private void stopUpdateProgress() {
    this.mHandler.removeCallbacks(this.mTickerRunnable);
  }
  
  public void bindData(final LocalMedia media, int paramInt) {
    final String path = media.getAvailablePath();
    String str2 = DateUtils.getYearDataFormat(media.getDateAddedTime());
    String str3 = PictureFileUtils.formatAccurateUnitFileSize(media.getSize());
    loadImage(media, -1, -1);
    StringBuilder stringBuilder = new StringBuilder();
    stringBuilder.append(media.getFileName()).append("\n").append(str2).append(" - ").append(str3);
    SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(stringBuilder.toString());
    str2 = str2 + " - " + str3;
    int i = stringBuilder.indexOf(str2);
    paramInt = str2.length() + i;
    spannableStringBuilder.setSpan(new AbsoluteSizeSpan(DensityUtil.dip2px(this.itemView.getContext(), 12.0F)), i, paramInt, 17);
    spannableStringBuilder.setSpan(new ForegroundColorSpan(-10132123), i, paramInt, 17);
    this.tvAudioName.setText((CharSequence)spannableStringBuilder);
    this.tvTotalDuration.setText(DateUtils.formatDurationTime(media.getDuration()));
    this.seekBar.setMax((int)media.getDuration());
    setBackFastUI(false);
    this.ivPlayBack.setOnClickListener(new View.OnClickListener() {
          final PreviewAudioHolder this$0;
          
          public void onClick(View param1View) {
            PreviewAudioHolder.this.slowAudioPlay();
          }
        });
    this.ivPlayFast.setOnClickListener(new View.OnClickListener() {
          final PreviewAudioHolder this$0;
          
          public void onClick(View param1View) {
            PreviewAudioHolder.this.fastAudioPlay();
          }
        });
    this.seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
          final PreviewAudioHolder this$0;
          
          public void onProgressChanged(SeekBar param1SeekBar, int param1Int, boolean param1Boolean) {
            if (param1Boolean) {
              param1SeekBar.setProgress(param1Int);
              PreviewAudioHolder.this.setCurrentPlayTime(param1Int);
              if (PreviewAudioHolder.this.isPlaying())
                PreviewAudioHolder.this.mPlayer.seekTo(param1SeekBar.getProgress()); 
            } 
          }
          
          public void onStartTrackingTouch(SeekBar param1SeekBar) {}
          
          public void onStopTrackingTouch(SeekBar param1SeekBar) {}
        });
    this.itemView.setOnClickListener(new View.OnClickListener() {
          final PreviewAudioHolder this$0;
          
          public void onClick(View param1View) {
            if (PreviewAudioHolder.this.mPreviewEventListener != null)
              PreviewAudioHolder.this.mPreviewEventListener.onBackPressed(); 
          }
        });
    this.ivPlayButton.setOnClickListener(new View.OnClickListener() {
          final PreviewAudioHolder this$0;
          
          final LocalMedia val$media;
          
          final String val$path;
          
          public void onClick(View param1View) {
            try {
              if (DoubleUtils.isFastDoubleClick())
                return; 
              PreviewAudioHolder.this.mPreviewEventListener.onPreviewVideoTitle(media.getFileName());
              if (PreviewAudioHolder.this.isPlaying()) {
                PreviewAudioHolder.this.pausePlayer();
              } else if (PreviewAudioHolder.this.isPausePlayer) {
                PreviewAudioHolder.this.resumePlayer();
              } else {
                PreviewAudioHolder.this.startPlayer(path);
              } 
            } catch (Exception exception) {
              exception.printStackTrace();
            } 
          }
        });
    this.itemView.setOnLongClickListener(new View.OnLongClickListener() {
          final PreviewAudioHolder this$0;
          
          final LocalMedia val$media;
          
          public boolean onLongClick(View param1View) {
            if (PreviewAudioHolder.this.mPreviewEventListener != null)
              PreviewAudioHolder.this.mPreviewEventListener.onLongPressDownload(media); 
            return false;
          }
        });
  }
  
  protected void findViews(View paramView) {}
  
  public boolean isPlaying() {
    boolean bool;
    MediaPlayer mediaPlayer = this.mPlayer;
    if (mediaPlayer != null && mediaPlayer.isPlaying()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void loadImage(LocalMedia paramLocalMedia, int paramInt1, int paramInt2) {
    this.tvAudioName.setCompoundDrawablesRelativeWithIntrinsicBounds(0, R.drawable.ps_ic_audio_play_cover, 0, 0);
  }
  
  protected void onClickBackPressed() {
    this.coverImageView.setOnViewTapListener(new OnViewTapListener() {
          final PreviewAudioHolder this$0;
          
          public void onViewTap(View param1View, float param1Float1, float param1Float2) {
            if (PreviewAudioHolder.this.mPreviewEventListener != null)
              PreviewAudioHolder.this.mPreviewEventListener.onBackPressed(); 
          }
        });
  }
  
  protected void onLongPressDownload(final LocalMedia media) {
    this.coverImageView.setOnLongClickListener(new View.OnLongClickListener() {
          final PreviewAudioHolder this$0;
          
          final LocalMedia val$media;
          
          public boolean onLongClick(View param1View) {
            if (PreviewAudioHolder.this.mPreviewEventListener != null)
              PreviewAudioHolder.this.mPreviewEventListener.onLongPressDownload(media); 
            return false;
          }
        });
  }
  
  public void onViewAttachedToWindow() {
    this.isPausePlayer = false;
    setMediaPlayerListener();
    playerDefaultUI(true);
  }
  
  public void onViewDetachedFromWindow() {
    this.isPausePlayer = false;
    this.mHandler.removeCallbacks(this.mTickerRunnable);
    setNullMediaPlayerListener();
    resetMediaPlayer();
    playerDefaultUI(true);
  }
  
  public void release() {
    this.mHandler.removeCallbacks(this.mTickerRunnable);
    if (this.mPlayer != null) {
      setNullMediaPlayerListener();
      this.mPlayer.release();
      this.mPlayer = null;
    } 
  }
  
  public void resumePausePlay() {
    if (isPlaying()) {
      pausePlayer();
    } else {
      resumePlayer();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\PreviewAudioHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */