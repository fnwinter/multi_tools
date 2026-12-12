package com.luck.picture.lib.adapter.holder;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.photoview.PhotoView;
import com.luck.picture.lib.utils.BitmapUtils;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.MediaUtils;

public abstract class BasePreviewHolder extends RecyclerView.ViewHolder {
  public static final int ADAPTER_TYPE_AUDIO = 3;
  
  public static final int ADAPTER_TYPE_IMAGE = 1;
  
  public static final int ADAPTER_TYPE_VIDEO = 2;
  
  public PhotoView coverImageView;
  
  protected OnPreviewEventListener mPreviewEventListener;
  
  protected LocalMedia media;
  
  protected final int screenAppInHeight;
  
  protected final int screenHeight;
  
  protected final int screenWidth;
  
  protected final SelectorConfig selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
  
  public BasePreviewHolder(View paramView) {
    super(paramView);
    this.screenWidth = DensityUtil.getRealScreenWidth(paramView.getContext());
    this.screenHeight = DensityUtil.getScreenHeight(paramView.getContext());
    this.screenAppInHeight = DensityUtil.getRealScreenHeight(paramView.getContext());
    this.coverImageView = (PhotoView)paramView.findViewById(R.id.preview_image);
    findViews(paramView);
  }
  
  public static BasePreviewHolder generate(ViewGroup paramViewGroup, int paramInt1, int paramInt2) {
    View view = LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt2, paramViewGroup, false);
    return (BasePreviewHolder)((paramInt1 == 2) ? new PreviewVideoHolder(view) : ((paramInt1 == 3) ? new PreviewAudioHolder(view) : new PreviewImageHolder(view)));
  }
  
  public void bindData(LocalMedia paramLocalMedia, int paramInt) {
    this.media = paramLocalMedia;
    int[] arrayOfInt = getRealSizeFromMedia(paramLocalMedia);
    arrayOfInt = BitmapUtils.getMaxImageSize(arrayOfInt[0], arrayOfInt[1]);
    loadImage(paramLocalMedia, arrayOfInt[0], arrayOfInt[1]);
    setScaleDisplaySize(paramLocalMedia);
    setCoverScaleType(paramLocalMedia);
    onClickBackPressed();
    onLongPressDownload(paramLocalMedia);
  }
  
  protected abstract void findViews(View paramView);
  
  protected int[] getRealSizeFromMedia(LocalMedia paramLocalMedia) {
    return (paramLocalMedia.isCut() && paramLocalMedia.getCropImageWidth() > 0 && paramLocalMedia.getCropImageHeight() > 0) ? new int[] { paramLocalMedia.getCropImageWidth(), paramLocalMedia.getCropImageHeight() } : new int[] { paramLocalMedia.getWidth(), paramLocalMedia.getHeight() };
  }
  
  public boolean isPlaying() {
    return false;
  }
  
  protected abstract void loadImage(LocalMedia paramLocalMedia, int paramInt1, int paramInt2);
  
  protected abstract void onClickBackPressed();
  
  protected abstract void onLongPressDownload(LocalMedia paramLocalMedia);
  
  public void onViewAttachedToWindow() {}
  
  public void onViewDetachedFromWindow() {}
  
  public void release() {}
  
  public void resumePausePlay() {}
  
  protected void setCoverScaleType(LocalMedia paramLocalMedia) {
    if (MediaUtils.isLongImage(paramLocalMedia.getWidth(), paramLocalMedia.getHeight())) {
      this.coverImageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
    } else {
      this.coverImageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
    } 
  }
  
  public void setOnPreviewEventListener(OnPreviewEventListener paramOnPreviewEventListener) {
    this.mPreviewEventListener = paramOnPreviewEventListener;
  }
  
  protected void setScaleDisplaySize(LocalMedia paramLocalMedia) {
    if (!this.selectorConfig.isPreviewZoomEffect && this.screenWidth < this.screenHeight && paramLocalMedia.getWidth() > 0 && paramLocalMedia.getHeight() > 0) {
      FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)this.coverImageView.getLayoutParams();
      layoutParams.width = this.screenWidth;
      layoutParams.height = this.screenAppInHeight;
      layoutParams.gravity = 17;
    } 
  }
  
  public static interface OnPreviewEventListener {
    void onBackPressed();
    
    void onLongPressDownload(LocalMedia param1LocalMedia);
    
    void onPreviewVideoTitle(String param1String);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\BasePreviewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */