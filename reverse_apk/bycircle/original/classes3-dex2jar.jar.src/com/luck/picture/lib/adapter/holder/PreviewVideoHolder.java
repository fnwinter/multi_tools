package com.luck.picture.lib.adapter.holder;

import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.luck.picture.lib.R;
import com.luck.picture.lib.engine.MediaPlayerEngine;
import com.luck.picture.lib.engine.VideoPlayerEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnPlayerListener;
import com.luck.picture.lib.photoview.OnViewTapListener;
import com.luck.picture.lib.utils.IntentUtils;

public class PreviewVideoHolder extends BasePreviewHolder {
  private boolean isPlayed;
  
  public ImageView ivPlayButton;
  
  private final OnPlayerListener mPlayerListener;
  
  public ProgressBar progress;
  
  public View videoPlayer;
  
  public PreviewVideoHolder(View paramView) {
    super(paramView);
    boolean bool;
    this.isPlayed = false;
    this.mPlayerListener = new OnPlayerListener() {
        final PreviewVideoHolder this$0;
        
        public void onPlayerEnd() {
          PreviewVideoHolder.this.playerDefaultUI();
        }
        
        public void onPlayerError() {
          PreviewVideoHolder.this.playerDefaultUI();
        }
        
        public void onPlayerLoading() {
          PreviewVideoHolder.this.progress.setVisibility(0);
        }
        
        public void onPlayerReady() {
          PreviewVideoHolder.this.playerIngUI();
        }
      };
    this.ivPlayButton = (ImageView)paramView.findViewById(R.id.iv_play_video);
    this.progress = (ProgressBar)paramView.findViewById(R.id.progress);
    ImageView imageView = this.ivPlayButton;
    if (this.selectorConfig.isPreviewZoomEffect) {
      bool = true;
    } else {
      bool = false;
    } 
    imageView.setVisibility(bool);
    if (this.selectorConfig.videoPlayerEngine == null)
      this.selectorConfig.videoPlayerEngine = (VideoPlayerEngine)new MediaPlayerEngine(); 
    View view = this.selectorConfig.videoPlayerEngine.onCreateVideoPlayer(paramView.getContext());
    this.videoPlayer = view;
    if (view != null) {
      if (view.getLayoutParams() == null)
        this.videoPlayer.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1)); 
      ViewGroup viewGroup = (ViewGroup)paramView;
      if (viewGroup.indexOfChild(this.videoPlayer) != -1)
        viewGroup.removeView(this.videoPlayer); 
      viewGroup.addView(this.videoPlayer, 0);
      this.videoPlayer.setVisibility(8);
      return;
    } 
    throw new NullPointerException("onCreateVideoPlayer cannot be empty,Please implement " + VideoPlayerEngine.class);
  }
  
  private void dispatchPlay() {
    if (this.isPlayed) {
      if (isPlaying()) {
        onPause();
      } else {
        onResume();
      } 
    } else {
      startPlay();
    } 
  }
  
  private void onResume() {
    this.ivPlayButton.setVisibility(8);
    if (this.selectorConfig.videoPlayerEngine != null)
      this.selectorConfig.videoPlayerEngine.onResume(this.videoPlayer); 
  }
  
  private void playerDefaultUI() {
    this.isPlayed = false;
    this.ivPlayButton.setVisibility(0);
    this.progress.setVisibility(8);
    this.coverImageView.setVisibility(0);
    this.videoPlayer.setVisibility(8);
    if (this.mPreviewEventListener != null)
      this.mPreviewEventListener.onPreviewVideoTitle(null); 
  }
  
  private void playerIngUI() {
    this.progress.setVisibility(8);
    this.ivPlayButton.setVisibility(8);
    this.coverImageView.setVisibility(8);
    this.videoPlayer.setVisibility(0);
  }
  
  public void bindData(LocalMedia paramLocalMedia, int paramInt) {
    super.bindData(paramLocalMedia, paramInt);
    setScaleDisplaySize(paramLocalMedia);
    this.ivPlayButton.setOnClickListener(new View.OnClickListener() {
          final PreviewVideoHolder this$0;
          
          public void onClick(View param1View) {
            if (PreviewVideoHolder.this.selectorConfig.isPauseResumePlay) {
              PreviewVideoHolder.this.dispatchPlay();
            } else {
              PreviewVideoHolder.this.startPlay();
            } 
          }
        });
    this.itemView.setOnClickListener(new View.OnClickListener() {
          final PreviewVideoHolder this$0;
          
          public void onClick(View param1View) {
            if (PreviewVideoHolder.this.selectorConfig.isPauseResumePlay) {
              PreviewVideoHolder.this.dispatchPlay();
            } else if (PreviewVideoHolder.this.mPreviewEventListener != null) {
              PreviewVideoHolder.this.mPreviewEventListener.onBackPressed();
            } 
          }
        });
  }
  
  protected void findViews(View paramView) {}
  
  public boolean isPlaying() {
    boolean bool;
    if (this.selectorConfig.videoPlayerEngine != null && this.selectorConfig.videoPlayerEngine.isPlaying(this.videoPlayer)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void loadImage(LocalMedia paramLocalMedia, int paramInt1, int paramInt2) {
    if (this.selectorConfig.imageEngine != null) {
      String str = paramLocalMedia.getAvailablePath();
      if (paramInt1 == -1 && paramInt2 == -1) {
        this.selectorConfig.imageEngine.loadImage(this.itemView.getContext(), str, (ImageView)this.coverImageView);
      } else {
        this.selectorConfig.imageEngine.loadImage(this.itemView.getContext(), (ImageView)this.coverImageView, str, paramInt1, paramInt2);
      } 
    } 
  }
  
  protected void onClickBackPressed() {
    this.coverImageView.setOnViewTapListener(new OnViewTapListener() {
          final PreviewVideoHolder this$0;
          
          public void onViewTap(View param1View, float param1Float1, float param1Float2) {
            if (PreviewVideoHolder.this.mPreviewEventListener != null)
              PreviewVideoHolder.this.mPreviewEventListener.onBackPressed(); 
          }
        });
  }
  
  protected void onLongPressDownload(final LocalMedia media) {
    this.coverImageView.setOnLongClickListener(new View.OnLongClickListener() {
          final PreviewVideoHolder this$0;
          
          final LocalMedia val$media;
          
          public boolean onLongClick(View param1View) {
            if (PreviewVideoHolder.this.mPreviewEventListener != null)
              PreviewVideoHolder.this.mPreviewEventListener.onLongPressDownload(media); 
            return false;
          }
        });
  }
  
  public void onPause() {
    this.ivPlayButton.setVisibility(0);
    if (this.selectorConfig.videoPlayerEngine != null)
      this.selectorConfig.videoPlayerEngine.onPause(this.videoPlayer); 
  }
  
  public void onViewAttachedToWindow() {
    if (this.selectorConfig.videoPlayerEngine != null) {
      this.selectorConfig.videoPlayerEngine.onPlayerAttachedToWindow(this.videoPlayer);
      this.selectorConfig.videoPlayerEngine.addPlayListener(this.mPlayerListener);
    } 
  }
  
  public void onViewDetachedFromWindow() {
    if (this.selectorConfig.videoPlayerEngine != null) {
      this.selectorConfig.videoPlayerEngine.onPlayerDetachedFromWindow(this.videoPlayer);
      this.selectorConfig.videoPlayerEngine.removePlayListener(this.mPlayerListener);
    } 
    playerDefaultUI();
  }
  
  public void release() {
    if (this.selectorConfig.videoPlayerEngine != null) {
      this.selectorConfig.videoPlayerEngine.removePlayListener(this.mPlayerListener);
      this.selectorConfig.videoPlayerEngine.destroy(this.videoPlayer);
    } 
  }
  
  public void resumePausePlay() {
    if (isPlaying()) {
      onPause();
    } else {
      onResume();
    } 
  }
  
  protected void setScaleDisplaySize(LocalMedia paramLocalMedia) {
    super.setScaleDisplaySize(paramLocalMedia);
    if (!this.selectorConfig.isPreviewZoomEffect && this.screenWidth < this.screenHeight) {
      FrameLayout.LayoutParams layoutParams;
      ViewGroup.LayoutParams layoutParams1 = this.videoPlayer.getLayoutParams();
      if (layoutParams1 instanceof FrameLayout.LayoutParams) {
        layoutParams = (FrameLayout.LayoutParams)layoutParams1;
        layoutParams.width = this.screenWidth;
        layoutParams.height = this.screenAppInHeight;
        layoutParams.gravity = 17;
      } else {
        RelativeLayout.LayoutParams layoutParams2;
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
          layoutParams2 = (RelativeLayout.LayoutParams)layoutParams;
          layoutParams2.width = this.screenWidth;
          layoutParams2.height = this.screenAppInHeight;
          layoutParams2.addRule(13);
        } else {
          LinearLayout.LayoutParams layoutParams3;
          if (layoutParams2 instanceof LinearLayout.LayoutParams) {
            layoutParams3 = (LinearLayout.LayoutParams)layoutParams2;
            layoutParams3.width = this.screenWidth;
            layoutParams3.height = this.screenAppInHeight;
            layoutParams3.gravity = 17;
          } else if (layoutParams3 instanceof ConstraintLayout.LayoutParams) {
            ConstraintLayout.LayoutParams layoutParams4 = (ConstraintLayout.LayoutParams)layoutParams3;
            layoutParams4.width = this.screenWidth;
            layoutParams4.height = this.screenAppInHeight;
            layoutParams4.topToTop = 0;
            layoutParams4.bottomToBottom = 0;
          } 
        } 
      } 
    } 
  }
  
  public void startPlay() {
    if (this.selectorConfig.isUseSystemVideoPlayer) {
      IntentUtils.startSystemPlayerVideo(this.itemView.getContext(), this.media.getAvailablePath());
    } else {
      if (this.videoPlayer != null) {
        if (this.selectorConfig.videoPlayerEngine != null) {
          this.progress.setVisibility(0);
          this.ivPlayButton.setVisibility(8);
          this.mPreviewEventListener.onPreviewVideoTitle(this.media.getFileName());
          this.isPlayed = true;
          this.selectorConfig.videoPlayerEngine.onStarPlayer(this.videoPlayer, this.media);
        } 
        return;
      } 
      throw new NullPointerException("VideoPlayer cannot be empty,Please implement " + VideoPlayerEngine.class);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\PreviewVideoHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */